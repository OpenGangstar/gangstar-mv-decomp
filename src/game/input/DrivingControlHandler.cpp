// DrivingControlHandler.cpp: one source for the retail translation unit
// DrivingControlHandler.cpp (STT_FILE #4013), verified in got-tools per-TU mode
// (miami_tu_v1). It merges the DrivingControlHandler and IControlHandler bodies of the former
// per-function units (DrivingAcceleration.cpp and the DrivingControlHandler members of
// ControlHandlerButtons.cpp, ControlHandlerCamera.cpp, ControlHandlerEnter.cpp,
// ControlHandlerHooks.cpp, ControlHandlerMiniMap.cpp, InputStructors.cpp,
// VehicleControlActivation.cpp, VehicleControlEvents.cpp and VehicleRadioAttackButtons.cpp)
// on one class view.
//
// Reconstructed from Miami retail assembly. gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984 (src/game/input/IControlHandler.h,
// CDrivingControlHandler.cpp; see ../world/WCH-LICENSE.txt) was used as the naming reference.
// IControlHandler is header-only: its inline virtuals are WEAK in retail and are emitted
// here through _ZTV15IControlHandler. DrivingControlHandler declares onEvent first; it is not
// defined here, so this file does not emit _ZTV21DrivingControlHandler (the constructor and
// destructors reach it through the GOT). Offsets are those of the retail loads and stores;
// gaps are unobserved padding. No complete object size is claimed.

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

class IEvent {
public:
    virtual ~IEvent();
    virtual int getEventID() const;     // slot 2 (+8)

protected:
    int id;                             // +4
};

class EvAcceleration : public IEvent {
public:
    float x;                            // +8
    float y;                            // +12
    float z;                            // +16
};

struct EvVirtualButton {
    unsigned char unobserved0[8];
    int state;                          // +8; 1..3 are touch states, 2 = released
    int button;                         // +12
};

struct EvLeftRightStickMove {
    unsigned char unobserved0[8];
    bool released;                      // +8
    float value;                        // +12
};

struct EvWheelTurn {
    unsigned char unobserved0[8];
    bool released;                      // +8
    float value;                        // +12
};

struct EvUpDownStickMove {
    unsigned char unobserved0[8];
    bool down;                          // +8
    float value;                        // +12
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
    void enterMode(int mode, class LevelObject* target, float blend, int flags);
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stopRadio();
    void playRadio(int station);
    void pauseAllSounds();
};

class RadioToggle {
public:
    unsigned char unobserved0[96];
    bool toggled;                       // +96
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void driving();
    void flying();

    unsigned char unobserved0[28];
    unsigned int m_steeringMode;        // +28; 0x800000 = accelerometer steering
    unsigned char unobserved32[116 - 32];
    RadioToggle* radioToggle;           // +116
};

class CControlManager {
public:
    bool isLocked() const;

    unsigned char unobserved0[26];
    bool changeCamera;                  // +26
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unobserved0[0x179e4];
    CControlManager* controlManager;    // +0x179e4
};

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

#define STATE_MACHINE_HEADER "..\\..\\..\\project_vs2008/..\\sources/StateMachine/StateMachine.h"

class StateBase {
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class SideMissionManager {
public:
    static void start();
    static void stop(bool cancel);
};

class GSMinisave : public StateBase {
public:
    GSMinisave();
private:
    unsigned char storage[20];
};

class GSInGameMenu : public StateBase {
public:
    GSInGameMenu();
    static void switchFadein(bool fadein);
};

class StateMachine {
public:
    static bool s_isInMainMenu;
    static StateMachine* getInstance();
    template <class T>
    T* pushState();
    void _pushState(StateBase* state);
};

// Header template: tagged allocation, constructor, hand-over.
template <class T> __attribute__((noinline)) T* StateMachine::pushState()
{
    T* state = new (STATE_MACHINE_HEADER, 93, 1) T();
    _pushState(state);
    return state;
}

// Retail keeps the copy emitted by Application.cpp.
extern template GSInGameMenu* StateMachine::pushState<GSInGameMenu>();

class LevelObject {
public:
    static unsigned char s_type[];
    virtual void unknownLevelObjectSlot0();

    unsigned short flags;               // +4; bit 0 is tested before events are handled
    unsigned char unobserved6[36 - 6];
    unsigned char typeId;               // +36
};

struct ExitInfo;

class PhysicAttributes {
public:
    static unsigned short MATERIAL_TYPE_SIDEWALK;
};

// The occupant; its Character view takes teleportToNearestTriangle.
struct VehiclePedals {
    unsigned char unobserved0[1096];
    float throttle;                     // +1096
};

class Vehicle : public LevelObject {
public:
    static bool s_radioOn;

