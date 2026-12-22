// Adapted from gangstar-wch-decomp 69988911, src/game/vehicles/Vehicle.cpp.
// License retained in ../rendering/WCH-LICENSE.txt.
// Vehicle::getMarkerType is a weak inline copy kept from retail TU Boat.cpp; the
// Vehicle.cpp accessors that shared this file moved to the Vehicle.cpp TU unit.
// The original enum type remains unknown.
class Vehicle
{
public:
    int getMarkerType();
};

int __attribute__((weak)) Vehicle::getMarkerType()
{
    return -1;
}
