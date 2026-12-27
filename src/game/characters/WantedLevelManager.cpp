// WantedLevelManager.cpp: one source for the retail translation unit WantedLevelManager.cpp
// (STT_FILE #4649), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the former
// wanted-level-manager unit (this file) and WantedLevelManagerCtor.cpp. Reconstructed from
// Miami retail assembly; functions appear in retail address order. resetWantedLevel,
// restoreWantedLevel, the destructors and pushState<GSBlockingTutorial> are folded in from the
// legacy-a pool worker, Structs::MayhemAction::Read from misc-2.
//
// Partial Miami ABI views only; field names are provisional. Retail builds
// WantedLevelManager.cpp with -fstack-protector (the unit flags add it). Each class declares
// an undefined virtual first, so no vtable is emitted; the inline destructors reproduce the
// retail Stream vtable store.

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

// Shared header statics of gameloft::ai: the vehicle state transition tables.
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

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

inline void* operator new[](unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

class Stream {
public:
    virtual void streamKeyFunction();
    virtual ~Stream() {}
    void Close();
};

class BufferStream : public Stream {
public:
    virtual void bufferStreamKeyFunction();
    void Close();
};

class ResStream : public BufferStream {
public:
    ResStream(const char* file, int mode);
    virtual void resStreamKeyFunction();
    virtual ~ResStream();

private:
    unsigned char unknown4[0x41c];
};

class DataStream : public Stream {
public:
    enum endian {};
    DataStream(Stream& stream, endian order);
    virtual void dataStreamKeyFunction();
    virtual ~DataStream() {}
    int ReadInt();

private:
    Stream* stream;
    int order;
    int unknown12;
};

namespace Structs {
struct MayhemAction {
    MayhemAction() : value0(0), pointsPerLevel(0) {}
    // Generated header reader (readstrct_MayhemAction.h), WEAK in retail.
    __attribute__((noinline)) void Read(DataStream& data)
    {
        value0 = data.ReadInt();
        pointsPerLevel = new ("..\\..\\..\\project_vs2008/..\\sources/Generated/readstrct_MayhemAction.h", 11, 2)
            int[value0];
        for (int i = 0; i < value0; ++i)
            pointsPerLevel[i] = data.ReadInt();
    }

    int value0;
    int* pointsPerLevel;
};
}

class WantedMeter {
public:
    void setLevel(int value)
    {
        if (static_cast<unsigned int>(value) <= 5)
            level = value;
    }

    unsigned char unobserved00[0x6c];
    int level;      // +0x6c
    bool flashing;  // +0x70
};

class CHudManager {
public:
    unsigned char unobserved00[0xbc];
    WantedMeter* wantedMeter; // +0xbc

    static CHudManager* const s_hudManager;
};

class AchievementManager {
public:
    static AchievementManager* const s_achievementManager;
    void recordBadgesEscaped(int count);
};

// Retail shares the header's path string with other units (0x5b76dc), so it is a
// named array here.
static const char stateMachineHeader[] __attribute__((section(".rodata._ZL18stateMachineHeader"))) = "..\\..\\..\\project_vs2008/..\\sources/StateMachine/StateMachine.h";

class StateBase {
};

class StoryManager {
public:
    static StoryManager* getInstance();

    unsigned int flags; // +0, bit 0: tutorials are shown
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void setTutorialIds(int title, int text);
    int getDepth() const;
    void popAll(bool animate);
};

class StateMachine {
public:
    static StateMachine* getInstance();
    template<class T> __attribute__((noinline)) T* pushState();
    void _pushState(StateBase* state);
};

template<class T> T* StateMachine::pushState()
{
    T* state = new (stateMachineHeader, 93, 1) T();
    _pushState(state);
    return state;
}

class GSBlockingTutorial : public StateBase {
public:
    GSBlockingTutorial();

private:
    unsigned char storage[8];
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed);
};

class WantedLevelManager : public IUpdatable {
public:
    WantedLevelManager();
    // Declared before the destructor: the key function, so no vtable is emitted here.
    virtual void update(double elapsed);
    virtual ~WantedLevelManager();

    static void CleanInstance();
    void clean();
    void setWantedLevel(int level);
    void storeWantedLevel();
    void forceWantedLevel(int level);
    void resetWantedLevel();
    void restoreWantedLevel();
    void lock(int level);
    void unlock();
    void setWantedLevelMin(int level);
    void incrementMayhemPoints(int action);

    static bool s_bTutoWantedLevel;
    static WantedLevelManager* sWlm;

private:
    int wantedLevel;                 // +4
    int lockedLevel;                 // +8
    int wantedPoints;                // +12
    int actionCount;                 // +16
    Structs::MayhemAction** actions; // +20
    int storedPoints;                // +24
    int minimumLevel;                // +28
    double value32;                  // +32
    double levelDurations[5];        // +40, for the wanted levels 1 to 5
    double decayTimer;               // +80
    double value88;                  // +88
    bool value96;                    // +96
    bool value97;                    // +97
    bool locked;                     // +98
    bool clearRequested;             // +99
};

bool WantedLevelManager::s_bTutoWantedLevel;
// Debug menu switch that forces the wanted level to g_tweakedWantedLevel.
bool g_tweakWantedLevel;
int g_tweakedWantedLevel;
WantedLevelManager* WantedLevelManager::sWlm;

// The pointer is cleared only when there was an instance.
void WantedLevelManager::CleanInstance()
{
    if (sWlm) {
        delete sWlm;
        sWlm = 0;
    }
}

void WantedLevelManager::clean()
{
}