    virtual void unknownVehicleSlot1(); virtual void unknownVehicleSlot2();
    virtual void unknownVehicleSlot3(); virtual void unknownVehicleSlot4();
    virtual void unknownVehicleSlot5(); virtual void unknownVehicleSlot6();
    virtual void unknownVehicleSlot7(); virtual void unknownVehicleSlot8();
    virtual void unknownVehicleSlot9(); virtual void unknownVehicleSlot10();
    virtual void unknownVehicleSlot11(); virtual void unknownVehicleSlot12();
    virtual void unknownVehicleSlot13(); virtual void unknownVehicleSlot14();
    virtual void unknownVehicleSlot15(); virtual void unknownVehicleSlot16();
    virtual void unknownVehicleSlot17(); virtual void unknownVehicleSlot18();
    virtual void unknownVehicleSlot19(); virtual void unknownVehicleSlot20();
    virtual void unknownVehicleSlot21(); virtual void unknownVehicleSlot22();
    virtual void unknownVehicleSlot23(); virtual void unknownVehicleSlot24();
    virtual void unknownVehicleSlot25(); virtual void unknownVehicleSlot26();
    virtual void unknownVehicleSlot27(); virtual void unknownVehicleSlot28();
    virtual void unknownVehicleSlot29(); virtual void unknownVehicleSlot30();
    virtual void unknownVehicleSlot31(); virtual void unknownVehicleSlot32();
    virtual void unknownVehicleSlot33(); virtual void unknownVehicleSlot34();
    virtual void unknownVehicleSlot35(); virtual void unknownVehicleSlot36();
    virtual void unknownVehicleSlot37(); virtual void unknownVehicleSlot38();
    virtual void unknownVehicleSlot39(); virtual void unknownVehicleSlot40();
    virtual void unknownVehicleSlot41(); virtual void unknownVehicleSlot42();
    virtual void unknownVehicleSlot43(); virtual void unknownVehicleSlot44();
    virtual void unknownVehicleSlot45(); virtual void unknownVehicleSlot46();
    virtual void unknownVehicleSlot47(); virtual void unknownVehicleSlot48();
    virtual void unknownVehicleSlot49(); virtual void unknownVehicleSlot50();
    virtual void unknownVehicleSlot51(); virtual void unknownVehicleSlot52();
    virtual void unknownVehicleSlot53(); virtual void unknownVehicleSlot54();
    virtual void unknownVehicleSlot55(); virtual void unknownVehicleSlot56();
    virtual void unknownVehicleSlot57(); virtual void unknownVehicleSlot58();
    virtual void unknownVehicleSlot59(); virtual void unknownVehicleSlot60();
    virtual void unknownVehicleSlot61(); virtual void unknownVehicleSlot62();
    virtual void unknownVehicleSlot63(); virtual void unknownVehicleSlot64();
    virtual void unknownVehicleSlot65(); virtual void unknownVehicleSlot66();
    virtual void unknownVehicleSlot67(); virtual void unknownVehicleSlot68();
    virtual void unknownVehicleSlot69(); virtual void unknownVehicleSlot70();
    virtual void unknownVehicleSlot71(); virtual void unknownVehicleSlot72();
    virtual void unknownVehicleSlot73(); virtual void unknownVehicleSlot74();
    virtual bool releaseOccupant(bool leftSide, const ExitInfo* info);  // slot 75 (+300)
    bool isInWater() const;

    unsigned char unobserved37[548 - 37];
    bool isBoat;                        // +548
    unsigned char unobserved549[640 - 549];
    VehiclePedals* pedals;              // +640
    unsigned char unobserved644[996 - 644];
    float steer;                        // +996
    float throttle;                     // +1000
};

struct WeaponInfos;
class Character;

class Weapon {
public:
    bool isMelee() const;
    int getClip() const;
    bool hasAmmo(WeaponInfos* infos) const;
    void playDrySound(Character* owner);

