// Reconstructed from Miami retail assembly.
// NONMATCHING: OnFootControlHandler::enter only (see OnFootControlHandlerEnter.md);
// the other functions here are EXACT in src/game/input/OnFootSniperEvents.cpp.
// On-foot and sniper control handlers: event dispatch (ignored while the
// control manager is locked, during cinematics or in the main menu), the
// on-foot enter transition and the shake-to-act accelerometer gesture.

class IEvent {
public:
    virtual void unknownEventSlot0();
    virtual void unknownEventSlot1();
    virtual int getType() const;  // slot 2 (+8)

    int eventID;  // +4
};

struct EvStickMove;
struct EvVirtualButton;

struct EvAcceleration : public IEvent {
    float z;  // +8
};

class EventManager;

class CControlManager {
public:
    bool isLocked() const;
    unsigned char unobserved0[26];
    bool m_sniping;  // +26
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unobserved0[0x179e4];
    CControlManager* m_controlManager;  // +0x179e4
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class LevelObject {
public:
    virtual void unknownLevelObjectSlot0();
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void enterMode(int mode, LevelObject* target, float duration, int flags);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void walking();
};

struct WeaponState {
    unsigned char unobserved0[284];
    unsigned int flags;  // +284; 1 = keeps controls
};

class Character : public LevelObject {
public:
    unsigned char unobserved4[12];
    WeaponState* weaponState;  // +16
    unsigned char unobserved20[0x666 - 20];
    bool shakeAction;          // +0x666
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
    virtual bool isPlayingAnim(int anim);   // slot 11 (+44)
    virtual void unknownPlayerSlot12();
    virtual void resetControls(int value);  // slot 13 (+52)
};

class Player : public PlayerPrimary, public Character {
public:
    static Player* s_player;
    unsigned char unobserved[0x71c - 0x66c];
    bool inCover;  // +0x71c
};

class OnFootControlHandler {
public:
    void onEvent(const IEvent* event, const EventManager* manager);
    void enter(float duration);
    void handleAcceleration(const EvAcceleration* event);
    void handleStickMove(const EvStickMove* event);
    void handleStickReleased();
    void handleVirtualButton(const EvVirtualButton* button);

    void* vtable;
    Character* m_character;  // +4
    unsigned char unobserved8[4];
    float m_lastZ;           // +12
};

class SniperControlHandler {
public:
    void onEvent(const IEvent* event, const EventManager* manager);
    void handleStickMove(const EvStickMove* event);
    void handleStickReleased();
    void handleVirtualButton(const EvVirtualButton* button);

    void* vtable;
    Character* m_character;  // +4
};

void OnFootControlHandler::onEvent(const IEvent* event, const EventManager*)
{
    if (!m_character)
        return;
    if (Application::GetInstance()->m_controlManager->isLocked())
        return;
    if (ScriptManager::getInstance()->isInCinematic())
        return;
    if (StateMachine::s_isInMainMenu)
        return;
    int type = event->getType();
    if (type == 8)
        handleStickReleased();
    else if (type == 13)
        handleVirtualButton(reinterpret_cast<const EvVirtualButton*>(event));
    else if (type == 7)
        handleStickMove(reinterpret_cast<const EvStickMove*>(event));
}

void SniperControlHandler::onEvent(const IEvent* event, const EventManager*)
{
    if (!m_character)
        return;
    if (Application::GetInstance()->m_controlManager->isLocked())
        return;
    if (ScriptManager::getInstance()->isInCinematic())
        return;
    if (StateMachine::s_isInMainMenu)
        return;
    int type = event->getType();
    if (type == 8)
        handleStickReleased();
    else if (type == 13)
        handleVirtualButton(reinterpret_cast<const EvVirtualButton*>(event));
    else if (type == 7)
        handleStickMove(reinterpret_cast<const EvStickMove*>(event));
}

void OnFootControlHandler::enter(float duration)
{
    if (Application::GetInstance()->m_controlManager->m_sniping) {
        CameraManager::getInstance()->enterMode(0, Player::s_player, duration, 0);
    } else {
        WeaponState* state = m_character->weaponState;
        if (!state || !(state->flags & 1))
            static_cast<Player*>(m_character)->resetControls(0);
    }
    CHudManager::s_hudManager->walking();
}

void OnFootControlHandler::handleAcceleration(const EvAcceleration* event)
{
    event->getType();
    float z = event->z;
    float delta = z - m_lastZ;
    m_lastZ = z;
    if ((delta < -0.3f && Player::s_player->inCover)
        || Player::s_player->isPlayingAnim(106)
        || Player::s_player->isPlayingAnim(112))
        m_character->shakeAction = true;
}
