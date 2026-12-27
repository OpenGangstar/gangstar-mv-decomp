// SideMissionManager.cpp: one source for the retail translation unit SideMissionManager.cpp
// (STT_FILE #6114), verified in got-tools per-TU mode (miami_tu_v1). It merges
// SideMissionManager::debug from mission-trivial with legacy-a's side-mission-manager-flow and
// side-mission-manager-state and char-mission's side-mission-manager-update.
// StateMachine::pushState<GSSideMissionMenu> is folded in from legacy-a.
// setNextMissionTimer is absorbed from the former bespoke unit side-mission-next-timer
// (adapted from gangstar-wch-decomp, SideMissionManager.cpp).
//
// Reconstructed from Miami retail assembly; adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984
// src/game/missions/SideMissionManager.cpp. The side-mission objects are
// opaque views sized as in retail; their constructors and non-virtual
// destructors are retail code. Allocation goes through the game's tagged
// operator new.

extern "C" long lrand48();
void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

#define SIDE_MISSION_MANAGER_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\SideMissions\\SideMissionManager.cpp"

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();

class LevelObject {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15)
    UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17) UNOBSERVED_SLOT(18) UNOBSERVED_SLOT(19)
    UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21) UNOBSERVED_SLOT(22) UNOBSERVED_SLOT(23)
    UNOBSERVED_SLOT(24) UNOBSERVED_SLOT(25) UNOBSERVED_SLOT(26) UNOBSERVED_SLOT(27)
    UNOBSERVED_SLOT(28) UNOBSERVED_SLOT(29) UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31)
    UNOBSERVED_SLOT(32) UNOBSERVED_SLOT(33) UNOBSERVED_SLOT(34) UNOBSERVED_SLOT(35)
    UNOBSERVED_SLOT(36) UNOBSERVED_SLOT(37) UNOBSERVED_SLOT(38) UNOBSERVED_SLOT(39)
    UNOBSERVED_SLOT(40) UNOBSERVED_SLOT(41) UNOBSERVED_SLOT(42) UNOBSERVED_SLOT(43)
    UNOBSERVED_SLOT(44) UNOBSERVED_SLOT(45) UNOBSERVED_SLOT(46) UNOBSERVED_SLOT(47)
    UNOBSERVED_SLOT(48) UNOBSERVED_SLOT(49) UNOBSERVED_SLOT(50) UNOBSERVED_SLOT(51)
    UNOBSERVED_SLOT(52) UNOBSERVED_SLOT(53) UNOBSERVED_SLOT(54) UNOBSERVED_SLOT(55)
    virtual void stopEngine(); // +224

    int GetMetatype();
};

class Player {
public:
    void addCash(int amount, int duration);

    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15)
    UNOBSERVED_SLOT(16)
    virtual LevelObject* getVehicle(); // +68

    static Player* s_player;
};

#undef UNOBSERVED_SLOT

class MenuManager {
public:
    enum eText {
        MissionTimerText = 16,
        TextForceWidth = 0x7fffffff
    };

    static MenuManager* getInstance();
    void setText(eText slot, const char* text, int* arguments);
    const char* getText(eText slot) const;
};

extern "C" int sprintf(char* buffer, const char* format, ...);

class ScriptManager {
public:
    static bool s_isInMenu;
};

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

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int id, const glitch::core::vector3d<float>* position, bool loop, int channel);
};

class AchievementManager {
public:
    void recordMissionCash(int amount);

    static AchievementManager* s_achievementManager;
};

class CHudManager {
public:
    void toggleRadioCB(bool enabled);

    static CHudManager* s_hudManager;
};

class Mission {
public:
    int getState() const;
};

class StoryManager {
public:
    static StoryManager* getInstance();

    int unknown00;
    Mission* mission; // +4
};

static const char stateMachineHeader[] __attribute__((section(".rodata._ZL18stateMachineHeader"))) =
    "..\\..\\..\\project_vs2008/..\\sources/StateMachine/StateMachine.h";

class StateBase {
public:
    virtual ~StateBase();
};

class StateMachine {
public:
    static StateMachine* getInstance();
    // Header template, kept out of line in retail (WEAK).
    template<class T> __attribute__((noinline)) T* pushState();
    void _pushState(StateBase* state);
};

template<class T> T* StateMachine::pushState()
{
    T* state = new (stateMachineHeader, 93, 1) T();
    _pushState(state);
    return state;
}

class GSSideMissionMenu : public StateBase {
public:
    GSSideMissionMenu();
    virtual ~GSSideMissionMenu();

private:
    unsigned char storage[20];
};

class SideMission {
public:
    void stop(bool success);
    bool inProgress();
    void init();
    void start();
    void update(int elapsed);
    int getReward();
    bool finished();
    int getTimer();
};

class AmbulanceSideMission : public SideMission {
public:
    AmbulanceSideMission();
    ~AmbulanceSideMission();

private:
    unsigned char storage[56];
};

class DeliverySideMission : public SideMission {
public:
    DeliverySideMission();
    ~DeliverySideMission();

private:
    unsigned char storage[48];
};

class TaxiSideMission : public SideMission {
public:
    TaxiSideMission();
    ~TaxiSideMission();

private:
    unsigned char storage[44];
};

class SideMissionManager {
public:
    static void init();
    static void clean();
    static void initMission();
    static bool isMissionAvailable();
    static void stop(bool success);
    static void start();
    static void confirm();
    static bool isInSideMission();
    static void debug();
    static void update(unsigned int elapsed);
    static void draw();
    static void setNextMissionTimer();

