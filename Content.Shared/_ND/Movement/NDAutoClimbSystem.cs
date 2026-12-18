using System.Numerics;
using Content.Shared.Climbing.Components;
using Content.Shared.Climbing.Systems;
using Content.Shared.DoAfter;
using Content.Shared.Movement.Components;
using Content.Shared.Tag;
using Robust.Shared.Network;
using Robust.Shared.Physics;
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

    public override void Initialize()
    {
        base.Initialize();
        SubscribeLocalEvent<NDAutoClimbComponent, ComponentShutdown>(OnShutdown);
    }

    private void OnShutdown(EntityUid uid, NDAutoClimbComponent component, ComponentShutdown args)
    {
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
        var query = EntityQueryEnumerator<NDAutoClimbComponent, InputMoverComponent, ClimbingComponent, FixturesComponent>();
        while (query.MoveNext(out var uid, out var autoClimb, out var input, out var climbing, out var fixtures))
        {
            if (_net.IsClient && uid != _player.LocalEntity)
                continue;

            var target = input.CanMove && input.HasDirectionalMovement && climbing.CanClimb && !climbing.IsClimbing
                ? FindObstacle(uid, fixtures, input.WishDir)
                : null;

            if (autoClimb.Target == target)
                continue;

            StopAttempt(uid, autoClimb);
            if (target is { } obstacle && !_doAfter.IsRunning(climbing.DoAfter))
            {
                autoClimb.Target = obstacle;
                if (_climb.TryClimb(uid, uid, obstacle, out var action, climbing: climbing))
                    autoClimb.ActionIndex = action?.Index;
            }

            Dirty(uid, autoClimb);
        }
    }

    private EntityUid? FindObstacle(EntityUid uid, FixturesComponent fixtures, Vector2 wish)
    {
        if (wish == Vector2.Zero)
            return null;

        // Platform fixtures sit on tile edges. Their entity origin can be behind the player.
        var direction = Vector2.Normalize(wish);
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

            contact.GetWorldManifold(
                _physics.GetPhysicsTransform(contact.EntityA),
                _physics.GetPhysicsTransform(contact.EntityB),
                out var normal);
            var alignment = Vector2.Dot(direction, contact.EntityA == uid ? normal : -normal);
            if (alignment <= best)
                continue;

            best = alignment;
            target = other;
        }

        return target;
    }
}
