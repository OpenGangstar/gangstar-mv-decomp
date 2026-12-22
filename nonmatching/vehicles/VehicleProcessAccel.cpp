// Reconstructed from Miami retail assembly (Vehicle::_processAccel).
// The engine target speed is interpolated between the current and next
// gear ratios by the progress through the current gear, using the
// translation unit's gear profile table. The unit's header statics are
// reproduced, in retail order and size, as a zero-initialised .bss block;
// their dynamic initial values are not reconstructed here.
// Struct layout follows audio's nonmatching Vehicle::_adjustEnginePitch.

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
    unsigned int gearCount;    // +0
    float minPitch;            // +4
    float maxPitch;            // +8
    float shiftDrop;           // +12
    const float* shiftSpeeds;  // +16, normalised speed of each upshift
    const float* gearRatios;   // +20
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

struct EngineSound {
    unsigned short flags;      // +0; 8 = accelerating
    unsigned char unobserved2[138];
    int pendingAccel;          // +140
};

class Vehicle {
public:
    void _processAccel(int accel);

    unsigned char unobserved0[0x64];
    int state;                 // 0x64
    unsigned char unobserved68[0x8c - 0x68];
    float engineScale;         // 0x8c
    unsigned char unobserved90[4];
    float idleRpm;             // 0x94
    unsigned char unobserved98[0x118 - 0x98];
    int gearProfile;           // 0x118
    unsigned char unobserved11c[0x18c - 0x11c];
    float rpmScale;            // 0x18c
    unsigned char unobserved190[4];
    int gear;                  // 0x194
    unsigned char unobserved198[0x1ac - 0x198];
    float targetRpm;           // 0x1ac
    float throttle;            // 0x1b0
    unsigned char unobserved1b4[0x1fc - 0x1b4];
    float maximumSpeed;        // 0x1fc
    unsigned char unobserved200[0x250 - 0x200];
    EngineSound* engineSound;  // 0x250
    unsigned char unobserved254[0x3d4 - 0x254];
    float speed;               // 0x3d4
};

void Vehicle::_processAccel(int accel)
{
    using namespace gameloft::vehicle::gear_profiles;
    if (state == 3) {
        targetRpm = idleRpm * rpmScale;
    } else {
        const GearProfile& profile = profiles[gearProfile];
        float low;
        float high;
        float progress;
        if (profile.gearCount > 1) {
            low = engineScale * profile.gearRatios[gear - 1];
            high = engineScale * profile.gearRatios[gear];
            if (gear != 1) {
                const float lower = profile.shiftSpeeds[gear - 2];
                progress = (speed / 1000.0f * 3600.0f / maximumSpeed - lower)
                    / (profile.shiftSpeeds[gear - 1] - lower);
            } else {
                progress = speed / 1000.0f * 3600.0f / maximumSpeed / profile.shiftSpeeds[0];
            }
            if (progress < 0.0f)
                progress = 0.0f;
            else if (!(progress < 1.0f))
                progress = 1.0f;
        } else {
            high = engineScale * profile.gearRatios[gear - 1];
            low = 0.0f;
            progress = 1.0f;
        }
        targetRpm = ((high - low) * progress + low) * rpmScale;
    }
    throttle = (float)accel / -100.0f + throttle;
    if (throttle < 0.0f)
        throttle = 0.0f;
    EngineSound* sound = engineSound;
    sound->flags &= ~8;
    sound->pendingAccel = 0;
}
