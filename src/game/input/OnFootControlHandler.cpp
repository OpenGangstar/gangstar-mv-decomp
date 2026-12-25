// Reconstructed from Miami retail assembly.
// OnFootControlHandler.cpp translation unit (retail file symbol index 4146).
// activate, deactivate and handleEnterShopButton are adapted from
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/COnFootControlHandler.cpp:93; the structors from its
// IControlHandler.h and COnFootControlHandler files. See
// src/game/world/WCH-LICENSE.txt.
// The handler keeps the controlled Character* at +4. Player has a 4-byte
// primary base, so its Character subobject sits at +4. EvVirtualButton
// state: 1..3 are touch states (2 = released). Miami attaches only events
// 7, 8 and 13 and passes the event manager singleton directly. The
// destructor clears the character before it deactivates the handler.
// handleAcceleration turns a shake (or a cover/roll animation) into the
// character's action request.
// IEventReceiver::onEvent and IControlHandler::setTarget are declared here
// without bodies so the base vtables stay external; retail's copies are weak
// and owned by GS3DStuff.cpp and DrivingControlHandler.cpp.
// Partial Miami ABI views; slot and field names are placeholders.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

extern "C" unsigned int sleep(unsigned int seconds);

class IEvent {
public:
    virtual ~IEvent();
    virtual int getType() const;  // slot 2 (+8)

    int eventID;  // +4
};

struct EvAcceleration : public IEvent {
    float z;  // +8
};

struct EvStickMove {
    unsigned char unobserved0[8];
    float angle;     // +8
    float strength;  // +12
};

struct EvVirtualButton {
    unsigned char unobserved0[8];
    int state;  // +8
    int id;     // +12: which button
};

class IEventReceiver;

class EventManager {
public:
    static EventManager* s_eventManager;
    bool detach(int type, IEventReceiver* receiver);
    bool attach(int type, IEventReceiver* receiver);
};

class LevelObject {
public:
    virtual ~LevelObject();
};

struct SceneNode {
    unsigned char unobserved0[284];
    unsigned int flags;  // +284, bit 0 = visible
};

struct WeaponInfos;

class Character;

class Weapon {
public:
    bool isGrenade() const;
    bool isMelee() const;
    int getWeaponType() const;
    int getClip() const;
    bool hasAmmo(WeaponInfos* infos) const;
    void playDrySound(Character* owner);
    void startGrenadeTimer();

    unsigned char unobserved0[112];
    unsigned int cookTime;     // +112
    unsigned char unobserved116[47];
    bool triggerPressed;       // +163
};

