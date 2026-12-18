using Robust.Shared.GameStates;

namespace Content.Shared._ND.Movement;

[RegisterComponent, NetworkedComponent, AutoGenerateComponentState]
[Access(typeof(NDAutoClimbSystem))]
public sealed partial class NDAutoClimbComponent : Component
{
    // Remember rejected attempts too, so holding a direction cannot spam TryClimb.
    [AutoNetworkedField]
    public EntityUid? Target;

    // Self-climbing always uses the owner as the DoAfter user.
    [AutoNetworkedField]
    public ushort? ActionIndex;
}
