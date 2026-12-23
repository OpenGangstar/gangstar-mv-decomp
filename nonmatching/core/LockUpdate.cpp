// Reconstructed from Miami retail assembly.
// Per-frame update of the lock-on marker: drops dead targets, blinks the
// marker colour on a one-second cycle and hides it while the player is
// in a vehicle.

namespace glitch {
namespace scene {
class ISceneNode {
public:
    virtual void v00(); virtual void v04(); virtual void v08(); virtual void v0c();
    virtual void v10(); virtual void v14(); virtual void v18(); virtual void v1c();
    virtual void v20(); virtual void v24(); virtual void v28(); virtual void v2c();
    virtual void v30(); virtual void v34(); virtual void v38(); virtual void v3c();
    virtual void v40(); virtual void v44();
    virtual void setVisible(bool visible);  // +0x48
};
}
}

class ITimer {
public:
    virtual void v00(); virtual void v04(); virtual void v08();
    virtual unsigned int getTime();         // +0x0c
};

struct GlitchDevice {
    unsigned char unknown0[32];
    ITimer* timer;              // +0x20
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    GlitchDevice* device;       // +0x179bc
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class Player {
public:
    virtual void v00(); virtual void v04(); virtual void v08(); virtual void v0c();
    virtual void v10();
    virtual bool isInVehicle();             // +0x14

    static Player* s_player;
};

class LevelObject {
public:
    virtual void v00(); virtual void v04(); virtual void v08(); virtual void v0c();
    virtual void v10(); virtual void v14(); virtual void v18(); virtual void v1c();
    virtual void v20(); virtual void v24(); virtual void v28(); virtual void v2c();
    virtual void v30(); virtual void v34(); virtual void v38(); virtual void v3c();
    virtual void v40(); virtual void v44(); virtual void v48(); virtual void v4c();
    virtual void v50(); virtual void v54(); virtual void v58(); virtual void v5c();
    virtual void v60(); virtual void v64(); virtual void v68(); virtual void v6c();
    virtual void v70(); virtual void v74(); virtual void v78(); virtual void v7c();
    virtual void v80();
    virtual int getHealth();                // +0x84
};

class Lock {
public:
    void update();
    void setTarget(LevelObject* target);
    void setColor(bool alternate);

    unsigned int blinkStart;    // +0x00
    LevelObject* target;        // +0x04
    glitch::scene::ISceneNode* node;    // +0x08
};

void Lock::update()
{
    if (ScriptManager::getInstance()->isInCinematic())
        setTarget(0);
    if (!target)
        return;
    if (target->getHealth() <= 0) {
        setTarget(0);
        node->setVisible(false);
        return;
    }
    GlitchDevice* device = Application::GetInstance()->device;
    unsigned int now = device->timer->getTime();
    if (now < blinkStart + 750) {
        if (now < blinkStart + 1000)
            setColor(false);
        else
            blinkStart = device->timer->getTime();
    } else if (__builtin_expect(now < blinkStart + 1000, 0)) {
        setColor(true);
    } else {
        blinkStart = device->timer->getTime();
    }
    node->setVisible(!Player::s_player->isInVehicle());
}
