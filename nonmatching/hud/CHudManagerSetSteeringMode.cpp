// Adapted from Gangstar West Coast Hustle. See ../world/WCH-LICENSE.txt.

class CHudManager;

// This declaration covers the consumed virtual slots and fields.
class IHud {
    friend class CHudManager;

public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;

protected:
    bool visible;
    unsigned long long visibilityBits;
};

class CHudManager {
public:
    enum SteeringMode {
        Steering2 = 2,
        Steering80000 = 0x00080000,
        Steering800000 = 0x00800000
    };

    enum ThrottleMode {
        ThrottleC004 = 0x0000c004,
        Throttle300008 = 0x00300008
    };

    void setSteeringMode(SteeringMode mode);
    void setThrottleMode(ThrottleMode mode);
};

namespace {

struct HudSteeringStorage {
    unsigned char unobservedPrefix[12];
    IHud* drivingHud;
    unsigned char unobservedBetween[12];
    CHudManager::SteeringMode steeringMode;
};

typedef char CheckSteeringStorage[
    sizeof(unsigned long long) == 8 && sizeof(IHud*) == 4
    && sizeof(CHudManager::SteeringMode) == 4
    && __builtin_offsetof(HudSteeringStorage, drivingHud) == 12
    && __builtin_offsetof(HudSteeringStorage, steeringMode) == 28 ? 1 : -1];

} // namespace

void CHudManager::setSteeringMode(SteeringMode mode)
{
    HudSteeringStorage& hud = *reinterpret_cast<HudSteeringStorage*>(this);
    hud.steeringMode = mode;

    switch (mode) {
    case Steering2:
        hud.drivingHud->visibilityBits |= mode;
        hud.drivingHud->visibilityBits &= ~0x00880001ULL;
        break;
    case Steering80000:
        hud.drivingHud->visibilityBits |= mode;
        hud.drivingHud->visibilityBits &= ~0x00800003ULL;
        break;
    case Steering800000:
        hud.drivingHud->visibilityBits |= mode;
        hud.drivingHud->visibilityBits &= ~0x00080003ULL;
        break;
    default:
        hud.drivingHud->visibilityBits |= 1ULL;
        hud.drivingHud->visibilityBits &= ~0x00880002ULL;
        break;
    }

    if (mode == Steering800000) {
        if ((0x0000c004ULL & hud.drivingHud->visibilityBits) == 0x0000c004ULL
            || (hud.drivingHud->visibilityBits & 0x00008004ULL) == 0x00008004ULL) {
            setThrottleMode(Throttle300008);
        }
    } else {
        if ((0x00300008ULL & hud.drivingHud->visibilityBits) == 0x00300008ULL
            || (hud.drivingHud->visibilityBits & 0x00200008ULL) == 0x00200008ULL) {
            setThrottleMode(ThrottleC004);
        }
    }

    if (hud.drivingHud->isVisible()) {
        hud.drivingHud->hide();
        hud.drivingHud->show();
    }
}