class Character : public LevelObject {
public:
    virtual void unknownCharacterSlot2();
    virtual void unknownCharacterSlot3();
    virtual void unknownCharacterSlot4();
    virtual void unknownCharacterSlot5();
    virtual void unknownCharacterSlot6();
    virtual void unknownCharacterSlot7();
    virtual void unknownCharacterSlot8();
    virtual void unknownCharacterSlot9();
    virtual void unknownCharacterSlot10();
    virtual void unknownCharacterSlot11();
    virtual void unknownCharacterSlot12();
    virtual void unknownCharacterSlot13();
    virtual void unknownCharacterSlot14();
    virtual void unknownCharacterSlot15();
    virtual void unknownCharacterSlot16();
    virtual void unknownCharacterSlot17();
    virtual void unknownCharacterSlot18();
    virtual void unknownCharacterSlot19();
    virtual void unknownCharacterSlot20();
    virtual void unknownCharacterSlot21();
    virtual void unknownCharacterSlot22();
    virtual void unknownCharacterSlot23();
    virtual void unknownCharacterSlot24();
    virtual void unknownCharacterSlot25();
    virtual void unknownCharacterSlot26();
    virtual void unknownCharacterSlot27();
    virtual void unknownCharacterSlot28();
    virtual void unknownCharacterSlot29();
    virtual void unknownCharacterSlot30();
    virtual void unknownCharacterSlot31();
    virtual void unknownCharacterSlot32();
    virtual void unknownCharacterSlot33();
    virtual void unknownCharacterSlot34();
    virtual void unknownCharacterSlot35();
    virtual void unknownCharacterSlot36();
    virtual void unknownCharacterSlot37();
    virtual void unknownCharacterSlot38();
    virtual void unknownCharacterSlot39();
    virtual void unknownCharacterSlot40();
    virtual void holsterWeapon();                        // slot 41 (+164)
    virtual void unknownCharacterSlot42();
    virtual void unknownCharacterSlot43();
    virtual void unknownCharacterSlot44();
    virtual void unknownCharacterSlot45();
    virtual void unknownCharacterSlot46();
    virtual void unknownCharacterSlot47();
    virtual void unknownCharacterSlot48();
    virtual void unknownCharacterSlot49();
    virtual void unknownCharacterSlot50();
    virtual void unknownCharacterSlot51();
    virtual void unknownCharacterSlot52();
    virtual void unknownCharacterSlot53();
    virtual void unknownCharacterSlot54();
    virtual void unknownCharacterSlot55();
    virtual void unknownCharacterSlot56();
    virtual void unknownCharacterSlot57();
    virtual void unknownCharacterSlot58();
    virtual void unknownCharacterSlot59();
    virtual void unknownCharacterSlot60();
    virtual void unknownCharacterSlot61();
    virtual void unknownCharacterSlot62();
    virtual void unknownCharacterSlot63();
    virtual void unknownCharacterSlot64();
    virtual void unknownCharacterSlot65();
    virtual void unknownCharacterSlot66();
    virtual void unknownCharacterSlot67();
    virtual void unknownCharacterSlot68();
    virtual void unknownCharacterSlot69();
    virtual void unknownCharacterSlot70();
    virtual void unknownCharacterSlot71();
    virtual void unknownCharacterSlot72();
    virtual void unknownCharacterSlot73();
    virtual void unknownCharacterSlot74();
    virtual void unknownCharacterSlot75();
    virtual void unknownCharacterSlot76();
    virtual void unknownCharacterSlot77();
    virtual void unknownCharacterSlot78();
    virtual Weapon* getCurrentWeapon();                  // slot 79 (+316)
    virtual WeaponInfos* getCurrentWeaponInfos();        // slot 80 (+320)
    virtual void unknownCharacterSlot81();
    virtual void unknownCharacterSlot82();
    virtual void unknownCharacterSlot83();
    virtual void unknownCharacterSlot84();
    virtual void unknownCharacterSlot85();
    virtual void unknownCharacterSlot86();
    virtual void unknownCharacterSlot87();
    virtual void unknownCharacterSlot88();
    virtual void unknownCharacterSlot89();
    virtual void unknownCharacterSlot90();
    virtual void unknownCharacterSlot91();
    virtual void unknownCharacterSlot92();
    virtual void unknownCharacterSlot93();
    virtual void unknownCharacterSlot94();
    virtual void setStick(float angle, float strength);  // slot 95 (+380)

    unsigned char unobserved4[12];
    SceneNode* sceneNode;                  // +16
    unsigned char unobserved20[0x445 - 20];
    bool continuousFire;                   // +0x445, set while weapon type 10 fires
    unsigned char unobserved446[0x455 - 0x446];
    bool weaponLowered;                    // +0x455
    bool weaponHolstered;                  // +0x456
    unsigned char unobserved457[0x5b4 - 0x457];
    unsigned int throwHoldTime;            // +0x5b4
    unsigned char unobserved5b8[0x666 - 0x5b8];
    bool actionRequest;                    // +0x666: sprint, shake and shop button state
    unsigned char unobserved667[0x6f0 - 0x667];
    bool attackHeld;                       // +0x6f0, set while the attack button is held

    void lowerWeapon(bool instant);
    void useWeapon(bool release);
    void shoot(bool force);
    void meleeAttack();
    void stopSprinting();
    void stopShooting();
    bool isVisible() const { return sceneNode && (sceneNode->flags & 1); }
};

