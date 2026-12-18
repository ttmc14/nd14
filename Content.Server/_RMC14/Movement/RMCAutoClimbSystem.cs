using System.Numerics;
using Content.Shared.Climbing.Components;
using Content.Shared.Climbing.Systems;
using Content.Shared.DoAfter;
using Content.Shared.Movement.Components;
using Content.Shared.Tag;
using Robust.Shared.Physics;
using Robust.Shared.Physics.Systems;
using Robust.Shared.Player;
using Robust.Shared.Prototypes;

namespace Content.Server._RMC14.Movement;

public sealed partial class RMCAutoClimbSystem : EntitySystem
{
    [Dependency] private ClimbSystem _climb = default!;
    [Dependency] private SharedDoAfterSystem _doAfter = default!;
    [Dependency] private SharedPhysicsSystem _physics = default!;
    [Dependency] private TagSystem _tags = default!;

    private static readonly ProtoId<TagPrototype> Platform = "Platform";
    private static readonly ProtoId<TagPrototype> WindowFrame = "WindowFrame";

    // One attempt per continuous push, including rejected or interrupted climbs.
    private readonly Dictionary<EntityUid, (EntityUid Target, DoAfterId? Action)> _attempts = new();

    public override void Initialize()
    {
        base.Initialize();
        SubscribeLocalEvent<ClimbingComponent, PlayerDetachedEvent>(OnPlayerDetached);
    }

    private void OnPlayerDetached(Entity<ClimbingComponent> ent, ref PlayerDetachedEvent args)
    {
        StopAttempt(ent.Owner);
    }

    private void StopAttempt(EntityUid uid)
    {
        if (_attempts.Remove(uid, out var attempt) && _doAfter.IsRunning(attempt.Action))
            _doAfter.Cancel(attempt.Action);
    }

    public override void Update(float frameTime)
    {
        var players = EntityQueryEnumerator<ActorComponent, InputMoverComponent, ClimbingComponent, FixturesComponent>();
        while (players.MoveNext(out var uid, out _, out var input, out var climbing, out var fixtures))
        {
            var target = input.CanMove && input.HasDirectionalMovement && climbing.CanClimb && !climbing.IsClimbing
                ? FindObstacle(uid, fixtures, input.WishDir)
                : null;

            if (_attempts.TryGetValue(uid, out var attempt) && attempt.Target == target)
                continue;

            StopAttempt(uid);
            if (target is not { } obstacle || _doAfter.IsRunning(climbing.DoAfter))
                continue;

            _climb.TryClimb(uid, uid, obstacle, out var action, climbing: climbing);
            _attempts[uid] = (obstacle, action);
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
