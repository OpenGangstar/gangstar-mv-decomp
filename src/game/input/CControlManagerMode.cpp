// Reconstructed from Miami retail assembly. Miami CControlManager differs from
// WCH: it holds the active handler at +0 and four handlers at +4..+16, and
// defers mode switches through a pending flag (+25), state (+28) and
// requested mode (+36).

class LevelObject;

class IControlHandler {
public:
    virtual ~IControlHandler();
    virtual void unknown2();
    virtual void unknown3();
    virtual void deactivate();  // slot 4 (+16)
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void exit();        // slot 8 (+32)
    virtual void setTarget(LevelObject* target);  // slot 9 (+36)

    LevelObject* target;  // +4
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class CControlManager {
public:
    void exit();
    void setTarget(LevelObject* target);
    LevelObject* getTarget() const;
    void enter(int mode);

private:
    IControlHandler* activeHandler;   // +0
    IControlHandler* onFootHandler;   // +4
    IControlHandler* drivingHandler;  // +8
    IControlHandler* flyingHandler;   // +12
    IControlHandler* sniperHandler;   // +16
    unsigned char unobserved20[5];
    bool pending;                     // +25
    bool unknown26;                   // +26
    bool unknown27;                   // +27
    int state;                        // +28
    int unknown32;                    // +32
    int requestedMode;                // +36
};

void CControlManager::exit()
{
    if (activeHandler) {
        activeHandler->exit();
        activeHandler->deactivate();
    }
    state = 0;
    unknown32 = 0;
    unknown26 = true;
    unknown27 = false;
}

void CControlManager::setTarget(LevelObject* target)
{
    if (activeHandler)
        activeHandler->setTarget(target);
}

LevelObject* CControlManager::getTarget() const
{
    if (activeHandler
        && (activeHandler == onFootHandler || activeHandler == drivingHandler
            || activeHandler == flyingHandler || activeHandler == sniperHandler))
        return activeHandler->target;
    return 0;
}

void CControlManager::enter(int mode)
{
    if (state == 3 || ScriptManager::getInstance()->isInCinematic()) {
        pending = true;
        requestedMode = mode;
        state = 4;
    }
}
