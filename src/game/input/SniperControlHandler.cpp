// SniperControlHandler.cpp: one source for the retail translation unit SniperControlHandler.cpp
// (STT_FILE #4196, retail path Game/ControlHandlers/SniperControlHandler.cpp), verified in
// got-tools-v3.7 per-TU mode (miami_tu_v1). It merges SniperAttackButton.cpp and the
// SniperControlHandler parts of InputStructors.cpp, ControlHandlerHooks.cpp,
// ControlHandlerStickMove.cpp, ControlHandlerEnter.cpp, ControlHandlerButtons.cpp,
// OnFootSniperEvents.cpp, OnFootSniperActivation.cpp and ControlHandlerCamera.cpp. Functions
// appear in retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/IControlHandler.h and COnFootControlHandler.cpp (the WCH MIT notice is
// retained at src/game/world/WCH-LICENSE.txt), and reconstructed from Miami retail assembly.
//
// The destructor is SniperControlHandler's key function, so this file emits
// _ZTV20SniperControlHandler (D1, D0, onEvent, enter, exit, entering, exiting, activate,
// deactivate, setTarget). IControlHandler's inline hooks and the base vtables are weak in
// retail and attributed to other translation units; the hooks are only declared here, which
// keeps those copies out of this object (see also IEventReceiver below).

// Shared header static; its dynamic initialisation is the TU's static initializer.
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

class LevelObject;
class WeaponInfos;
class GSMinisave;

struct EvStickMove {
    unsigned char unobserved0[8];
    float angle;     // +8
    float strength;  // +12
};

// EvVirtualButton type: 1..3 are touch states (2 = released).
struct EvVirtualButton {
    unsigned char unobserved0[8];
    int type;  // +8
    int id;    // +12: which button
};

class IEvent {
public:
    virtual ~IEvent();
    virtual int getEventID() const;  // +8

    int eventID;  // +4
};

class EventManager {
public:
    static EventManager* s_eventManager;
    bool detach(int type, class IEventReceiver* receiver);
    bool attach(int type, class IEventReceiver* receiver);
};

class Weapon {
public:
    bool isMelee() const;
    int getWeaponType() const;
    int getClip() const;
    bool hasAmmo(WeaponInfos* infos) const;
    void playDrySound(class Character* owner);

    unsigned char unobserved0[163];
    bool fireRequested;  // +163
};

class Character {
public:
    virtual ~Character();
    virtual void unknownCharacterSlot2(); virtual void unknownCharacterSlot3();
    virtual void unknownCharacterSlot4(); virtual void unknownCharacterSlot5();
    virtual void unknownCharacterSlot6(); virtual void unknownCharacterSlot7();
    virtual void unknownCharacterSlot8(); virtual void unknownCharacterSlot9();
    virtual void unknownCharacterSlot10(); virtual void unknownCharacterSlot11();
    virtual void unknownCharacterSlot12(); virtual void unknownCharacterSlot13();
    virtual void unknownCharacterSlot14(); virtual void unknownCharacterSlot15();
    virtual void unknownCharacterSlot16(); virtual void unknownCharacterSlot17();
    virtual void unknownCharacterSlot18(); virtual void unknownCharacterSlot19();
    virtual void unknownCharacterSlot20(); virtual void unknownCharacterSlot21();
    virtual void unknownCharacterSlot22(); virtual void unknownCharacterSlot23();
    virtual void unknownCharacterSlot24(); virtual void unknownCharacterSlot25();
    virtual void unknownCharacterSlot26(); virtual void unknownCharacterSlot27();
    virtual void unknownCharacterSlot28(); virtual void unknownCharacterSlot29();
    virtual void unknownCharacterSlot30(); virtual void unknownCharacterSlot31();
    virtual void unknownCharacterSlot32(); virtual void unknownCharacterSlot33();
    virtual void unknownCharacterSlot34(); virtual void unknownCharacterSlot35();
    virtual void unknownCharacterSlot36(); virtual void unknownCharacterSlot37();
    virtual void unknownCharacterSlot38(); virtual void unknownCharacterSlot39();
    virtual void unknownCharacterSlot40(); virtual void unknownCharacterSlot41();
    virtual void unknownCharacterSlot42(); virtual void unknownCharacterSlot43();
    virtual void unknownCharacterSlot44(); virtual void unknownCharacterSlot45();
    virtual void unknownCharacterSlot46(); virtual void unknownCharacterSlot47();
    virtual void unknownCharacterSlot48(); virtual void unknownCharacterSlot49();
    virtual void unknownCharacterSlot50(); virtual void unknownCharacterSlot51();
    virtual void unknownCharacterSlot52(); virtual void unknownCharacterSlot53();
    virtual void unknownCharacterSlot54(); virtual void unknownCharacterSlot55();
    virtual void unknownCharacterSlot56(); virtual void unknownCharacterSlot57();
    virtual void unknownCharacterSlot58(); virtual void unknownCharacterSlot59();
    virtual void unknownCharacterSlot60(); virtual void unknownCharacterSlot61();
    virtual void unknownCharacterSlot62(); virtual void unknownCharacterSlot63();
    virtual void unknownCharacterSlot64(); virtual void unknownCharacterSlot65();
    virtual void unknownCharacterSlot66(); virtual void unknownCharacterSlot67();
    virtual void unknownCharacterSlot68(); virtual void unknownCharacterSlot69();
    virtual void unknownCharacterSlot70(); virtual void unknownCharacterSlot71();
    virtual void unknownCharacterSlot72(); virtual void unknownCharacterSlot73();
    virtual void unknownCharacterSlot74(); virtual void unknownCharacterSlot75();
    virtual void unknownCharacterSlot76(); virtual void unknownCharacterSlot77();
    virtual void unknownCharacterSlot78();
    virtual Weapon* getWeapon();                // slot 79 (+316)
    virtual WeaponInfos* getWeaponInfos();      // slot 80 (+320)
    virtual void unknownCharacterSlot81(); virtual void unknownCharacterSlot82();
    virtual void unknownCharacterSlot83(); virtual void unknownCharacterSlot84();
    virtual void unknownCharacterSlot85(); virtual void unknownCharacterSlot86();
    virtual void unknownCharacterSlot87(); virtual void unknownCharacterSlot88();
    virtual void unknownCharacterSlot89(); virtual void unknownCharacterSlot90();
    virtual void unknownCharacterSlot91(); virtual void unknownCharacterSlot92();
    virtual void unknownCharacterSlot93(); virtual void unknownCharacterSlot94();
    virtual void setStick(float x, float y);    // slot 95 (+380)

