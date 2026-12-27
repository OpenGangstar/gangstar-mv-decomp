// CControlManager.cpp: one source for the retail translation unit CControlManager.cpp
// (STT_FILE #3970), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the
// former per-function units (CControlManagerConstructor.cpp, CControlManagerDestructor.cpp,
// CControlManagerEnterSniping.cpp, CControlManagerIsLocked.cpp, CControlManagerLock.cpp,
// CControlManagerMode.cpp, CControlManagerState.cpp, ControlManagerEnterVehicle.cpp, and the
// CControlManager functions of OnFootSniperActivation.cpp and VehicleControlActivation.cpp).
// Functions appear in retail address order; CControlManager::update is folded in from the
// vehicles pool worker.
//
// Adapted in part from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/CControlManager.cpp:93,161. See src/game/world/WCH-LICENSE.txt.
// The rest is reconstructed from Miami retail assembly.
//
// Miami CControlManager differs from WCH: it holds the active handler at +0 and four
// handlers at +4..+16 (WCH has three; the role of the flying slot is inferred from
// enterVehicle), and defers mode switches through a pending flag (+25), state (+28) and
// requested mode (+36). The allocation file/line pairs are the retail CustomAlloc
// arguments. Partial ABI views; unnamed virtual slots are placeholders.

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

struct timeval {
    long tv_sec;
    long tv_usec;
};
struct timezone;
extern "C" int gettimeofday(struct timeval* tv, struct timezone* tz);

static inline timeval currentTime()
{
    timeval tv;
    gettimeofday(&tv, 0);
    return tv;
}

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

static const char kControlManagerFile[]
    __attribute__((section(".rodata._ZL19kControlManagerFile"))) =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\ControlHandlers\\CControlManager.cpp";

class LevelObject {
public:
    static unsigned char s_type[];
    virtual void unknownLevelObjectSlot0();
    unsigned char unobserved4[32];
    unsigned char typeId;  // +36
};

class Vehicle : public LevelObject {
public:
    static bool s_radioOn;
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

// Player has its LevelObject base at +4.
class Player : public PlayerPrimary, public LevelObject {
public:
    static Player* s_player;
};

class Character {
public:
    virtual void unknownCharacterSlot0();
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
    virtual Vehicle* getVehicle();          // slot 67 (+268)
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
    virtual void unknownCharacterSlot79();
    virtual void unknownCharacterSlot80();
    virtual void unknownCharacterSlot81();
    virtual void unknownCharacterSlot82();
    virtual void unknownCharacterSlot83();
    virtual void stopActions();             // slot 84 (+336)
};

class RadioToggle {
public:
    unsigned char unobserved0[96];
    bool toggled;  // +96
};

class RadioButton {
public:
    unsigned char unobserved0[116];
    unsigned int flags;  // +116; 1 = muted
};

class HudTargetElement {
public:
    unsigned char unobserved0[100];
    LevelObject* target;  // +100
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    unsigned char unobserved0[116];
    RadioToggle* radioToggle;       // +116
    RadioButton* radioButton;       // +120
    unsigned char unobserved124[32];
    HudTargetElement* miniMap;      // +156
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class IControlHandler {
public:
    virtual ~IControlHandler();                   // slots 0-1
    virtual void unknownHandlerSlot2();
    virtual void enter(float duration);           // slot 3 (+12)
    virtual void deactivate();                    // slot 4 (+16)
    virtual bool isReady();                       // slot 5 (+20)
    virtual bool hasLeft();                       // slot 6 (+24)
    virtual void activate();                      // slot 7 (+28)
    virtual void exit();                          // slot 8 (+32)
    virtual void setTarget(LevelObject* target);  // slot 9 (+36)

    LevelObject* target;  // +4
};

class OnFootControlHandler : public IControlHandler {
public:
    OnFootControlHandler();
    ~OnFootControlHandler();

    int throwTimer;  // +8
    int unknown12;
};

class DrivingControlHandler : public IControlHandler {
public:
    DrivingControlHandler();
    ~DrivingControlHandler();

    unsigned char storage8[28];
};

class FlyingControlHandler : public IControlHandler {
public:
    FlyingControlHandler();
    ~FlyingControlHandler();