void WantedLevelManager::setWantedLevel(int level)
{
    if (wantedLevel < level) {
        wantedLevel = level;
        wantedPoints = level * 100;
    }
}

void WantedLevelManager::storeWantedLevel()
{
    storedPoints = wantedPoints;
}

void WantedLevelManager::forceWantedLevel(int level)
{
    wantedPoints = level * 100;
    wantedLevel = level;
}

void WantedLevelManager::resetWantedLevel()
{
    wantedLevel = 0;
    wantedPoints = 0;
    CHudManager* hud = CHudManager::s_hudManager;
    hud->wantedMeter->flashing = false;
    int level = wantedLevel;
    WantedMeter* meter = hud->wantedMeter;
    meter->setLevel(level);
    lockedLevel = 0;
    minimumLevel = 0;
}

void WantedLevelManager::restoreWantedLevel()
{
    wantedPoints = storedPoints;
    wantedLevel = wantedPoints / 100;
    CHudManager::s_hudManager->wantedMeter->setLevel(wantedLevel);
}

void WantedLevelManager::lock(int level)
{
    if (level != -1)
        lockedLevel = level;
    locked = true;
}

void WantedLevelManager::unlock()
{
    locked = false;
}

void WantedLevelManager::setWantedLevelMin(int level)
{
    minimumLevel = level;
}

// Adds the points of an action at the current wanted level. A new level starts at its own
// hundred points; the first one ever shows the tutorial.
void WantedLevelManager::incrementMayhemPoints(int action)
{
    if (wantedLevel > 4 || locked)
        return;
    wantedPoints += actions[action]->pointsPerLevel[wantedLevel];
    // Read after the points are stored: otherwise GCC knows that it is below 5.
    const int oldLevel = wantedLevel;
    if (wantedPoints >= 0) {
        int level;
        if (__builtin_expect(wantedPoints > 499, 1)) {
            wantedPoints = 500;
            level = 5;
        } else {
            if (wantedPoints < 100) {
                decayTimer = 0.0;
                return;
            }
            level = wantedPoints / 100;
        }
        wantedLevel = level;
        if (level != oldLevel) {
            if (!s_bTutoWantedLevel && (StoryManager::getInstance()->flags & 1)) {
                MenuManager::getInstance()->setTutorialIds(0x3097, 0x3098);
                if (MenuManager::getInstance()->getDepth() > 0)
                    MenuManager::getInstance()->popAll(false);
                StateMachine::getInstance()->pushState<GSBlockingTutorial>();
                s_bTutoWantedLevel = true;
            }
            wantedPoints = wantedLevel * 100;
            decayTimer = 0.0;
            return;
        }
    } else {
        wantedPoints = 0;
    }
    decayTimer = 0.0;
}

// Inferred only from the branch estimates that retail's block order needs; retail holds no
// trace of these names. GCC inlines the empty function after it has estimated the branches,
// so a call leaves no code but makes its branch less likely.
template <typename T>
struct WantedLevelTrace {
    static void event() {}
};
extern template struct WantedLevelTrace<int>;

static inline void trace(void (*event)())
{
    event();
}

void WantedLevelManager::update(double elapsed)
{
    if (g_tweakWantedLevel)
        wantedLevel = g_tweakedWantedLevel;
    if (clearRequested) {
        trace(WantedLevelTrace<int>::event);
        CHudManager::s_hudManager->wantedMeter->flashing = false;
        value97 = false;
        decayTimer = 0.0;
        clearRequested = false;
        return;
    }
    if (wantedLevel > 0 && !value97) {
        trace(WantedLevelTrace<int>::event);
        if (minimumLevel == 0) {
            value97 = true;
            value88 = 0.0;
            return;
        }
    } else if (value97) {
        CHudManager::s_hudManager->wantedMeter->flashing = true;
        if (value88 >= levelDurations[wantedLevel - 1]) {
            CHudManager::s_hudManager->wantedMeter->flashing = false;
            wantedPoints = 0;
            wantedLevel = 0;
            AchievementManager::s_achievementManager->recordBadgesEscaped(1);
            value97 = false;
        } else {
            value88 = value88 + elapsed;
        }
        return;
    }
    if (decayTimer >= value32) {
        wantedPoints = 0;
        wantedLevel = 0;
        decayTimer = 0.0;
    } else {
        decayTimer = elapsed + decayTimer;
    }
}

WantedLevelManager::~WantedLevelManager()
{
    for (int i = 0; i < actionCount; ++i) {
        Structs::MayhemAction* action = actions[i];
        delete[] action->pointsPerLevel;
        action->pointsPerLevel = 0;
        delete actions[i];
    }
    delete[] actions;
    actions = 0;
}

WantedLevelManager::WantedLevelManager()
    : wantedLevel(0), lockedLevel(0), wantedPoints(0), storedPoints(0), minimumLevel(0),
      value32(15000.0), decayTimer(0.0), value88(0.0), value96(false), value97(false),
      locked(false)
{
    for (int i = 0; i < 5; i++)
        levelDurations[i] = (double)(i * 9 + 14) * 1000.0;

    ResStream stream("./Mayhem.gmap", 1);
    DataStream data(stream, (DataStream::endian)0);
    actionCount = data.ReadInt();
    actions = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\AI\\WantedLevelManager.cpp", 83, 2)
        Structs::MayhemAction*[actionCount];
    for (int i = 0; i < actionCount; i++) {
        Structs::MayhemAction* action =
            new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\AI\\WantedLevelManager.cpp", 88, 1)
                Structs::MayhemAction;
        action->Read(data);
        actions[i] = action;
    }
    data.Close();
    stream.Close();
}
