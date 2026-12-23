// FlyingControlHandler.cpp: Miami translation unit (retail file symbol index 4083).
// Reconstructed from the Miami retail assembly. The constructors, destructor
// and IControlHandler/IEventReceiver interfaces are adapted from
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/IControlHandler.h and the C*ControlHandler files, and the
// radio button from src/game/input/CDrivingControlHandler.cpp:552
// (CHudManager follows WCH too). See src/game/world/WCH-LICENSE.txt.
// The class views are partial: only the fields and virtual slots that the
// matched functions use. onEvent is FlyingControlHandler's key function, so
// this file emits its vtable.

extern "C" float atan2f(float y, float x);
extern "C" float sqrtf(float value);

// Header statics. Retail builds this file with -fno-data-sections, so the transition tables share its
// .rodata with the jump tables. Their initialisers make up the static initializer.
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

namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

class EventManager;
class LevelObject;
class Character;

class IEvent {
public:
    virtual ~IEvent();
    virtual int getType() const; // slot 2 (+8)

    int eventID; // +4
};

struct EvVirtualButton {
    unsigned char unobserved0[8];
    int type; // +8; 1..3 are touch states, 2 = released
    int id;   // +12: which button
};

struct EvLeftRightStickMove {
    unsigned char unobserved0[8];
    bool released; // +8
    float value;   // +12
};

struct EvWheelTurn {
    unsigned char unobserved0[8];
    bool released; // +8
    float value;   // +12
};

struct EvUpDownStickMove {
    unsigned char unobserved0[8];
    bool down;   // +8
    float value; // +12
};

struct EvStickMove {
    unsigned char unobserved0[8];
    float angle;    // +8
    float strength; // +12
};

class EvAcceleration {
public:
    virtual void unknownEventSlot0();
    virtual void unknownEventSlot1();
    virtual int getType() const; // slot 2 (+8)

    int eventID; // +4
    float x;     // +8
    float y;     // +12
    float z;     // +16
};

class EventManager {
public:
    static EventManager* s_eventManager;
    bool detach(int type, class IEventReceiver* receiver);
    bool attach(int type, class IEventReceiver* receiver);
};

class DebugConsole {
public:
    static DebugConsole* getInstance();
    void activateProfile(int profile);
};

class GS3DStuff {
public:
    static int s_orientation;
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void updateUpVector(float angle);
    void enterMode(int mode, LevelObject* target, float blend, int flags);
};

class CControlManager {
public:
    bool isLocked() const;

    unsigned char unobserved0[26];
    bool changeCamera; // +26
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179e4];
    CControlManager* controlManager; // +0x179e4
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stopRadio();
    void playRadio(int station);
    void pauseAllSounds();
};

class GSInGameMenu {
public:
    static void switchFadein(bool fadein);
};

class StateMachine {
public:
    static StateMachine* getInstance();
    template <class T> T* pushState();

    static bool s_isInMainMenu;
};

struct ExitInfo;

class PhysicAttributes {
public:
    static unsigned short MATERIAL_TYPE_SIDEWALK;
};

class LevelObject {
public:
    // Level-object type per type id. handleStickMove reads it signed;
    // activate masks it, which keeps retail's unsigned load.
    static signed char s_type[];

    virtual void unknownLevelObjectSlot0();
    unsigned char unobserved4[32];
    unsigned char typeId; // +36
};

