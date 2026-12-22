// Reconstructed from Miami retail assembly.
// Vehicle control handler activation and CControlManager handler resets.
// Driving and flying handlers attach events 9, 11, 14, 13 and 6 (flying
// also 7), select the HUD from the target's level-object type and set the
// player's driving flag; flying also saves and restores the HUD steering
// mode.

class IEventReceiver {
public:
    virtual void onEvent();
};

class EventManager {
public:
    static EventManager* s_eventManager;
    bool detach(int type, IEventReceiver* receiver);
    bool attach(int type, IEventReceiver* receiver);
};

class DebugConsole {
public:
    static DebugConsole* getInstance();
    void activateProfile(int profile);
};

class LevelObject {
public:
    static unsigned char s_type[];
    virtual void unknownLevelObjectSlot0();
    unsigned char unobserved4[32];
    unsigned char typeId;  // +36
};

class PlayerPrimary {
public:
    virtual void unknownPlayerSlot0();
    virtual void unknownPlayerSlot1();
    virtual void unknownPlayerSlot2();
    virtual void unknownPlayerSlot3();
    virtual void unknownPlayerSlot4();
    virtual void unknownPlayerSlot5();
    virtual void unknownPlayerSlot6();
    virtual void unknownPlayerSlot7();
    virtual void unknownPlayerSlot8();
    virtual void unknownPlayerSlot9();
    virtual void unknownPlayerSlot10();
    virtual void unknownPlayerSlot11();
    virtual void unknownPlayerSlot12();
    virtual void resetControls(int value);  // slot 13 (+52)
    virtual void unknownPlayerSlot14();
    virtual void unknownPlayerSlot15();
    virtual void unknownPlayerSlot16();
    virtual LevelObject* getVehicle();      // slot 17 (+68)
};

class Player : public PlayerPrimary, public LevelObject {
public:
    static Player* s_player;
    unsigned char unobserved44[0x588 - 44];
    unsigned int stateFlags;  // +0x588; 0x1000 = driving controls
};

class CHudManager {
public:
    enum SteeringMode { SteeringModeFlying = 0x800000 };
    static CHudManager* s_hudManager;
    void driving();
    void flying();
    void setSteeringMode(SteeringMode mode);

    unsigned char unobserved0[28];
    SteeringMode m_steeringMode;  // +28
};

class IControlHandler : public IEventReceiver {
public:
    virtual void unknownHandlerSlot1();
    virtual void unknownHandlerSlot2();
    virtual void enter(float duration);       // slot 3 (+12)
    virtual void deactivateHandler();         // slot 4 (+16)
    virtual void unknownHandlerSlot5();
    virtual void unknownHandlerSlot6();
    virtual void activateHandler();           // slot 7 (+28)
    virtual void exit();                      // slot 8 (+32)
    virtual void setTarget(LevelObject* target);  // slot 9 (+36)
};

class DrivingControlHandler : public IControlHandler {
public:
    void deactivate();
    void activate();

    LevelObject* m_target;  // +4
    unsigned char unobserved8[4];
    int m_input[6];         // +12
};

class FlyingControlHandler : public IControlHandler {
public:
    void deactivate();
    void activate();

    LevelObject* m_target;  // +4
    unsigned char unobserved8[4];
    int m_input[6];         // +12
    CHudManager::SteeringMode m_savedSteeringMode;  // +36
};

class CControlManager {
public:
    void exitSniping(bool enabled, bool immediate);
    void resetToPlayer();
    void enter(int handler);

private:
    IControlHandler* m_activeHandler;   // +0
    IControlHandler* m_onFoot;          // +4
    IControlHandler* m_driving;         // +8
    IControlHandler* m_flying;          // +12
    IControlHandler* m_sniper;          // +16
    unsigned char unknown20[6];
    bool m_enabled;                     // +26
    unsigned char unknown27[5];
    int m_value32;                      // +32
};

void DrivingControlHandler::deactivate()
{
    EventManager* events = EventManager::s_eventManager;
    events->detach(9, this);
    events->detach(11, this);
    events->detach(14, this);
    events->detach(13, this);
    events->detach(6, this);
    DebugConsole::getInstance()->activateProfile(3);
}

void FlyingControlHandler::deactivate()
{
    EventManager* events = EventManager::s_eventManager;
    events->detach(7, this);
    events->detach(9, this);
    events->detach(11, this);
    events->detach(14, this);
    events->detach(13, this);
    events->detach(6, this);
    DebugConsole::getInstance()->activateProfile(3);
    if (m_savedSteeringMode != CHudManager::SteeringModeFlying)
        CHudManager::s_hudManager->setSteeringMode(m_savedSteeringMode);
}

void DrivingControlHandler::activate()
{
    for (int i = 0; i < 6; i++)
        m_input[i] = 0;
    if (LevelObject::s_type[m_target->typeId] == 6)
        CHudManager::s_hudManager->flying();
    else
        CHudManager::s_hudManager->driving();
    EventManager* events = EventManager::s_eventManager;
    events->attach(9, this);
    events->attach(11, this);
    events->attach(14, this);
    events->attach(13, this);
    events->attach(6, this);
    DebugConsole::getInstance()->activateProfile(3);
    Player::s_player->stateFlags |= 0x1000;
}

void FlyingControlHandler::activate()
{
    for (int i = 0; i < 6; i++)
        m_input[i] = 0;
    CHudManager* hud;
    if (LevelObject::s_type[m_target->typeId] == 6) {
        hud = CHudManager::s_hudManager;
        hud->flying();
    } else {
        hud = CHudManager::s_hudManager;
        hud->driving();
    }
    EventManager* events = EventManager::s_eventManager;
    events->attach(7, this);
    events->attach(9, this);
    events->attach(11, this);
    events->attach(14, this);
    events->attach(13, this);
    events->attach(6, this);
    DebugConsole::getInstance()->activateProfile(3);
    m_savedSteeringMode = hud->m_steeringMode;
    if (m_savedSteeringMode != CHudManager::SteeringModeFlying)
        CHudManager::s_hudManager->setSteeringMode(CHudManager::SteeringModeFlying);
    Player::s_player->stateFlags |= 0x1000;
}

void CControlManager::exitSniping(bool enabled, bool immediate)
{
    m_enabled = enabled;
    if (immediate) {
        m_activeHandler->exit();
        m_activeHandler->deactivateHandler();
        m_activeHandler = m_onFoot;
        m_activeHandler->enter(0.3f);
        m_activeHandler->activateHandler();
        m_value32 = 0;
        Player::s_player->resetControls(0);
    } else {
        enter(0);
    }
}

void CControlManager::resetToPlayer()
{
    if (m_onFoot)
        m_onFoot->setTarget(Player::s_player);
    if (m_driving)
        m_driving->setTarget(Player::s_player->getVehicle());
    if (m_flying)
        m_flying->setTarget(Player::s_player->getVehicle());
    if (m_sniper)
        m_sniper->setTarget(Player::s_player);
}