class PlayerPrimary {
public:
    virtual ~PlayerPrimary();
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
    virtual void unknownPlayerSlot14();
    virtual void unknownPlayerSlot15();
    virtual void unknownPlayerSlot16();
    virtual void unknownPlayerSlot17();
    virtual void unknownPlayerSlot18();
    virtual void unknownPlayerSlot19();
    virtual void unknownPlayerSlot20();
    virtual void unknownPlayerSlot21();
    virtual void unknownPlayerSlot22();
    virtual void unknownPlayerSlot23();
    virtual void unknownPlayerSlot24();
    virtual void unknownPlayerSlot25();
    virtual void unknownPlayerSlot26();
    virtual void unknownPlayerSlot27();
    virtual void unknownPlayerSlot28();
    virtual void unknownPlayerSlot29();
    virtual void unknownPlayerSlot30();
    virtual void takeCover();               // slot 31 (+124)
};

class Shop {
public:
    void trigger(bool enter);
};

class Player : public PlayerPrimary, public Character {
public:
    static Player* s_player;
    void initDriving(bool changeCamera);
    void switchWeapon(int direction, bool immediate);

    unsigned char unobserved6f8[0x70c - 0x6f8];  // Character ends at +0x6f8
    Shop* closestShop;  // +0x70c
    unsigned char unobserved710[0x71c - 0x710];
    bool inCover;       // +0x71c
};

class GSMinisave;

class GSInGameMenu {
public:
    static void switchFadein(bool fadein);
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stopAllSounds(int fadeTime);
    void fireAndForget(int id, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

class StateMachine {
public:
    static StateMachine* getInstance();
    template <class T>
    T* pushState();

    static bool s_isInMainMenu;
};

class CameraManager {
public:
    static CameraManager* getInstance();
    bool hasEntered() const;
    void enterMode(int mode, LevelObject* target, float duration, int value);
};

class CControlManager {
public:
    bool isLocked() const;

    unsigned char unobserved0[26];
    bool sniping;  // +26
};

class Clock {
public:
    virtual void unknownClockSlot0();
    virtual void unknownClockSlot1();
    virtual void unknownClockSlot2();
    virtual void unknownClockSlot3();
    virtual unsigned int getTime();  // slot 4 (+16)
};

struct GameContext {
    unsigned char unobserved0[32];
    Clock* clock;  // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179bc];
    GameContext* context;             // +0x179bc
    unsigned char unobserved179c0[0x179e4 - 0x179c0];
    CControlManager* controlManager;  // +0x179e4
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void walking();
    void pokeThrowBar(bool full);
    void hideSprint(bool instant);
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent* event, const EventManager* manager);
};

class IControlHandler : public IEventReceiver {
public:
    virtual ~IControlHandler() {}
    virtual void enter(float) {}
    virtual void exit() {}
    virtual bool entering() { return true; }
    virtual bool exiting() { return true; }
    virtual void activate() = 0;
    virtual void deactivate() = 0;
    virtual void setTarget(LevelObject* target);

protected:
    template<bool (EventManager::*operation)(int, IEventReceiver*)>
    inline __attribute__((always_inline)) void updateOnFootEvents()
    {
        EventManager* events = EventManager::s_eventManager;
        (events->*operation)(7, this);
        (events->*operation)(8, this);
        (events->*operation)(13, this);
    }
};

class OnFootControlHandler : public IControlHandler {
public:
    OnFootControlHandler();
    virtual ~OnFootControlHandler();
    virtual void onEvent(const IEvent* event, const EventManager* manager);
    virtual void enter(float blend);
    virtual void exit();
    virtual bool entering();
    virtual bool exiting();
    virtual void activate();
    virtual void deactivate();
    virtual void setTarget(LevelObject* target);

