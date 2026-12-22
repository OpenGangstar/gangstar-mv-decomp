// Vehicle::_adjustEnginePitch(unsigned int), Miami reconstruction from retail assembly.
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp:853 has the same name and role (see src/game/world/WCH-LICENSE.txt),
// but Miami's gear profiles carry pitch bounds and normalised shift points, so the body is rebuilt
// from the retail code.
// Updates gearProgress and the engine pitch speed for the current gear, and returns the
// engine-load weight (1 - progress in first or reverse, 0 in higher gears, 1 without gears).
// The translation unit's header statics are reproduced, in retail order and size, as a
// zero-initialised .bss block; their initial values are not reconstructed here.
// Partial ABI views only.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
}

namespace ps {
static glitch::core::vector3d<float> vHalf __attribute__((used));
}
}

namespace gameloft {
namespace ai {
struct VehicleKind {
    int type;
    int flags;
};

static VehicleKind civ_vehicle __attribute__((used));
static VehicleKind cop_vehicle __attribute__((used));
static VehicleKind scripted_vehicle __attribute__((used));
}

namespace vehicle {
namespace gear_profiles {
struct GearProfile {
    unsigned int gearCount;                    // +0
    float minPitch;                            // +4
    float maxPitch;                            // +8
    float shiftDrop;                           // +12
    const float* shiftSpeeds;                  // +16, normalised speed of each upshift
    int unobserved20;                          // +20
};

static GearProfile car0 __attribute__((used));
static GearProfile car1 __attribute__((used));
static GearProfile car2 __attribute__((used));
static GearProfile truck1 __attribute__((used));
static GearProfile boat1 __attribute__((used));
static GearProfile boat2 __attribute__((used));
static GearProfile bike2 __attribute__((used));
static GearProfile profiles[7];
}
}
}

namespace irr {
namespace core {
template<class T> inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template<class T> inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }
template<class T> inline const T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}
}
}

using irr::core::clamp;

class Vehicle {
public:
    float _adjustEnginePitch(unsigned int speed);

    unsigned char unobserved0[0x118];
    int gearProfile;                           // 0x118
    float gearProgress;                        // 0x11c
    unsigned char unobserved120[0x134 - 0x120];
    glitch::core::vector3d<float> velocity;    // 0x134
    unsigned char unobserved140[0x194 - 0x140];
    int gear;                                  // 0x194
    unsigned char unobserved198[0x1f8 - 0x198];
    float enginePitchSpeed;                    // 0x1f8
    float maximumSpeed;                        // 0x1fc
    unsigned char unobserved200[0x2a0 - 0x200];
    float maximumVelocity;                     // 0x2a0
};

float Vehicle::_adjustEnginePitch(unsigned int speed)
{
    using namespace gameloft::vehicle::gear_profiles;
    const GearProfile& profile = profiles[gearProfile];
    const float range = profile.maxPitch - profile.minPitch;
    const float speedValue = (float)speed;
    float pitch;
    float weight;
    const float normalised = speedValue / maximumSpeed;
    if (profile.gearCount > 1) {
        if (gear == -1 || gear == 1) {
            const float firstShift = profile.shiftSpeeds[0];
            weight = gearProgress = normalised / firstShift;
            pitch = range * weight + profile.minPitch;
            if (gear == -1 && firstShift < normalised)
                pitch = profile.maxPitch;
        } else {
            const float lower = profile.shiftSpeeds[gear - 2];
            gearProgress = (normalised - lower) / (profile.shiftSpeeds[gear - 1] - lower);
            pitch = profile.shiftDrop + profile.minPitch + gearProgress * (range - profile.shiftDrop);
            weight = 1.0f;
        }
    } else {
        gearProgress = (velocity.X * velocity.X + velocity.Y * velocity.Y + velocity.Z * velocity.Z)
            / (maximumVelocity * maximumVelocity);
        pitch = range * gearProgress + profile.minPitch;
        weight = 0.0f;
    }

    gearProgress = clamp(gearProgress, 0.0f, 1.0f);

    enginePitchSpeed = speedValue * 0.2f + pitch * maximumSpeed * 0.75 * 0.8f;
    if (enginePitchSpeed < 0.0f)
        enginePitchSpeed = 0.0f;
    return 1.0f - weight;
}