    unsigned char unobserved0[163];
    bool triggerHeld;                   // +163
};

// Player's primary base; the Character subobject follows at +4.
class PlayerPrimary {
public:
    virtual void unknownPlayerSlot0(); virtual void unknownPlayerSlot1();
    virtual void unknownPlayerSlot2(); virtual void unknownPlayerSlot3();
    virtual void unknownPlayerSlot4(); virtual void unknownPlayerSlot5();
    virtual void unknownPlayerSlot6(); virtual void unknownPlayerSlot7();
    virtual void unknownPlayerSlot8(); virtual void unknownPlayerSlot9();
    virtual void unknownPlayerSlot10(); virtual void unknownPlayerSlot11();
    virtual void unknownPlayerSlot12(); virtual void unknownPlayerSlot13();
    virtual void unknownPlayerSlot14(); virtual void unknownPlayerSlot15();
    virtual void unknownPlayerSlot16();
    virtual Vehicle* getVehicle();          // slot 17 (+68)
    virtual Weapon* getCurrentWeapon();     // slot 18 (+72)
    virtual void unknownPlayerSlot19(); virtual void unknownPlayerSlot20();
    virtual void unknownPlayerSlot21(); virtual void unknownPlayerSlot22();
    virtual void unknownPlayerSlot23(); virtual void unknownPlayerSlot24();
    virtual void unknownPlayerSlot25(); virtual void unknownPlayerSlot26();
    virtual void unknownPlayerSlot27(); virtual void unknownPlayerSlot28();
    virtual void unknownPlayerSlot29(); virtual void unknownPlayerSlot30();
    virtual void unknownPlayerSlot31(); virtual void unknownPlayerSlot32();
    virtual void unknownPlayerSlot33(); virtual void unknownPlayerSlot34();
    virtual void unknownPlayerSlot35();
    virtual WeaponInfos* getWeaponInfos();  // slot 36 (+144)
};

class Character {
public:
    virtual void unknownCharacterSlot0(); virtual void unknownCharacterSlot1();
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
    virtual void unknownCharacterSlot30();
    virtual const ExitInfo* getExitInfo();          // slot 31 (+124)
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
    virtual void accelerate(float value);           // slot 56 (+224)
    virtual void brake(float value);                // slot 57 (+228)
    virtual void steer(bool released, float value); // slot 58 (+232)

    void useWeapon(bool secondary);
    void teleportToNearestTriangle(unsigned short material);
};

class Player : public PlayerPrimary, public Character {
public:
    static Player* s_player;
    void switchWeapon(int direction, bool immediate);
    void stopDriving(bool leftSide);

    unsigned char unobserved8[0x588 - 8];
    unsigned int stateFlags;                // +0x588; 0x1000 = driving controls
};

// onEvent is pure in the WCH header. It is declared non-pure here so that IEventReceiver has a
// key function outside this file: GCC 4.4 would otherwise emit IEventReceiver's weak vtable and
// destructors, whose retail copies are attributed to GS3DStuff.cpp.
class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent* event, const EventManager* manager);
};

// onEvent stays pure in IControlHandler, as in retail's vtable (__cxa_pure_virtual).
class IControlHandler : public IEventReceiver {
public:
    virtual ~IControlHandler() {}
    virtual void onEvent(const IEvent* event, const EventManager* manager) = 0;
    virtual void enter(float) {}
    virtual void exit() {}
    virtual bool entering() { return true; }
    virtual bool exiting() { return true; }
    virtual void activate() = 0;
    virtual void deactivate() = 0;
    virtual void setTarget(LevelObject*) {}

protected:
    Vehicle* target;                        // +4
};

class DrivingControlHandler : public IControlHandler {
public:
    // Declared first: the key function, so this file emits _ZTV21DrivingControlHandler.
    virtual void onEvent(const IEvent* event, const EventManager* manager);
    DrivingControlHandler();
    virtual ~DrivingControlHandler();
    virtual void enter(float blend);
    virtual void exit();
    virtual void activate();
    virtual void deactivate();
    virtual void setTarget(LevelObject* value);

    void enableAccelerometer();
    void disableAccelerometer();
    void handleLeftRightStickMove(const EvLeftRightStickMove* event);
    void handleUpDownStickMove(const EvUpDownStickMove* event);
    void handleWheelTurn(const EvWheelTurn* event);
    void handleRadioButton(const EvVirtualButton* button);
    void handleMiniSaveButton(const EvVirtualButton* event);
    void handleRadioToggleButton(const EvVirtualButton* button);
    void handleMiniMapButton(const EvVirtualButton* event);
    void handleEnterCarButton(const EvVirtualButton* button);
    void handleSwitchWeaponButton(const EvVirtualButton* button, int direction);
    void handleAttackButton(const EvVirtualButton* button);
    void handleAcceleration(const EvAcceleration* event);
    void handleVirtualButton(const EvVirtualButton* button);

private:
    bool accelerometerEnabled;              // +8
    int m_input[6];                         // +12; the accelerometer filter below aliases it
};

