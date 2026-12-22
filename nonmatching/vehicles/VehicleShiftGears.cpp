// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/vehicles/Vehicle.cpp:299. See src/game/world/WCH-LICENSE.txt.
// NONMATCHING: Vehicle::_shiftGears 0x34d134; see VehicleShiftGears.md.

namespace gameloft { namespace vehicle { namespace gear_profiles {
struct GearProfile {
    unsigned int gearCount;
    unsigned char unknown[12];
    const float* shiftSpeeds;
    unsigned char unknown20[4];
};
static GearProfile profiles[7];
} } }

class Vehicle
{
public:
    int getVelDirec();
    void _shiftGears(unsigned int speed);

    char m_pad0[0x118];
    int gearProfile;            // 0x118
    char m_pad11c[0x194 - 0x11c];
    int gear;                   // 0x194
    char m_pad198[0x1fc - 0x198];
    float gearSpeedScale;       // 0x1fc
};

void Vehicle::_shiftGears(unsigned int speed)
{
    if (getVelDirec() == 3) {
        gear = -1;
        return;
    }
    if (gear == -1)
        gear = 1;

    const int currentGear = gear;
    const gameloft::vehicle::gear_profiles::GearProfile& profile =
        gameloft::vehicle::gear_profiles::profiles[gearProfile];
    if (currentGear < profile.gearCount
        && static_cast<float>(speed) >= profile.shiftSpeeds[currentGear - 1] * gearSpeedScale)
        gear = currentGear + 1;
    else if (currentGear > 1
        && static_cast<float>(speed) < profile.shiftSpeeds[currentGear - 2] * gearSpeedScale)
        gear = currentGear - 1;
}