class Vehicle : public LevelObject {
public:
    virtual void unknownVehicleSlot1();
    virtual void unknownVehicleSlot2();
    virtual void unknownVehicleSlot3();
    virtual void unknownVehicleSlot4();
    virtual void unknownVehicleSlot5();
    virtual void unknownVehicleSlot6();
    virtual void unknownVehicleSlot7();
    virtual void unknownVehicleSlot8();
    virtual void unknownVehicleSlot9();
    virtual void unknownVehicleSlot10();
    virtual void unknownVehicleSlot11();
    virtual void unknownVehicleSlot12();
    virtual void unknownVehicleSlot13();
    virtual void unknownVehicleSlot14();
    virtual void unknownVehicleSlot15();
    virtual void unknownVehicleSlot16();
    virtual void unknownVehicleSlot17();
    virtual void unknownVehicleSlot18();
    virtual void unknownVehicleSlot19();
    virtual void unknownVehicleSlot20();
    virtual void unknownVehicleSlot21();
    virtual void unknownVehicleSlot22();
    virtual void unknownVehicleSlot23();
    virtual void unknownVehicleSlot24();
    virtual void unknownVehicleSlot25();
    virtual void unknownVehicleSlot26();
    virtual void unknownVehicleSlot27();
    virtual void unknownVehicleSlot28();
    virtual void unknownVehicleSlot29();
    virtual void unknownVehicleSlot30();
    virtual void unknownVehicleSlot31();
    virtual void unknownVehicleSlot32();
    virtual void unknownVehicleSlot33();
    virtual void unknownVehicleSlot34();
    virtual void unknownVehicleSlot35();
    virtual void unknownVehicleSlot36();
    virtual void unknownVehicleSlot37();
    virtual void unknownVehicleSlot38();
    virtual void unknownVehicleSlot39();
    virtual void unknownVehicleSlot40();
    virtual void unknownVehicleSlot41();
    virtual void unknownVehicleSlot42();
    virtual void unknownVehicleSlot43();
    virtual void unknownVehicleSlot44();
    virtual void unknownVehicleSlot45();
    virtual void unknownVehicleSlot46();
    virtual void unknownVehicleSlot47();
    virtual void unknownVehicleSlot48();
    virtual void unknownVehicleSlot49();
    virtual void unknownVehicleSlot50();
    virtual void unknownVehicleSlot51();
    virtual void unknownVehicleSlot52();
    virtual void unknownVehicleSlot53();
    virtual void unknownVehicleSlot54();
    virtual void unknownVehicleSlot55();
    virtual void unknownVehicleSlot56();
    virtual void unknownVehicleSlot57();
    virtual void unknownVehicleSlot58();
    virtual void unknownVehicleSlot59();
    virtual void unknownVehicleSlot60();
    virtual void unknownVehicleSlot61();
    virtual void unknownVehicleSlot62();
    virtual void unknownVehicleSlot63();
    virtual void unknownVehicleSlot64();
    virtual void unknownVehicleSlot65();
    virtual void unknownVehicleSlot66();
    virtual void unknownVehicleSlot67();
    virtual void unknownVehicleSlot68();
    virtual void unknownVehicleSlot69();
    virtual void unknownVehicleSlot70();
    virtual void unknownVehicleSlot71();
    virtual void unknownVehicleSlot72();
    virtual void unknownVehicleSlot73();
    virtual void unknownVehicleSlot74();
    virtual bool releaseOccupant(bool leftSide, const ExitInfo* info);  // slot 75 (+300)

    static bool s_radioOn;

    unsigned char unobserved37[603];
    Character* driver; // +640
    unsigned char unobserved644[352];
    float turn;  // +996, also the accelerometer tilt
    float pitch; // +1000
};

class Helicopter : public Vehicle {
public:
    void tipRotorBlades(float angle, float strength);
};

struct WeaponInfos;

class Weapon {
public:
    bool isMelee() const;
    int getClip() const;
    bool hasAmmo(WeaponInfos* infos) const;
    void playDrySound(class Character* owner);

    unsigned char unobserved0[163];
    bool triggerHeld; // +163
};

class Character : public LevelObject {
public:
    virtual void unknownCharacterSlot1();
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
    virtual const ExitInfo* getExitInfo();          // slot 31 (+124)
    virtual void unknownCharacterSlot32();
    virtual void unknownCharacterSlot33();
    virtual void unknownCharacterSlot34();
    virtual void unknownCharacterSlot35();
    virtual void unknownCharacterSlot36();
    virtual void unknownCharacterSlot37();
    virtual void unknownCharacterSlot38();
    virtual void unknownCharacterSlot39();
    virtual void unknownCharacterSlot40();
    virtual void unknownCharacterSlot41();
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
    virtual void accelerate(float value);           // slot 56 (+224)
    virtual void brake(float value);                // slot 57 (+228)
    virtual void steer(bool released, float value); // slot 58 (+232)

