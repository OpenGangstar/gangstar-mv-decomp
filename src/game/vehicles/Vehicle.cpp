// Partial declaration for the isolated, layout-independent accessor.
// The retail ABI establishes a 32-bit return value; the enum type is unknown.
class Vehicle
{
public:
    int getLeftEjectAnimation();
    int getRightEjectAnimation();
    int getMarkerType();
};

int Vehicle::getLeftEjectAnimation()
{
    return 147;
}

int Vehicle::getRightEjectAnimation()
{
    return 147;
}

// Adapted from gangstar-wch-decomp 69988911, src/game/vehicles/Vehicle.cpp.
// License retained in ../rendering/WCH-LICENSE.txt.
// The original enum type remains unknown.
int __attribute__((weak)) Vehicle::getMarkerType()
{
    return -1;
}
