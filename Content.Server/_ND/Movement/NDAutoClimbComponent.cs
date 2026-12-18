using Content.Shared.DoAfter;

namespace Content.Server._ND.Movement;

[RegisterComponent, Access(typeof(NDAutoClimbSystem))]
public sealed partial class NDAutoClimbComponent : Component
{
    // Remember rejected attempts too, so holding a direction cannot spam TryClimb.
    public EntityUid? Target;
    public DoAfterId? Action;
}
