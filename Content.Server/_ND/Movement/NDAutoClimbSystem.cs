using System.Numerics;
using Content.Shared.Climbing.Components;
using Content.Shared.Climbing.Systems;
using Content.Shared.DoAfter;
using Content.Shared.Movement.Components;
using Content.Shared.Tag;
using Robust.Shared.Physics;
using Robust.Shared.Physics.Systems;
using Robust.Shared.Prototypes;

namespace Content.Server._ND.Movement;

public sealed partial class NDAutoClimbSystem : EntitySystem
{
    [Dependency] private ClimbSystem _climb = default!;
    [Dependency] private SharedDoAfterSystem _doAfter = default!;
    [Dependency] private SharedPhysicsSystem _physics = default!;
    [Dependency] private TagSystem _tags = default!;

    private static readonly ProtoId<TagPrototype> Platform = "Platform";
    private static readonly ProtoId<TagPrototype> WindowFrame = "WindowFrame";

    public override void Initialize()
    {
        base.Initialize();
        SubscribeLocalEvent<NDAutoClimbComponent, ComponentShutdown>(OnShutdown);
    }

    private void OnShutdown(EntityUid uid, NDAutoClimbComponent component, ComponentShutdown args)
    {
        StopAttempt(component);
    }

    private void StopAttempt(NDAutoClimbComponent component)
    {
        if (_doAfter.IsRunning(component.Action))
            _doAfter.Cancel(component.Action);

        component.Target = null;
        component.Action = null;
    }

    public override void Update(float frameTime)
    {
        var query = EntityQueryEnumerator<NDAutoClimbComponent, InputMoverComponent, ClimbingComponent, FixturesComponent>();
        while (query.MoveNext(out var uid, out var autoClimb, out var input, out var climbing, out var fixtures))
        {
            var target = input.CanMove && input.HasDirectionalMovement && climbing.CanClimb && !climbing.IsClimbing
                ? FindObstacle(uid, fixtures, input.WishDir)
                : null;

            if (autoClimb.Target == target)
                continue;

            StopAttempt(autoClimb);
            if (target is not { } obstacle || _doAfter.IsRunning(climbing.DoAfter))
                continue;

            autoClimb.Target = obstacle;
            _climb.TryClimb(uid, uid, obstacle, out autoClimb.Action, climbing: climbing);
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