    static AmbulanceSideMission* s_ambulanceSideMission;
    static DeliverySideMission* s_deliverySideMission;
    static TaxiSideMission* s_taxiSideMission;
    static SideMission* s_currentMission;
    static int s_step;
    static int s_nextMissionTimer;
};

AmbulanceSideMission* SideMissionManager::s_ambulanceSideMission = 0;
DeliverySideMission* SideMissionManager::s_deliverySideMission = 0;
TaxiSideMission* SideMissionManager::s_taxiSideMission = 0;
SideMission* SideMissionManager::s_currentMission = 0;
int SideMissionManager::s_step = 0;
int SideMissionManager::s_nextMissionTimer = 0;

void SideMissionManager::confirm()
{
    s_step = 4;
}

void SideMissionManager::debug()
{
}

void SideMissionManager::setNextMissionTimer()
{
    s_nextMissionTimer = 2000 + lrand48() % 1000;
}

void SideMissionManager::init()
{
    s_ambulanceSideMission = new (SIDE_MISSION_MANAGER_FILE, 27, 1) AmbulanceSideMission();
    s_deliverySideMission = new (SIDE_MISSION_MANAGER_FILE, 28, 1) DeliverySideMission();
    s_taxiSideMission = new (SIDE_MISSION_MANAGER_FILE, 29, 1) TaxiSideMission();
    s_currentMission = 0;
    s_step = 0;
}

bool SideMissionManager::isInSideMission()
{
    return s_currentMission && s_currentMission->inProgress();
}

void SideMissionManager::draw()
{
    if (!s_currentMission)
        return;
    if (StoryManager::getInstance()->mission->getState() == 4)
        return;
    if (isInSideMission()) {
        const int timer = s_currentMission->getTimer();
        if (timer >= 0) {
            if (!ScriptManager::s_isInMenu) {
                char text[12];
                sprintf(text, "%02d:%02d.%02d", timer / 60000, (timer / 1000) % 60, (timer % 1000) / 10);
                MenuManager::getInstance()->setText(MenuManager::MissionTimerText, text, 0);
            } else if (MenuManager::getInstance()->getText(MenuManager::MissionTimerText)) {
                MenuManager::getInstance()->setText(MenuManager::MissionTimerText, 0, 0);
            }
        } else if (MenuManager::getInstance()->getText(MenuManager::MissionTimerText)) {
            MenuManager::getInstance()->setText(MenuManager::MissionTimerText, 0, 0);
        }
    } else if (MenuManager::getInstance()->getText(MenuManager::MissionTimerText)) {
        MenuManager::getInstance()->setText(MenuManager::MissionTimerText, 0, 0);
    }
}

bool SideMissionManager::isMissionAvailable()
{
    if (isInSideMission())
        return false;
    if (StoryManager::getInstance()->mission->getState() == 4)
        return false;
    return s_nextMissionTimer <= 0;
}

void SideMissionManager::initMission()
{
    LevelObject* vehicle = Player::s_player->getVehicle();
    if (vehicle) {
        switch (vehicle->GetMetatype()) {
        case 5:
            s_currentMission = s_ambulanceSideMission;
            break;
        case 74:
            s_currentMission = s_deliverySideMission;
            break;
        case 242:
            s_currentMission = s_taxiSideMission;
            break;
        }
    }
}

void SideMissionManager::update(unsigned int elapsed)
{
    switch (s_step) {
    case 0:
        initMission();
        if (s_currentMission) {
            setNextMissionTimer();
            s_step = 1;
        }
        break;
    case 1:
        s_nextMissionTimer -= elapsed;
        if (isMissionAvailable()) {
            SoundManager::getInstance()->fireAndForget(283, 0, false, 0);
            CHudManager::s_hudManager->toggleRadioCB(true);
            s_currentMission->init();
            s_step = 2;
        }
        // fall through
    case 2:
        initMission();
        if (s_currentMission)
            s_currentMission->init();
        break;
    case 3:
        s_step = 4;
        break;
    case 4:
        s_currentMission->start();
        s_step = 5;
        break;
    case 5:
        s_currentMission->update(elapsed);
        if (!isInSideMission())
            s_step = 6;
        break;
    case 6: {
        int reward = s_currentMission->getReward();
        Player::s_player->addCash(reward, 3000);
        AchievementManager::s_achievementManager->recordMissionCash(reward);
        if (s_currentMission->finished()) {
            s_step = 0;
        } else {
            setNextMissionTimer();
            s_step = 3;
        }
        break;
    }
    }
    draw();
}

void SideMissionManager::stop(bool success)
{
    if (s_currentMission) {
        s_currentMission->stop(success);
        s_currentMission = 0;
    }
    MenuManager::getInstance()->setText(MenuManager::MissionTimerText, static_cast<const char*>(0), 0);
    CHudManager::s_hudManager->toggleRadioCB(false);
    s_step = 0;
}

void SideMissionManager::start()
{
    if (isMissionAvailable() && s_step == 2) {
        CHudManager::s_hudManager->toggleRadioCB(false);
        LevelObject* vehicle = Player::s_player->getVehicle();
        if (vehicle)
            vehicle->stopEngine();
        StateMachine::getInstance()->pushState<GSSideMissionMenu>();
    }
}

void SideMissionManager::clean()
{
    delete s_ambulanceSideMission;
    s_ambulanceSideMission = 0;
    delete s_deliverySideMission;
    s_deliverySideMission = 0;
    delete s_taxiSideMission;
    s_taxiSideMission = 0;
    s_currentMission = 0;
}
