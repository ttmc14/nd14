using System.Numerics;
using Content.Shared.Climbing.Components;
using Content.Shared.Climbing.Systems;
using Content.Shared.DoAfter;
using Content.Shared.Movement.Components;
using Content.Shared.Movement.Events;
using Content.Shared.Tag;
using Robust.Shared.Network;
using Robust.Shared.Physics;
using Robust.Shared.Physics.Events;
using Robust.Shared.Physics.Systems;
using Robust.Shared.Player;
using Robust.Shared.Prototypes;
using Robust.Shared.Timing;

namespace Content.Shared._ND.Movement;

public sealed partial class NDAutoClimbSystem : EntitySystem
{
    [Dependency] private ClimbSystem _climb = default!;
    [Dependency] private SharedDoAfterSystem _doAfter = default!;
    [Dependency] private INetManager _net = default!;
    [Dependency] private ISharedPlayerManager _player = default!;
    [Dependency] private SharedPhysicsSystem _physics = default!;
    [Dependency] private TagSystem _tags = default!;
    [Dependency] private IGameTiming _timing = default!;

    private static readonly ProtoId<TagPrototype> Platform = "Platform";
    private static readonly ProtoId<TagPrototype> WindowFrame = "WindowFrame";

    // Server only. Events raised during an update enqueue work for the next tick.
    private HashSet<EntityUid> _pending = [];
    private HashSet<EntityUid> _processing = [];

    public override void Initialize()
    {
        base.Initialize();
        SubscribeLocalEvent<NDAutoClimbComponent, ComponentShutdown>(OnShutdown);
        if (_net.IsServer)
        {
            SubscribeLocalEvent<NDAutoClimbComponent, ComponentStartup>(OnStartup);
            SubscribeLocalEvent<NDAutoClimbComponent, MoveInputEvent>(OnMoveInput);
            SubscribeLocalEvent<NDAutoClimbComponent, StartCollideEvent>(OnStartCollide);
        }
    }

    private void OnStartup(EntityUid uid, NDAutoClimbComponent component, ComponentStartup args)
    {
        if (TryComp<InputMoverComponent>(uid, out var input) && input.HasDirectionalMovement)
            _pending.Add(uid);
    }

    private void OnMoveInput(Entity<NDAutoClimbComponent> ent, ref MoveInputEvent args)
    {
        // The player may already be touching the obstacle when they start moving.
        if (args.HasDirectionalMovement)
            _pending.Add(ent.Owner);
    }

    private void OnStartCollide(Entity<NDAutoClimbComponent> ent, ref StartCollideEvent args)
    {
        if (args.OurFixture.Hard && args.OtherFixture.Hard && HasComp<ClimbableComponent>(args.OtherEntity))
            _pending.Add(ent.Owner);
    }

    private void OnShutdown(EntityUid uid, NDAutoClimbComponent component, ComponentShutdown args)
    {
        _pending.Remove(uid);
        if (!_timing.ApplyingState && (_net.IsServer || uid == _player.LocalEntity))
            StopAttempt(uid, component);
    }

    private void StopAttempt(EntityUid uid, NDAutoClimbComponent component)
    {
        if (component.ActionIndex is { } index && _doAfter.IsRunning(uid, index))
            _doAfter.Cancel(uid, index);

        component.Target = null;
        component.ActionIndex = null;
    }

    public override void Update(float frameTime)
    {
        // Re-evaluate the local contact on every prediction replay. Collision events
        // are not guaranteed to fire again after the server corrects our position.
        if (_net.IsClient)
        {
            if (_player.LocalEntity is { } local && !IsPaused(local))
                UpdateClimber(local);

            return;
        }

        (_pending, _processing) = (_processing, _pending);
        foreach (var uid in _processing)
        {
            if (!TerminatingOrDeleted(uid) && (IsPaused(uid) || UpdateClimber(uid)))
                _pending.Add(uid);
        }
        _processing.Clear();
    }

    private bool UpdateClimber(EntityUid uid)
    {
        if (!TryComp<NDAutoClimbComponent>(uid, out var autoClimb))
            return false;

        var touching = false;
        EntityUid? target = null;
        if (TryComp<ClimbingComponent>(uid, out var climbing) &&
            TryComp<InputMoverComponent>(uid, out var input) && input.HasDirectionalMovement &&
            TryComp<FixturesComponent>(uid, out var fixtures))
        {
            target = FindObstacle(uid, fixtures, input.WishDir, out touching);
            if (!input.CanMove || !climbing.CanClimb || climbing.IsClimbing)
                target = null;
        }

        if (autoClimb.Target == target && (target != null || autoClimb.ActionIndex == null))
            return touching;

        StopAttempt(uid, autoClimb);
        if (target is { } obstacle && climbing != null && !HasPendingClimb(uid, climbing))
        {
            autoClimb.Target = obstacle;
            if (_climb.TryClimb(uid, uid, obstacle, out var action, climbing: climbing))
                autoClimb.ActionIndex = action?.Index;
        }

        Dirty(uid, autoClimb);
        return touching;
    }

    private bool HasPendingClimb(EntityUid uid, ClimbingComponent climbing)
    {
        // A different user may be lifting this mob onto a surface.
        if (climbing.DoAfter is { } action && action.Uid != uid && _doAfter.IsRunning(action))
            return true;

        // ClimbingComponent.DoAfter is not rolled back. Check the replicated actions
        // before TryClimb, which cancels duplicates even when it rejects the new one.
        if (!TryComp<DoAfterComponent>(uid, out var actions))
            return false;

        foreach (var pending in actions.DoAfters.Values)
        {
            if (!pending.Completed && !pending.Cancelled && pending.Args.Used == uid &&
                HasComp<ClimbableComponent>(pending.Args.Target))
                return true;
        }

        return false;
    }

    private EntityUid? FindObstacle(EntityUid uid, FixturesComponent fixtures, Vector2 wish, out bool touching)
    {
        touching = false;
        // Platform fixtures sit on tile edges. Their entity origin can be behind the player.
        var direction = wish == Vector2.Zero ? Vector2.Zero : Vector2.Normalize(wish);
        var best = 0.5f;
        EntityUid? target = null;
        var contacts = _physics.GetContacts((uid, fixtures));
        while (contacts.MoveNext(out var contact))
        {
            if (!contact.Hard || !contact.IsTouching || contact.Manifold.PointCount == 0)
                continue;

            var other = contact.OtherEnt(uid);
            if (!TryComp<ClimbableComponent>(other, out var surface) || !surface.Vaultable ||
                !(_tags.HasTag(other, Platform) || _tags.HasTag(other, WindowFrame)))
                continue;

            touching = true;
            if (direction == Vector2.Zero)
                continue;

            contact.GetWorldManifold(
                _physics.GetPhysicsTransform(contact.EntityA),
                _physics.GetPhysicsTransform(contact.EntityB),
                out var normal);
            var alignment = Vector2.Dot(direction, contact.EntityA == uid ? normal : -normal);
            // Contact enumeration order can differ on the client and server.
            if (alignment < best || alignment == best &&
                (target is not { } previous || GetNetEntity(other).Id >= GetNetEntity(previous).Id))
                continue;

            best = alignment;
            target = other;
        }

        return target;
    }
}