    void useWeapon(bool secondary);
    void teleportToNearestTriangle(unsigned short material);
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
    virtual void unknownPlayerSlot13();
    virtual void unknownPlayerSlot14();
    virtual void unknownPlayerSlot15();
    virtual void unknownPlayerSlot16();
    virtual Vehicle* getVehicle();         // slot 17 (+68)
    virtual Weapon* getCurrentWeapon();    // slot 18 (+72)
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
    virtual void unknownPlayerSlot31();
    virtual void unknownPlayerSlot32();
    virtual void unknownPlayerSlot33();
    virtual void unknownPlayerSlot34();
    virtual void unknownPlayerSlot35();
    virtual WeaponInfos* getWeaponInfos(); // slot 36 (+144)
};

// Player has a 4-byte primary base, so its Character subobject sits at +4.
class Player : public PlayerPrimary, public Character {
public:
    static Player* s_player;
    void switchWeapon(int direction, bool immediate);
    void stopDriving(bool leftSide);

    unsigned char unobserved44[0x588 - 44];
    unsigned int stateFlags; // +0x588; 0x1000 = driving controls
};

class IHud {
    friend class CHudManager;

public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;

protected:
    bool visible;
    unsigned long long visibilityBits; // +8
};

class RadioToggle {
public:
    unsigned char unobserved0[96];
    bool toggled; // +96
};

// The two mode setters are header bodies that retail keeps out of line as
// WEAK copies; noinline stands in for whatever kept GCC from inlining them.
class CHudManager {
public:
    enum ThrottleMode {
        Throttle70000 = 0x00070000,
        ThrottleC004 = 0x0000c004,
        Throttle300008 = 0x00300008
    };
    enum SteeringMode {
        Steering1 = 1,
        Steering2 = 2,
        Steering80000 = 0x00080000,
        SteeringFlying = 0x00800000
    };

    static CHudManager* s_hudManager;
    void driving();
    void flying();

    __attribute__((noinline)) void setThrottleMode(ThrottleMode mode)
    {
        switch (mode) {
        case Throttle70000:
            drivingHud->visibilityBits |= mode;
            drivingHud->visibilityBits &= ~0x0030c00cULL;
            throttleMode = mode;
            break;
        case Throttle300008:
        case ThrottleC004: {
            IHud* driver = drivingHud;
            const unsigned long long visibilityBits = driver->visibilityBits;
            if (visibilityBits & 0x00800000ULL) {
                driver->visibilityBits = visibilityBits | Throttle300008;
                drivingHud->visibilityBits &= ~0x0007c004ULL;
                throttleMode = Throttle300008;
            } else {
                driver->visibilityBits = visibilityBits | ThrottleC004;
                drivingHud->visibilityBits &= ~0x00370008ULL;
                throttleMode = ThrottleC004;
            }
            break;
        }
        }

        if (drivingHud->isVisible()) {
            drivingHud->hide();
            drivingHud->show();
        }
    }

    __attribute__((noinline)) void setSteeringMode(SteeringMode mode)
    {
        steeringMode = mode;
        switch (mode) {
        case Steering80000:
            drivingHud->visibilityBits |= mode;
            drivingHud->visibilityBits &= ~0x00800003ULL;
            break;
        case SteeringFlying:
            drivingHud->visibilityBits |= mode;
            drivingHud->visibilityBits &= ~0x00080003ULL;
            break;
        case Steering2:
            drivingHud->visibilityBits |= mode;
            drivingHud->visibilityBits &= ~0x00880001ULL;
            break;
        default:
            drivingHud->visibilityBits |= Steering1;
            drivingHud->visibilityBits &= ~0x00880002ULL;
            break;
        }

        // Flying steering takes the 300008 throttle; the others take C004.
        bool flyingSteering = mode == SteeringFlying;
        if (flyingSteering && ((drivingHud->visibilityBits & 0x0000c004ULL) == 0x0000c004ULL
                               || (drivingHud->visibilityBits & 0x00008004ULL) == 0x00008004ULL))
            setThrottleMode(Throttle300008);
        else if (!flyingSteering && ((drivingHud->visibilityBits & 0x00300008ULL) == 0x00300008ULL
                                     || (drivingHud->visibilityBits & 0x00200008ULL) == 0x00200008ULL))
            setThrottleMode(ThrottleC004);

        if (drivingHud->isVisible()) {
            drivingHud->hide();
            drivingHud->show();
        }
    }