    bool isLocked() const;
    void aim(float x, float y);
    void useWeapon(bool secondary);
};

// Player has a 4-byte primary base, so its Character subobject sits at +4.
class PlayerPrimaryBase {
public:
    virtual ~PlayerPrimaryBase();
    virtual void unknownPlayerSlot2(); virtual void unknownPlayerSlot3();
    virtual void unknownPlayerSlot4(); virtual void unknownPlayerSlot5();
    virtual void unknownPlayerSlot6(); virtual void unknownPlayerSlot7();
    virtual void unknownPlayerSlot8(); virtual void unknownPlayerSlot9();
    virtual void unknownPlayerSlot10(); virtual void unknownPlayerSlot11();
    virtual void unknownPlayerSlot12(); virtual void unknownPlayerSlot13();
    virtual void unknownPlayerSlot14(); virtual void unknownPlayerSlot15();
    virtual void unknownPlayerSlot16(); virtual void unknownPlayerSlot17();
    virtual void unknownPlayerSlot18(); virtual void unknownPlayerSlot19();
    virtual void unknownPlayerSlot20(); virtual void unknownPlayerSlot21();
    virtual void unknownPlayerSlot22(); virtual void unknownPlayerSlot23();
    virtual void unknownPlayerSlot24(); virtual void unknownPlayerSlot25();
    virtual void unknownPlayerSlot26(); virtual void unknownPlayerSlot27();
    virtual void unknownPlayerSlot28(); virtual void unknownPlayerSlot29();
    virtual void unknownPlayerSlot30();
    virtual void takeCover();  // slot 31 (+124)
};

class Player : public PlayerPrimaryBase, public Character {
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void enterMode(int mode, LevelObject* target, float blend, int flags);
    bool hasEntered() const;
};

class CControlManager {
public:
    bool isLocked() const;
    void exitSniping(bool restoreCamera, bool force);

    unsigned char unobserved0[26];
    bool changeCamera;  // +26
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179e4];
    CControlManager* controlManager;  // +0x179e4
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

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void sniping();
};

// onEvent is pure in the WCH header. It is declared non-pure here so that IEventReceiver has a
// key function outside this file: GCC 4.4 would otherwise emit IEventReceiver's unreferenced
// weak vtable and destructors, whose retail copies are attributed to GS3DStuff.cpp.
class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent* event, const EventManager* manager);
};

class IControlHandler : public IEventReceiver {
public:
    virtual ~IControlHandler() {}
    virtual void enter(float blend);
    virtual void exit();
    virtual bool entering();
    virtual bool exiting();
    virtual void activate() = 0;
    virtual void deactivate() = 0;
    virtual void setTarget(LevelObject* target);

protected:
    // Miami attaches only events 7, 8 and 13 and passes the event manager singleton directly.
    template <bool (EventManager::*operation)(int, IEventReceiver*)>
    inline __attribute__((always_inline)) void updateOnFootEvents()
    {
        EventManager* events = EventManager::s_eventManager;
        (events->*operation)(7, this);
        (events->*operation)(8, this);
        (events->*operation)(13, this);
    }
};

