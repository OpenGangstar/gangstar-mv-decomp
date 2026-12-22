// Adapted from gangstar-wch-decomp 69988911, src/game/hud/CHudManager.cpp:421. See src/game/world/WCH-LICENSE.txt.
// Miami steering modes are bit masks (0x80000, 0x800000, 2, default 1) over
// the driving HUD's control flags; the throttle layout follows the steering
// layout and the HUD is re-shown when visible.

class DrivingHud {
public:
    virtual void show();        // slot 0
    virtual void hide();        // slot 1
    virtual bool isVisible();   // slot 2

    bool hasControls(unsigned int mask) const { return (controls & mask) == mask; }

    unsigned char unobserved4[4];
    unsigned int controls;  // +8
};

class CHudManager {
public:
    enum SteeringMode {
        STEERING_BUTTONS = 2,
        STEERING_WHEEL = 0x80000,
        STEERING_TILT = 0x800000
    };
    enum ThrottleMode {
        THROTTLE_PEDALS = 0xc004,
        THROTTLE_STICK = 0x300008
    };

    void setSteeringMode(SteeringMode mode);
    void setThrottleMode(ThrottleMode mode);

private:
    unsigned char unobserved0[12];
    DrivingHud* drivingHud;  // +12
    unsigned char unobserved16[12];
    SteeringMode steeringMode;  // +28
};

void CHudManager::setSteeringMode(SteeringMode mode)
{
    steeringMode = mode;
    switch (mode) {
    case STEERING_BUTTONS:
        drivingHud->controls |= mode;
        drivingHud->controls &= ~0x880001u;
        break;
    case STEERING_WHEEL:
        drivingHud->controls |= mode;
        drivingHud->controls &= ~0x800003u;
        break;
    case STEERING_TILT:
        drivingHud->controls |= mode;
        drivingHud->controls &= ~0x80003u;
        break;
    default:
        drivingHud->controls |= 1;
        drivingHud->controls &= ~0x880002u;
        break;
    }
    if (mode == STEERING_TILT) {
        if (drivingHud->hasControls(0xc004) || drivingHud->hasControls(0x8004))
            setThrottleMode(THROTTLE_STICK);
    } else {
        if (drivingHud->hasControls(0x300008) || drivingHud->hasControls(0x200008))
            setThrottleMode(THROTTLE_PEDALS);
    }
    if (drivingHud->isVisible()) {
        drivingHud->hide();
        drivingHud->show();
    }
}
