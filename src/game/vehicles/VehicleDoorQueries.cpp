// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp:346-354. See src/game/world/WCH-LICENSE.txt.
// Partial Miami view. The first word models the observed virtual dispatch.
// Boolean storage and return types are inferred from use and WCH source.
class Vehicle {
public:
    bool isDoorOpened(bool left) const;
    bool isDoorOpening(bool left) const;

private:
    const void* dispatch;
    unsigned char unobserved04[0x3f4 - 4];
    bool leftDoorClosed;
    bool rightDoorClosed;
    unsigned char unobserved3f6[2];
    bool leftDoorOpening;
    bool rightDoorOpening;
};

bool Vehicle::isDoorOpened(bool left) const
{
    return !(left ? leftDoorClosed : rightDoorClosed);
}

bool Vehicle::isDoorOpening(bool left) const
{
    return left ? leftDoorOpening : rightDoorOpening;
}