    unsigned char unobserved0[12];
    IHud* drivingHud;          // +12
    unsigned char unobserved16[12];
    SteeringMode steeringMode; // +28
    ThrottleMode throttleMode; // +32
    unsigned char unobserved36[80];
    RadioToggle* radioToggle;  // +116
};

// onEvent and the IControlHandler hooks are declared out of line, so their
// key functions lie outside this file: GCC 4.4 would otherwise emit the
// unreferenced weak base vtables and destructors, whose retail copies are
// attributed to GS3DStuff.cpp and DrivingControlHandler.cpp.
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
};

class FlyingControlHandler : public IControlHandler {
public:
    FlyingControlHandler();
    virtual void onEvent(const IEvent* event, const EventManager* manager);
    virtual ~FlyingControlHandler();
    virtual void enter(float blend);
    virtual void exit();
    virtual void activate();
    virtual void deactivate();
    virtual void setTarget(LevelObject* target);

    void enableAccelerometer();
    void disableAccelerometer();
    void handleLeftRightStickMove(const EvLeftRightStickMove* event);
    void handleUpDownStickMove(const EvUpDownStickMove* event);
    void handleWheelTurn(const EvWheelTurn* event);
    void handleVirtualButton(const EvVirtualButton* button);
    void handleEnterCarButton(const EvVirtualButton* button);
    void handleRadioButton(const EvVirtualButton* button);
    void handleRadioToggleButton(const EvVirtualButton* button);
    void handleMiniMapButton(const EvVirtualButton* event);
    void handleSwitchWeaponButton(const EvVirtualButton* button, int direction);
    void handleAttackButton(const EvVirtualButton* button);
    void handleAcceleration(const EvAcceleration* event);
    void handleStickMove(const EvStickMove* event);

private:
    Vehicle* target;            // +4
    bool accelerometerEnabled;  // +8
    union {
        struct {
            float filteredY;    // +12
            float filteredX;    // +16
            float filteredZ;    // +20
            float deltaY;       // +24
            float deltaX;       // +28
            float deltaZ;       // +32
        };
        int input[6];           // +12, cleared on activation
    };
    CHudManager::SteeringMode savedSteeringMode; // +36
};

FlyingControlHandler::FlyingControlHandler()
{
    for (int i = 0; i < 6; i++)
        input[i] = 0;
}

void FlyingControlHandler::exit()
{
}

void FlyingControlHandler::setTarget(LevelObject* value)
{
    target = static_cast<Vehicle*>(value);
}

void FlyingControlHandler::enableAccelerometer()
{
    accelerometerEnabled = true;
}

void FlyingControlHandler::handleLeftRightStickMove(const EvLeftRightStickMove* event)
{
    Player::s_player->steer(event->released, event->value);
}

void FlyingControlHandler::handleUpDownStickMove(const EvUpDownStickMove* event)
{
    if (event->down)
        Player::s_player->accelerate(event->value);
    else
        Player::s_player->brake(event->value);
}

void FlyingControlHandler::handleWheelTurn(const EvWheelTurn* event)
{
    Player::s_player->steer(event->released, event->value);
}

void FlyingControlHandler::handleRadioButton(const EvVirtualButton*)
{
}