class SniperControlHandler : public IControlHandler {
public:
    SniperControlHandler();
    virtual ~SniperControlHandler();
    virtual void onEvent(const IEvent* event, const EventManager* manager);
    virtual void enter(float blend);
    virtual void exit();
    virtual bool entering();
    virtual bool exiting();
    virtual void activate();
    virtual void deactivate();
    virtual void setTarget(LevelObject* target);

    void handleStickMove(const EvStickMove* event);
    void handleStickReleased();
    void handleSwitchWeaponButton(const EvVirtualButton* button, int direction);
    void handleTakeCoverButton(const EvVirtualButton* event);
    void handleExitSight(const EvVirtualButton* event);
    void handleAttackButton(const EvVirtualButton* event);
    void handleVirtualButton(const EvVirtualButton* button);

private:
    Character* character;  // +4: the controlled character (the player)
};

SniperControlHandler::SniperControlHandler()
{
}

bool SniperControlHandler::exiting()
{
    return true;
}

void SniperControlHandler::setTarget(LevelObject* value)
{
    character = reinterpret_cast<Character*>(value);
}

// A stick with no deflection is ignored (handleStickReleased resets it).
void SniperControlHandler::handleStickMove(const EvStickMove* event)
{
    float strength = event->strength;
    if (strength > 0.0f)
        character->setStick(event->angle, strength);
}

void SniperControlHandler::handleStickReleased()
{
    character->setStick(0.0f, 0.0f);
}

void SniperControlHandler::handleSwitchWeaponButton(const EvVirtualButton*, int)
{
}

void SniperControlHandler::handleTakeCoverButton(const EvVirtualButton* event)
{
    if (event->type == 2)
        static_cast<Player*>(character)->takeCover();
}

void SniperControlHandler::handleExitSight(const EvVirtualButton* event)
{
    switch (event->type) {
    case 2:
        Application::GetInstance()->controlManager->exitSniping(true, false);
        break;
    }
}

// Sniper fire: a held trigger (type 0) arms the weapon when it can fire (melee, loaded clip or
// spare ammo) or plays the dry-fire sound, then behaves like a press. A press fires any weapon
// except type 15, which instead fires on release.
void SniperControlHandler::handleAttackButton(const EvVirtualButton* event)
{
    switch (event->type) {
    default:
        if (character->getWeapon()->isMelee() || character->getWeapon()->getClip() > 0
            || character->getWeapon()->hasAmmo(character->getWeaponInfos()))
            character->getWeapon()->fireRequested = true;
        else
            character->getWeapon()->playDrySound(character);
        // fall through
    case 1:
        if (character->getWeapon()->getWeaponType() != 15)
            character->useWeapon(false);
        break;
    case 2:
        if (character->getWeapon()->getWeaponType() == 15)
            character->useWeapon(false);
        break;
    case 3:
        break;
    }
}

// Buttons 1..6, 9..11 and 13 do nothing while sniping.
void SniperControlHandler::handleVirtualButton(const EvVirtualButton* button)
{
    switch (button->id) {
    case 14:
        handleTakeCoverButton(button);
        break;
    case 0:
        handleAttackButton(button);
        break;
    case 7:
        handleSwitchWeaponButton(button, 1);
        break;
    case 12:
        handleExitSight(button);
        break;
    case 8:
        handleSwitchWeaponButton(button, -1);
        break;
    }
}

// Events are ignored while the control manager is locked, during cinematics or in the main
// menu.
void SniperControlHandler::onEvent(const IEvent* event, const EventManager*)
{
    if (!character)
        return;
    if (Application::GetInstance()->controlManager->isLocked())
        return;
    if (ScriptManager::getInstance()->isInCinematic())
        return;
    if (StateMachine::s_isInMainMenu)
        return;
    int type = event->getEventID();
    if (type == 8)
        handleStickReleased();
    else if (type == 13)
        handleVirtualButton(reinterpret_cast<const EvVirtualButton*>(event));
    else if (type == 7)
        handleStickMove(reinterpret_cast<const EvStickMove*>(event));
}

void SniperControlHandler::deactivate()
{
    updateOnFootEvents<&EventManager::detach>();
}

SniperControlHandler::~SniperControlHandler()
{
    character = 0;
    SniperControlHandler::deactivate();
}

void SniperControlHandler::activate()
{
    CHudManager::s_hudManager->sniping();
    updateOnFootEvents<&EventManager::attach>();
}

bool SniperControlHandler::entering()
{
    return CameraManager::getInstance()->hasEntered();
}

void SniperControlHandler::exit()
{
    if (character->isLocked())
        character->aim(0.0f, 0.0f);
}

void SniperControlHandler::enter(float blend)
{
    character->setStick(0.0f, 0.0f);
    if (Application::GetInstance()->controlManager->changeCamera)
        CameraManager::getInstance()->enterMode(4, reinterpret_cast<LevelObject*>(character), blend, 0);
}
