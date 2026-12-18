#nullable enable
using Content.IntegrationTests.Tests.Movement;
using Content.Shared._ND.Movement;
using Content.Shared.Climbing.Systems;
using Content.Shared.DoAfter;
using Robust.Shared.Input;
using Robust.Shared.Maths;
using ClimbingComponent = Content.Shared.Climbing.Components.ClimbingComponent;

namespace Content.IntegrationTests.Tests._ND.Movement;

public sealed class NDAutoClimbingTest : MovementTest
{
    protected override string PlayerPrototype => "CMMobHuman";

    [Test]
    public async Task DroneInheritsAutoClimb()
    {
        var drone = await SpawnTarget("CMXenoDrone");
        Assert.That(SEntMan.HasComponent<NDAutoClimbComponent>(ToServer(drone)), Is.True);
    }

    [Test]
    public async Task WithoutAutoClimbComponentFrameBlocksMovement()
    {
        await SpawnTarget("RMCWindowFrameAlmayer");
        await Server.WaitPost(() => SEntMan.RemoveComponent<NDAutoClimbComponent>(ToServer(Player)));
        await Move(DirectionFlag.East, 3f);
        Assert.That(Delta(), Is.GreaterThan(0));
    }

    [TestCase("RMCWindowFrameAlmayer")]
    [TestCase("CMPlatformCorner")]
    public async Task WalkOverObstacle(string prototype)
    {
        await SpawnTarget(prototype);
        await Move(DirectionFlag.East, 3f);

        // The corner's east edge is offset from the tile center.
        Assert.That(Delta(), Is.LessThan(-0.8f));
        await Move(DirectionFlag.West, 3f);
        Assert.That(Delta(), Is.GreaterThan(0.8f));
    }

    [Test]
    public async Task MovementDoesNotCancelServerInitiatedClimb()
    {
        var frame = await SpawnTarget("RMCWindowFrameAlmayer");
        await Move(DirectionFlag.East, 0.5f);
        await RunSeconds(0.5f);

        var user = ToServer(Player);
        var system = SEntMan.System<ClimbSystem>();
        await Server.WaitPost(() => system.TryClimb(user, user, ToServer(frame), out _));
        await RunSeconds(0.3f);
        var action = Comp<ClimbingComponent>(Player).DoAfter;
        Assert.That(action, Is.Not.Null);

        await Move(DirectionFlag.East, 0.4f);
        var clientActions = CEntMan.System<SharedDoAfterSystem>();
        Assert.That(clientActions.IsRunning(ToClient(Player), action.Value.Index), Is.True);
        Assert.That(Comp<ClimbingComponent>(Player).DoAfter, Is.EqualTo(action));
        await RunSeconds(1.5f);
        Assert.That(Comp<ClimbingComponent>(Player).IsClimbing, Is.True);
    }

    [Test]
    public async Task RemovingAbilityCancelsPendingClimb()
    {
        await SpawnTarget("RMCWindowFrameAlmayer");
        await SetMovementKey(DirectionFlag.East, BoundKeyState.Down);
        await RunSeconds(0.5f);
        var climbing = Comp<ClimbingComponent>(Player);
        Assert.That(climbing.DoAfter, Is.Not.Null);

        await Server.WaitPost(() => SEntMan.RemoveComponent<NDAutoClimbComponent>(ToServer(Player)));
        await RunSeconds(2f);
        await SetMovementKey(DirectionFlag.East, BoundKeyState.Up);
        Assert.That(climbing.DoAfter, Is.Null);
        Assert.That(climbing.IsClimbing, Is.False);
        Assert.That(Delta(), Is.GreaterThan(0));
    }

    [Test]
    public async Task ReleaseCancelsAutomaticClimb()
    {
        await SpawnTarget("RMCWindowFrameAlmayer");
        var climbing = Comp<ClimbingComponent>(Player);
        await SetMovementKey(DirectionFlag.East, BoundKeyState.Down);
        await RunSeconds(0.5f);
        Assert.That(climbing.DoAfter, Is.Not.Null);
        // ClimbingComponent.DoAfter is not replicated. Only a local TryClimb can set it.
        var clientClimbing = CEntMan.GetComponent<ClimbingComponent>(ToClient(Player));
        Assert.That(clientClimbing.DoAfter?.Index, Is.EqualTo(climbing.DoAfter?.Index));

        await SetMovementKey(DirectionFlag.East, BoundKeyState.Up);
        await RunSeconds(2f);
        Assert.That(climbing.DoAfter, Is.Null);
        Assert.That(climbing.IsClimbing, Is.False);
        Assert.That(Delta(), Is.GreaterThan(0));
        Assert.That(clientClimbing.IsClimbing, Is.False);

        // Resuming movement against the same frame need not produce another collision.
        await Move(DirectionFlag.East, 3f);
        Assert.That(Delta(), Is.LessThan(-0.8f));
    }
}