void FlyingControlHandler::handleRadioToggleButton(const EvVirtualButton* button)
{
    if (button->type == 2) {
        bool toggled = CHudManager::s_hudManager->radioToggle->toggled;
        if (toggled) {
            SoundManager::getInstance()->playRadio(-1);
            Player::s_player->getVehicle()->s_radioOn = true;
        } else {
            SoundManager::getInstance()->stopRadio();
            Player::s_player->getVehicle()->s_radioOn = toggled;
        }
    }
}

void FlyingControlHandler::handleMiniMapButton(const EvVirtualButton* event)
{
    switch (event->type) {
    case 2:
        SoundManager::getInstance()->pauseAllSounds();
        GSInGameMenu::switchFadein(false);
        StateMachine::getInstance()->pushState<GSInGameMenu>();
        break;
    }
}

void FlyingControlHandler::disableAccelerometer()
{
    accelerometerEnabled = false;
    if (target)
        target->turn = 0.0f;
    CameraManager::getInstance()->updateUpVector(0.0f);
}

void FlyingControlHandler::handleEnterCarButton(const EvVirtualButton* button)
{
    if (button->type != 2)
        return;
    if (__builtin_expect(target->releaseOccupant(true, Player::s_player->getExitInfo()), 0)) {
        CameraManager::getInstance()->updateUpVector(0.0f);
        Player::s_player->stopDriving(true);
    } else if (target->releaseOccupant(false, Player::s_player->getExitInfo())) {
        CameraManager::getInstance()->updateUpVector(0.0f);
        Player::s_player->stopDriving(false);
    } else {
        target->driver->teleportToNearestTriangle(PhysicAttributes::MATERIAL_TYPE_SIDEWALK);
    }
}

void FlyingControlHandler::handleSwitchWeaponButton(const EvVirtualButton* button, int direction)
{
    switch (button->type) {
    case 2:
        Player::s_player->switchWeapon(direction, true);
        break;
    }
}

void FlyingControlHandler::handleAttackButton(const EvVirtualButton* button)
{
    switch (button->type) {
    case 1:
        break;
    case 2:
    case 3:
        return;
    default:
        if (!Player::s_player->getCurrentWeapon()->isMelee()
            && Player::s_player->getCurrentWeapon()->getClip() <= 0
            && !Player::s_player->getCurrentWeapon()->hasAmmo(Player::s_player->getWeaponInfos()))
            Player::s_player->getCurrentWeapon()->playDrySound(Player::s_player);
        else
            Player::s_player->getCurrentWeapon()->triggerHeld = true;
        break;
    }
    Player::s_player->useWeapon(false);
}

// Buttons 4 and 5 are the throttle and the brake, at full strength.
void FlyingControlHandler::handleVirtualButton(const EvVirtualButton* button)
{
    switch (button->id) {
    case 11:
        handleRadioButton(button);
        break;
    case 0:
        handleAttackButton(button);
        break;
    case 2:
        handleEnterCarButton(button);
        break;
    case 4:
        Player::s_player->accelerate(1.0f);
        break;
    case 5:
        Player::s_player->brake(1.0f);
        break;
    case 7:
        handleSwitchWeaponButton(button, 1);
        break;
    case 8:
        handleSwitchWeaponButton(button, -1);
        break;
    case 10:
        handleRadioToggleButton(button);
        break;
    case 9:
        handleMiniMapButton(button);
        break;
    }
}