// The accelerometer filter state shares +12..+32 with m_input.
struct DrivingFilter {
    unsigned char unobserved0[12];
    float filteredY;                        // +12
    float filteredX;                        // +16
    float filteredZ;                        // +20
    float deltaY;                           // +24
    float deltaX;                           // +28
    float deltaZ;                           // +32
};

static const float kTiltLow = 0.22222224f;
static const float kTiltHigh = 0.7777778f;

// ---------------------------------------------------------------------------
// Definitions, in retail address order.

DrivingControlHandler::DrivingControlHandler()
{
    for (int i = 0; i < 6; i++)
        m_input[i] = 0;
}

void DrivingControlHandler::setTarget(LevelObject* value)
{
    target = static_cast<Vehicle*>(value);
}

void DrivingControlHandler::enableAccelerometer()
{
    accelerometerEnabled = true;
}

void DrivingControlHandler::handleLeftRightStickMove(const EvLeftRightStickMove* event)
{
    Player::s_player->steer(event->released, event->value);
}

void DrivingControlHandler::handleUpDownStickMove(const EvUpDownStickMove* event)
{
    if (event->down)
        Player::s_player->accelerate(event->value);
    else
        Player::s_player->brake(event->value);
}

void DrivingControlHandler::handleWheelTurn(const EvWheelTurn* event)
{
    Player::s_player->steer(event->released, event->value);
}

void DrivingControlHandler::handleRadioButton(const EvVirtualButton*)
{
}

void DrivingControlHandler::handleMiniSaveButton(const EvVirtualButton* event)
{
    if (event->state == 2)
        StateMachine::getInstance()->pushState<GSMinisave>();
}

void DrivingControlHandler::handleRadioToggleButton(const EvVirtualButton* button)
{
    switch (button->state) {
    case 1:
    case 2:
    case 3:
        break;
    default:
        if (CHudManager::s_hudManager->radioToggle->toggled) {
            SoundManager::getInstance()->stopRadio();
            Player::s_player->getVehicle()->s_radioOn = false;
        } else {
            SoundManager::getInstance()->playRadio(-1);
            Player::s_player->getVehicle()->s_radioOn = true;
        }
        break;
    }
}

void DrivingControlHandler::handleMiniMapButton(const EvVirtualButton* event)
{
    switch (event->state) {
    case 2:
        SoundManager::getInstance()->pauseAllSounds();
        GSInGameMenu::switchFadein(false);
        StateMachine::getInstance()->pushState<GSInGameMenu>();
        break;
    }
}

void DrivingControlHandler::disableAccelerometer()
{
    accelerometerEnabled = false;
    if (target)
        target->steer = 0.0f;
    CameraManager::getInstance()->updateUpVector(0.0f);
}

void DrivingControlHandler::exit()
{
    CameraManager::getInstance()->updateUpVector(0.0f);
}

// Leaves the vehicle on the left, else on the right; when neither exit is free the driver is
// moved to the nearest sidewalk triangle. A boat can only be left while it is in the water.
void DrivingControlHandler::handleEnterCarButton(const EvVirtualButton* button)
{
    if (button->state != 2)
        return;
    SideMissionManager::stop(true);
    if (__builtin_expect(target->isBoat, 0) && !target->isInWater())
        return;
    if (target->releaseOccupant(true, Player::s_player->getExitInfo())) {
        CameraManager::getInstance()->updateUpVector(0.0f);
        Player::s_player->stopDriving(true);
    } else if (__builtin_expect(target->releaseOccupant(false, Player::s_player->getExitInfo()), 0)) {
        CameraManager::getInstance()->updateUpVector(0.0f);
        Player::s_player->stopDriving(false);
    } else {
        reinterpret_cast<Character*>(target->pedals)->teleportToNearestTriangle(
            PhysicAttributes::MATERIAL_TYPE_SIDEWALK);
    }
}

void DrivingControlHandler::handleSwitchWeaponButton(const EvVirtualButton* button, int direction)
{
    switch (button->state) {
    case 2:
        Player::s_player->switchWeapon(direction, true);
        break;
    }
}