    unsigned char storage8[32];
};

class SniperControlHandler : public IControlHandler {
public:
    SniperControlHandler();
    ~SniperControlHandler();
};

typedef char OnFootSize[sizeof(OnFootControlHandler) == 16 ? 1 : -1];
typedef char DrivingSize[sizeof(DrivingControlHandler) == 36 ? 1 : -1];
typedef char FlyingSize[sizeof(FlyingControlHandler) == 40 ? 1 : -1];
typedef char SniperSize[sizeof(SniperControlHandler) == 8 ? 1 : -1];

class CControlManager {
public:
    CControlManager();
    ~CControlManager();
    void init();
    void exit();
    bool isInTransition();
    void lock();
    void unlock();
    bool isLocked() const;
    void setTarget(LevelObject* target);
    LevelObject* getTarget() const;
    void resetToPlayer();
    int getThrowTimer();
    void enter(int mode);
    void exitSniping(bool enabled, bool immediate);
    void enterSniping(bool changeCamera);
    void exitVehicle(bool enabled);
    void enterVehicle(Character* character, Vehicle* vehicle, bool enabled);
    void update();

    static bool s_sniperTutorial;
    static bool s_cameraTutorial;

private:
    IControlHandler* m_activeHandler;   // +0
    OnFootControlHandler* m_onFoot;     // +4
    DrivingControlHandler* m_driving;   // +8
    FlyingControlHandler* m_flying;     // +12
    SniperControlHandler* m_sniper;     // +16
    unsigned char unknown20[4];
    bool m_locked;                      // +24
    bool m_pending;                     // +25
    bool m_enabled;                     // +26, the camera change flag of enterSniping
    bool m_entering;                    // +27, set by enterSniping and enterVehicle
    int m_state;                        // +28
    int m_value32;                      // +32, the current mode
    int m_requestedMode;                // +36
};

bool CControlManager::s_sniperTutorial = false;
bool CControlManager::s_cameraTutorial = false;
int bFreezeTime = 0;

CControlManager::~CControlManager()
{
    delete m_onFoot;
    m_onFoot = 0;
    delete m_driving;
    m_driving = 0;
    delete m_flying;
    m_flying = 0;
    delete m_sniper;
    m_sniper = 0;
}

void CControlManager::init()
{
    m_onFoot->setTarget(Player::s_player);
    m_sniper->setTarget(Player::s_player);
    m_activeHandler = m_onFoot;
}

void CControlManager::exit()
{
    if (m_activeHandler) {
        m_activeHandler->exit();
        m_activeHandler->deactivate();
    }
    m_state = 0;
    m_value32 = 0;
    m_enabled = true;
    m_entering = false;
}

bool CControlManager::isInTransition()
{
    return m_state != 3;
}

void CControlManager::lock()
{
    m_locked = true;
}

void CControlManager::unlock()
{
    m_locked = false;
}

bool CControlManager::isLocked() const
{
    return m_locked && !m_pending;
}

void CControlManager::setTarget(LevelObject* target)
{
    if (m_activeHandler)
        m_activeHandler->setTarget(target);
}

LevelObject* CControlManager::getTarget() const
{
    if (m_activeHandler
        && (m_activeHandler == m_onFoot || m_activeHandler == m_driving
            || m_activeHandler == m_flying || m_activeHandler == m_sniper))
        return m_activeHandler->target;
    return 0;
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

int CControlManager::getThrowTimer()
{
    return m_onFoot->throwTimer;
}

void CControlManager::enter(int mode)
{
    if (m_state == 3 || ScriptManager::getInstance()->isInCinematic()) {
        m_pending = true;
        m_requestedMode = mode;
        m_state = 4;
    }
}

void CControlManager::exitSniping(bool enabled, bool immediate)
{
    m_enabled = enabled;
    if (immediate) {
        m_activeHandler->exit();
        m_activeHandler->deactivate();
        m_activeHandler = m_onFoot;
        m_activeHandler->enter(0.3f);
        m_activeHandler->activate();
        m_value32 = 0;
        Player::s_player->resetControls(0);
    } else {
        enter(0);
    }
}

// Sniping is entered through the deferred enter path with mode 3.
void CControlManager::enterSniping(bool camera)
{
    m_enabled = camera;
    m_entering = true;
    enter(3);
}

void CControlManager::exitVehicle(bool enabled)
{
    m_enabled = enabled;
    CHudManager* hud = CHudManager::s_hudManager;
    LevelObject* player = Player::s_player;
    HudTargetElement* element = hud->miniMap;
    if (element)
        element->target = player;
    enter(0);
}

// Syncs the HUD radio toggle with Vehicle::s_radioOn, points the minimap at the vehicle
// and switches to the driving or flying handler depending on the vehicle's level-object
// type (6 = helicopter).
void CControlManager::enterVehicle(Character* character, Vehicle* vehicle, bool enabled)
{
    m_enabled = enabled;
    m_entering = true;
    character->stopActions();
    CHudManager* hud = CHudManager::s_hudManager;
    if (character->getVehicle()->s_radioOn) {
        hud->radioToggle->toggled = true;
        hud->radioButton->flags &= ~1;
    } else {
        hud->radioToggle->toggled = false;
        hud->radioButton->flags |= 1;
    }
    hud = CHudManager::s_hudManager;
    Vehicle* current = character->getVehicle();
    if (hud->miniMap)
        hud->miniMap->target = current;
    if (LevelObject::s_type[vehicle->typeId] == 6) {
        m_flying->setTarget(vehicle);
        enter(2);
    } else {
        m_driving->setTarget(vehicle);
        enter(1);
    }
}

// Runs the control-handler transition state machine (skipped during cinematics):
//   0 select the next handler and enter it (fade 0.3 or immediate -1)
//   1 wait until the handler is ready, or 8 s after the transition started
//   2 activate the handler
//   3 idle
//   4 leave the active handler
//   5 wait until the active handler has finished leaving
//   6 latch the requested mode and restart at 0
// The transition start time (ms) is the global retail exports as bFreezeTime.
void CControlManager::update()
{
    if (ScriptManager::getInstance()->isInCinematic())
        return;

    switch (m_state) {
    case 0:
        m_pending = true;
        switch (m_value32) {
        case 0:
            m_activeHandler = m_onFoot;
            break;
        case 1:
            m_activeHandler = m_driving;
            break;
        case 2:
            m_activeHandler = m_flying;
            break;
        case 3:
            m_activeHandler = m_sniper;
            break;
        }
        if (m_entering) {
            m_activeHandler->enter(0.3f);
        } else {
            m_enabled = true;
            m_activeHandler->enter(-1.0f);
        }
        m_state = 1;
        bFreezeTime = 0;
        break;
    case 1: {
        if (!bFreezeTime) {
            timeval start = currentTime();
            bFreezeTime = (start.tv_sec * 1000000 + start.tv_usec) / 1000;
        }
        const timeval now = currentTime();
        const long seconds = now.tv_sec;
        const long microseconds = now.tv_usec;
        if (m_activeHandler->isReady() || (seconds * 1000000 + microseconds) / 1000 > bFreezeTime + 8000)
            m_state = 2;
        break;
    }
    case 2:
        bFreezeTime = 0;
        m_activeHandler->activate();
        m_pending = false;
        m_state = 3;
        break;
    case 3:
        break;
    case 4:
        m_pending = true;
        if (m_activeHandler) {
            m_activeHandler->exit();
            m_activeHandler->deactivate();
        }
        m_state = 5;
        break;
    case 5:
        if (!m_activeHandler || m_activeHandler->hasLeft())
            m_state = 6;
        break;
    case 6:
        m_value32 = m_requestedMode;
        m_state = 0;
        break;
    }
}

CControlManager::CControlManager()
{
    m_activeHandler = 0;
    m_onFoot = 0;
    m_driving = 0;
    m_sniper = 0;
    m_locked = false;
    m_pending = false;
    m_enabled = true;
    m_entering = false;
    m_state = 0;
    m_value32 = -1;
    m_requestedMode = 0;
    m_onFoot = new (kControlManagerFile, 40) OnFootControlHandler();
    m_driving = new (kControlManagerFile, 41) DrivingControlHandler();
    m_flying = new (kControlManagerFile, 42) FlyingControlHandler();
    m_sniper = new (kControlManagerFile, 43) SniperControlHandler();
    init();
}