// Steers the helicopter from the accelerometer: doubled, clamped tilt on y
// gives the turn input, tilt on x around an orientation-dependent rest angle
// gives the pitch input. The low-pass filtered vector then drives the
// camera's up vector.
void FlyingControlHandler::handleAcceleration(const EvAcceleration* event)
{
    event->getType();
    float x = event->x;
    float y = event->y;
    float z = event->z;

    float turn = __builtin_fabsf(y);
    if (turn > 0.0f) {
        turn = turn * 2.0f;
        if (turn > 1.0f)
            turn = 1.0f;
    } else {
        turn = 0.0f;
    }
    if (GS3DStuff::s_orientation == 1)
        turn = -turn;
    if (y > 0.0f)
        target->turn = turn;
    else if (y < 0.0f)
        target->turn = -turn;
    else
        target->turn = 0.0f;

    int orientation = GS3DStuff::s_orientation;
    float rest;
    if (orientation == 3)
        rest = 0.6666667f;
    else if (orientation == 1)
        rest = -0.6666667f;
    else
        rest = 0.6666667f;

    float pitch = __builtin_fabsf(x - rest);
    if (pitch > 0.0f) {
        pitch = pitch * 2.0f;
        if (pitch > 1.0f)
            pitch = 1.0f;
    } else {
        pitch = 0.0f;
    }
    if (orientation == 1)
        pitch = -pitch;
    if (x > rest)
        target->pitch = -pitch;
    else if (x < rest)
        target->pitch = pitch;
    else
        target->pitch = 0.0f;

    float newY = y * 0.3f + filteredY * 0.7f;
    float newX = x * 0.3f + filteredX * 0.7f;
    float newZ = z * 0.3f + filteredZ * 0.7f;
    filteredY = newY;
    filteredZ = newZ;
    filteredX = newX;
    deltaY = y - newY;
    deltaX = x - newX;
    deltaZ = z - newZ;

    float angle = atan2f(newY, sqrtf(newX * newX + newZ * newZ));
    if (GS3DStuff::s_orientation == 1)
        angle = -angle;
    float upAngle = angle * 0.5f;
    CameraManager::getInstance()->updateUpVector(-upAngle);
}

void FlyingControlHandler::handleStickMove(const EvStickMove* event)
{
    Vehicle* vehicle = Player::s_player->getVehicle();
    if (LevelObject::s_type[vehicle->typeId] == 6)
        static_cast<Helicopter*>(vehicle)->tipRotorBlades(event->angle, event->strength);
}

// Events are ignored without a driver in the vehicle, while the control
// manager is locked, during cinematics or in the main menu.
void FlyingControlHandler::onEvent(const IEvent* event, const EventManager*)
{
    if (!target || !target->driver)
        return;
    if (Application::GetInstance()->controlManager->isLocked())
        return;
    if (ScriptManager::getInstance()->isInCinematic())
        return;
    if (StateMachine::s_isInMainMenu)
        return;
    switch (event->getType()) {
    case 14:
        handleWheelTurn(reinterpret_cast<const EvWheelTurn*>(event));
        break;
    case 13:
        handleVirtualButton(reinterpret_cast<const EvVirtualButton*>(event));
        break;
    case 11:
        handleUpDownStickMove(reinterpret_cast<const EvUpDownStickMove*>(event));
        break;
    case 9:
        handleLeftRightStickMove(reinterpret_cast<const EvLeftRightStickMove*>(event));
        break;
    case 7:
        handleStickMove(reinterpret_cast<const EvStickMove*>(event));
        break;
    case 6:
        handleAcceleration(reinterpret_cast<const EvAcceleration*>(event));
        break;
    }
}

// Driving and flying handlers attach events 9, 11, 14, 13 and 6 (flying also
// 7), select the HUD from the target's level-object type and set the player's
// driving flag; flying also saves and restores the HUD steering mode.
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
    if (savedSteeringMode != CHudManager::SteeringFlying)
        CHudManager::s_hudManager->setSteeringMode(savedSteeringMode);
}

FlyingControlHandler::~FlyingControlHandler()
{
    target = 0;
    FlyingControlHandler::deactivate();
}

void FlyingControlHandler::activate()
{
    for (int i = 0; i < 6; i++)
        input[i] = 0;
    CHudManager* hud;
    if ((LevelObject::s_type[target->typeId] & 0xff) == 6) {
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
    savedSteeringMode = hud->steeringMode;
    if (savedSteeringMode != CHudManager::SteeringFlying)
        CHudManager::s_hudManager->setSteeringMode(CHudManager::SteeringFlying);
    Player::s_player->stateFlags |= 0x1000;
}

void FlyingControlHandler::enter(float blend)
{
    if (Application::GetInstance()->controlManager->changeCamera)
        CameraManager::getInstance()->enterMode(2, target, blend, 0);
}