void DrivingControlHandler::handleAttackButton(const EvVirtualButton* button)
{
    switch (button->state) {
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

void DrivingControlHandler::handleVirtualButton(const EvVirtualButton* button)
{
    switch (button->button) {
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
    case 9:
        handleMiniMapButton(button);
        break;
    case 10:
        handleRadioToggleButton(button);
        break;
    case 11:
        handleRadioButton(button);
        break;
    case 16:
        handleMiniSaveButton(button);
        break;
    case 13:
        if (button->state == 2)
            SideMissionManager::start();
        break;
    }
}

// Steers the car from the accelerometer when accelerometer steering (0x800000) is
// selected: tilt on y gives the steering input, tilt on x outside a dead zone between
// kTiltLow and kTiltHigh gives the throttle input, mirrored into the vehicle's pedal
// object. A flat device resets throttle and camera. The low-pass filtered vector then
// drives the camera's up vector.
void DrivingControlHandler::handleAcceleration(const EvAcceleration* event)
{
    DrivingFilter* filter = reinterpret_cast<DrivingFilter*>(this);
    event->getEventID();
    float x = event->x;
    float y = event->y;
    float z = event->z;

    if (CHudManager::s_hudManager->m_steeringMode != 0x800000)
        y = 0.0f;
    if (y == 0.0f && x == 0.0f && z == 0.0f) {
        target->throttle = 0.0f;
        target->pedals->throttle = 0.0f;
        CameraManager::getInstance()->updateUpVector(0.0f);
        return;
    }

    float steer = __builtin_fabsf(y) * (1.0f / (kTiltHigh - kTiltLow));
    if (steer > 1.0f)
        steer = 1.0f;
    if (GS3DStuff::s_orientation == 1)
        steer = -steer;
    if (y > 0.0f)
        target->steer = steer;
    else if (y < 0.0f)
        target->steer = -steer;
    else
        target->steer = 0.0f;

    float tilt = GS3DStuff::s_orientation == 1 ? -x : x;
    float throttle;
    if (tilt < kTiltLow)
        throttle = __builtin_fabsf(tilt - kTiltLow) * (-1.0f / kTiltLow);
    else if (tilt > kTiltHigh)
        throttle = __builtin_fabsf(tilt - kTiltHigh) * (1.0f / (1.0f - kTiltHigh));
    else
        throttle = 0.0f;
    if (throttle > 1.0f)
        throttle = 1.0f;
    else if (throttle < -1.0f)
        throttle = -1.0f;
    target->throttle = throttle;
    if (target->pedals)
        target->pedals->throttle = throttle;

    float filteredY = y * 0.3f + filter->filteredY * 0.7f;
    float filteredX = x * 0.3f + filter->filteredX * 0.7f;
    float filteredZ = z * 0.3f + filter->filteredZ * 0.7f;
    filter->filteredY = filteredY;
    filter->filteredZ = filteredZ;
    filter->filteredX = filteredX;
    filter->deltaY = y - filteredY;
    filter->deltaX = x - filteredX;
    filter->deltaZ = z - filteredZ;

    float angle = atan2f(filteredY, sqrtf(filteredX * filteredX + filteredZ * filteredZ));
    if (GS3DStuff::s_orientation == 1)
        angle = -angle;
    float upAngle = angle * 0.5f;
    CameraManager::getInstance()->updateUpVector(-upAngle);
}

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

DrivingControlHandler::~DrivingControlHandler()
{
    target = 0;
    DrivingControlHandler::deactivate();
}

void DrivingControlHandler::activate()
{
    for (int i = 0; i < 6; i++)
        m_input[i] = 0;
    if (LevelObject::s_type[target->typeId] == 6)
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

void DrivingControlHandler::onEvent(const IEvent* event, const EventManager*)
{
    if (!target || !target->pedals || !(target->flags & 1))
        return;
    if (Application::GetInstance()->controlManager->isLocked())
        return;
    if (ScriptManager::getInstance()->isInCinematic())
        return;
    if (StateMachine::s_isInMainMenu)
        return;

    switch (event->getEventID()) {
    case 6:
        handleAcceleration(static_cast<const EvAcceleration*>(event));
        break;
    case 9:
        handleLeftRightStickMove(reinterpret_cast<const EvLeftRightStickMove*>(event));
        break;
    case 11:
        handleUpDownStickMove(reinterpret_cast<const EvUpDownStickMove*>(event));
        break;
    case 13:
        handleVirtualButton(reinterpret_cast<const EvVirtualButton*>(event));
        break;
    case 14:
        handleWheelTurn(reinterpret_cast<const EvWheelTurn*>(event));
        break;
    }
}

void DrivingControlHandler::enter(float blend)
{
    if (Application::GetInstance()->controlManager->changeCamera)
        CameraManager::getInstance()->enterMode(1, target, blend, 0);
}