    void handleAcceleration(const EvAcceleration* event);
    void handleStickMove(const EvStickMove* event);
    void handleStickReleased();
    void handleTakeCoverButton(const EvVirtualButton* event);
    void handleSprintButton(const EvVirtualButton* event);
    void handleMiniSaveButton(const EvVirtualButton* event);
    void handleEnterShopButton(const EvVirtualButton* event);
    void handleEnterCarButton(const EvVirtualButton* event);
    void handleMiniMapButton(const EvVirtualButton* event);
    void handleSwitchWeaponButton(const EvVirtualButton* event, int direction);
    void handleAttackButton(const EvVirtualButton* event);
    void handleVirtualButton(const EvVirtualButton* event);

private:
    Character* character;  // +4
    unsigned int pressTime;  // +8: time of the press, then the hold time
    float lastZ;           // +12
};

OnFootControlHandler::OnFootControlHandler() : pressTime(0), lastZ(0.0f)
{
}

void OnFootControlHandler::exit()
{
    character->attackHeld = false;
}

bool OnFootControlHandler::exiting()
{
    return true;
}

void OnFootControlHandler::setTarget(LevelObject* value)
{
    character = static_cast<Character*>(value);
}

void OnFootControlHandler::handleAcceleration(const EvAcceleration* event)
{
    event->getType();
    float z = event->z;
    float delta = z - lastZ;
    lastZ = z;
    if ((delta < -0.3f && Player::s_player->inCover)
        || Player::s_player->isPlayingAnim(106)
        || Player::s_player->isPlayingAnim(112))
        character->actionRequest = true;
}

void OnFootControlHandler::handleStickMove(const EvStickMove* event)
{
    float strength = event->strength;
    if (strength > 0.0f)
        character->setStick(event->angle, strength);
}

void OnFootControlHandler::handleStickReleased()
{
    character->setStick(0.0f, 0.0f);
}

void OnFootControlHandler::handleTakeCoverButton(const EvVirtualButton* event)
{
    if (event->state == 2)
        static_cast<Player*>(character)->takeCover();
}

void OnFootControlHandler::handleSprintButton(const EvVirtualButton* event)
{
    if (event->state != 2 && event->state != 3)
        character->actionRequest = true;
    else
        character->actionRequest = false;
}

void OnFootControlHandler::handleMiniSaveButton(const EvVirtualButton* event)
{
    if (event->state == 2)
        StateMachine::getInstance()->pushState<GSMinisave>();
}

void OnFootControlHandler::handleEnterShopButton(const EvVirtualButton* button)
{
    switch (button->state) {
    case 2: {
        Shop* shop = Player::s_player->closestShop;
        if (shop)
            shop->trigger(true);
        break;
    }
    case 1:
    case 3:
        break;
    default:
        character->actionRequest = false;
        break;
    }
}

void OnFootControlHandler::handleEnterCarButton(const EvVirtualButton* event)
{
    if (event->state == 1 || event->state == 2 || event->state == 3)
        return;
    static_cast<Player*>(character)->initDriving(true);
}

void OnFootControlHandler::handleMiniMapButton(const EvVirtualButton* event)
{
    if (event->state == 2) {
        if (!character->weaponLowered && __builtin_expect(!character->weaponHolstered, 0))
            character->holsterWeapon();
        character->lowerWeapon(true);
        SoundManager::getInstance()->stopAllSounds(0);
        sleep(2);
        GSInGameMenu::switchFadein(false);
        StateMachine::getInstance()->pushState<GSInGameMenu>();
    }
}

void OnFootControlHandler::handleSwitchWeaponButton(const EvVirtualButton* button, int direction)
{
    switch (button->state) {
    case 2:
        Player::s_player->switchWeapon(direction, true);
        break;
    }
}

// A press arms the weapon trigger (or plays the dry sound when out of ammo),
// stops sprinting, starts the grenade hold timer, and does a melee attack for
// melee weapons. Holding the button cooks a timed grenade (type 12) or fires
// the weapon. Releasing it throws a held grenade with the measured hold time.
// The two release states carry the same statements; the compiler merges them.
void OnFootControlHandler::handleAttackButton(const EvVirtualButton* event)
{
    if (character->getCurrentWeapon()->isGrenade() && character->getCurrentWeapon()->getClip() <= 0)
        return;

    switch (event->state) {
    default:
        if (!character->getCurrentWeapon()->isMelee()
            && character->getCurrentWeapon()->getClip() <= 0
            && !character->getCurrentWeapon()->hasAmmo(character->getCurrentWeaponInfos()))
            character->getCurrentWeapon()->playDrySound(character);
        else
            character->getCurrentWeapon()->triggerPressed = true;

        if (character->actionRequest) {
            character->stopSprinting();
            character->actionRequest = false;
            CHudManager::s_hudManager->hideSprint(true);
        }
        if (character->getCurrentWeapon()->isGrenade()) {
            pressTime = Application::GetInstance()->context->clock->getTime();
            if (character->getCurrentWeapon()->getWeaponType() == 12) {
                SoundManager::getInstance()->fireAndForget(230, 0, false, 0);
                character->getCurrentWeapon()->startGrenadeTimer();
            } else {
                SoundManager::getInstance()->fireAndForget(246, 0, false, 0);
            }
            CHudManager::s_hudManager->pokeThrowBar(false);
        }
        if (character->getCurrentWeapon()->isMelee()) {
            character->meleeAttack();
            return;
        }
        if (character->getCurrentWeapon()->getWeaponType() == 10)
            character->continuousFire = true;
        // fall through
    case 1:
        if (character->getCurrentWeapon()->isGrenade()) {
            if (character->getCurrentWeapon()->getWeaponType() == 12) {
                unsigned int elapsed = Application::GetInstance()->context->clock->getTime() - pressTime;
                if (elapsed > character->getCurrentWeapon()->cookTime) {
                    character->shoot(true);
                    pressTime = Application::GetInstance()->context->clock->getTime();
                } else if (elapsed > character->getCurrentWeapon()->cookTime >> 1) {
                    CHudManager::s_hudManager->pokeThrowBar(true);
                } else {
                    CHudManager::s_hudManager->pokeThrowBar(false);
                }
            } else {
                CHudManager::s_hudManager->pokeThrowBar(false);
            }
        }
        if (!character->getCurrentWeapon()->isMelee())
            character->useWeapon(false);
        character->attackHeld = true;
        break;
    case 2:
        if (character->getCurrentWeapon()->getWeaponType() == 10) {
            character->stopShooting();
            character->continuousFire = false;
        }
        if (character->getCurrentWeapon()->isGrenade()) {
            unsigned int held = Application::GetInstance()->context->clock->getTime() - pressTime;
            pressTime = held;
            character->throwHoldTime = held;
            character->useWeapon(true);
            CHudManager::s_hudManager->pokeThrowBar(false);
        }
        character->attackHeld = false;
        break;
    case 3:
        if (character->getCurrentWeapon()->getWeaponType() == 10) {
            character->stopShooting();
            character->continuousFire = false;
        }
        if (character->getCurrentWeapon()->isGrenade()) {
            unsigned int held = Application::GetInstance()->context->clock->getTime() - pressTime;
            pressTime = held;
            character->throwHoldTime = held;
            character->useWeapon(true);
            CHudManager::s_hudManager->pokeThrowBar(false);
        }
        character->attackHeld = false;
        break;
    }
}

void OnFootControlHandler::handleVirtualButton(const EvVirtualButton* event)
{
    switch (event->id) {
    case 0:
        handleAttackButton(event);
        break;
    case 2:
        handleEnterCarButton(event);
        break;
    case 3:
        handleEnterShopButton(event);
        break;
    case 7:
        handleSwitchWeaponButton(event, 1);
        break;
    case 8:
        handleSwitchWeaponButton(event, -1);
        break;
    case 9:
        handleMiniMapButton(event);
        break;
    case 14:
        handleTakeCoverButton(event);
        break;
    case 15:
        handleSprintButton(event);
        break;
    case 16:
        handleMiniSaveButton(event);
        break;
    }
}

void OnFootControlHandler::onEvent(const IEvent* event, const EventManager*)
{
    if (!character)
        return;
    if (Application::GetInstance()->controlManager->isLocked())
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

void OnFootControlHandler::deactivate()
{
    updateOnFootEvents<&EventManager::detach>();
}

OnFootControlHandler::~OnFootControlHandler()
{
    character = 0;
    OnFootControlHandler::deactivate();
}

void OnFootControlHandler::activate()
{
    updateOnFootEvents<&EventManager::attach>();
}

bool OnFootControlHandler::entering()
{
    return CameraManager::getInstance()->hasEntered();
}

void OnFootControlHandler::enter(float blend)
{
    if (Application::GetInstance()->controlManager->sniping)
        CameraManager::getInstance()->enterMode(0, Player::s_player, blend, 0);
    else if (!character->isVisible())
        static_cast<Player*>(character)->resetControls(0);
    CHudManager::s_hudManager->walking();
}
