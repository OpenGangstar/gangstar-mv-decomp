// Adapted from Gangstar West Coast Hustle. See ../world/WCH-LICENSE.txt.

class CHudManager;

// Only the consumed virtual slots and fields are described here.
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
    enum ThrottleMode {
        Throttle70000 = 0x00070000,
        ThrottleC004 = 0x0000c004,
        Throttle300008 = 0x00300008
    };

    void setThrottleMode(ThrottleMode mode) __attribute__((weak));
};

namespace {

struct HudThrottleStorage {
    unsigned char unobservedPrefix[12];
    IHud* drivingHud;
    unsigned char unobservedBetween[16];
    CHudManager::ThrottleMode throttleMode;
};

typedef char CheckThrottleStorage[
    sizeof(unsigned long long) == 8 && sizeof(IHud*) == 4
    && sizeof(CHudManager::ThrottleMode) == 4
    && __builtin_offsetof(HudThrottleStorage, drivingHud) == 12
    && __builtin_offsetof(HudThrottleStorage, throttleMode) == 32 ? 1 : -1];

} // namespace

void CHudManager::setThrottleMode(ThrottleMode mode)
{
    HudThrottleStorage& hud = *reinterpret_cast<HudThrottleStorage*>(this);

    switch (mode) {
    case Throttle70000:
        hud.drivingHud->visibilityBits |= mode;
        hud.drivingHud->visibilityBits &= ~0x0030c00cULL;
        hud.throttleMode = mode;
        break;
    case Throttle300008:
    case ThrottleC004: {
        IHud* driver = hud.drivingHud;
        const unsigned long long visibilityBits = driver->visibilityBits;
        if (visibilityBits & 0x00800000ULL) {
            driver->visibilityBits = visibilityBits | Throttle300008;
            hud.drivingHud->visibilityBits &= ~0x0007c004ULL;
            hud.throttleMode = Throttle300008;
        } else {
            driver->visibilityBits = visibilityBits | ThrottleC004;
            hud.drivingHud->visibilityBits &= ~0x00370008ULL;
            hud.throttleMode = ThrottleC004;
        }
        break;
    }
    }

    if (hud.drivingHud->isVisible()) {
        hud.drivingHud->hide();
        hud.drivingHud->show();
    }
}
