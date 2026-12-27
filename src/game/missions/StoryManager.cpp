// StoryManager.cpp: one source for the retail translation unit StoryManager.cpp
// (STT_FILE #4997), verified in got-tools per-TU mode (miami_tu_v1). It merges the bodies of
// the former per-function units StoryManagerLists.cpp, StoryManagerMission.cpp and
// StoryManagerGameReset.cpp on one class view.
//
// Reconstructed from Miami retail assembly. West Coast Hustle has no StoryManager; partial
// Miami ABI view only, slot and field names are provisional. The three target lists are
// STLport vectors using GameAllocator (CustomAlloc/CustomFree); only the inlined operations
// used here are modelled.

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

extern "C" void* memset(void* destination, int value, unsigned int size);
extern "C" void* memmove(void*, const void*, unsigned int);
void CustomFree(void* pointer, int hint);
void* CustomAlloc(unsigned int size, const char* file, int line, int type);
void* CustomAlloc(unsigned int size);

inline void* operator new(unsigned int, void* place) { return place; }

// The StoryManager singleton allocates through the game's tagged operator new.
inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();

class ISceneNode {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15)
    UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17)
    virtual void setVisible(bool visible);  // +72
};

class LevelObject {
public:
    static signed char s_type[];

    bool isEnabled() const;
    void showHighlight(int mode);

    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12)
    virtual bool isInState(int state) const;     // +52
    UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15) UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17)
    UNOBSERVED_SLOT(18) UNOBSERVED_SLOT(19) UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21)
    UNOBSERVED_SLOT(22) UNOBSERVED_SLOT(23) UNOBSERVED_SLOT(24) UNOBSERVED_SLOT(25)
    UNOBSERVED_SLOT(26) UNOBSERVED_SLOT(27) UNOBSERVED_SLOT(28) UNOBSERVED_SLOT(29)
    UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31)
    virtual int getMaxHealth() const;            // +128
    UNOBSERVED_SLOT(33)
    virtual bool isDead() const;                 // +136
    UNOBSERVED_SLOT(35) UNOBSERVED_SLOT(36)
    UNOBSERVED_SLOT(37) UNOBSERVED_SLOT(38) UNOBSERVED_SLOT(39) UNOBSERVED_SLOT(40)
    UNOBSERVED_SLOT(41) UNOBSERVED_SLOT(42) UNOBSERVED_SLOT(43) UNOBSERVED_SLOT(44)
    UNOBSERVED_SLOT(45) UNOBSERVED_SLOT(46) UNOBSERVED_SLOT(47) UNOBSERVED_SLOT(48)
    UNOBSERVED_SLOT(49) UNOBSERVED_SLOT(50) UNOBSERVED_SLOT(51) UNOBSERVED_SLOT(52)
    UNOBSERVED_SLOT(53) UNOBSERVED_SLOT(54) UNOBSERVED_SLOT(55) UNOBSERVED_SLOT(56)
    UNOBSERVED_SLOT(57) UNOBSERVED_SLOT(58) UNOBSERVED_SLOT(59) UNOBSERVED_SLOT(60)
    UNOBSERVED_SLOT(61) UNOBSERVED_SLOT(62) UNOBSERVED_SLOT(63) UNOBSERVED_SLOT(64)
    UNOBSERVED_SLOT(65) UNOBSERVED_SLOT(66) UNOBSERVED_SLOT(67) UNOBSERVED_SLOT(68)
    UNOBSERVED_SLOT(69) UNOBSERVED_SLOT(70) UNOBSERVED_SLOT(71) UNOBSERVED_SLOT(72)
    UNOBSERVED_SLOT(73) UNOBSERVED_SLOT(74) UNOBSERVED_SLOT(75) UNOBSERVED_SLOT(76)
    UNOBSERVED_SLOT(77) UNOBSERVED_SLOT(78) UNOBSERVED_SLOT(79) UNOBSERVED_SLOT(80)
    UNOBSERVED_SLOT(81) UNOBSERVED_SLOT(82) UNOBSERVED_SLOT(83) UNOBSERVED_SLOT(84)
    UNOBSERVED_SLOT(85) UNOBSERVED_SLOT(86) UNOBSERVED_SLOT(87) UNOBSERVED_SLOT(88)
    UNOBSERVED_SLOT(89) UNOBSERVED_SLOT(90) UNOBSERVED_SLOT(91) UNOBSERVED_SLOT(92)
    virtual bool canBeProtected() const;         // +372

    unsigned char unknown4[8];
    LevelObject* next;              // +12
    ISceneNode* sceneNode;          // +16
    unsigned char unknown20[16];
    unsigned char type;             // +36
    unsigned char unknown37[3];
};

class Shop : public LevelObject {
public:
    void lock();
};

class GameObjectManager {
public:
    LevelObject* GetFirst(int list);
    static bool isVehicle(const LevelObject* object);
    static bool isCharacter(const LevelObject* object);
    static bool isBoat(LevelObject* object);

    static GameObjectManager* s_gom;
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool show, bool force);
    void hideMinisave();

    static CHudManager* s_hudManager;
};

class WeaponInfos;

class WeaponManager {
public:
    void lockAllWeapons(WeaponInfos& infos);

    static WeaponManager* s_weaponManager;
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void forceWantedLevel(int level);

    static bool s_bTutoWantedLevel;
};

class MarkerInterface {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15)
    UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17) UNOBSERVED_SLOT(18)
    virtual void onSwitchedOut();                  // +76
    UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21) UNOBSERVED_SLOT(22) UNOBSERVED_SLOT(23)
    UNOBSERVED_SLOT(24) UNOBSERVED_SLOT(25) UNOBSERVED_SLOT(26) UNOBSERVED_SLOT(27)
    UNOBSERVED_SLOT(28) UNOBSERVED_SLOT(29) UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31)
    UNOBSERVED_SLOT(32) UNOBSERVED_SLOT(33) UNOBSERVED_SLOT(34) UNOBSERVED_SLOT(35)
    virtual WeaponInfos& getWeaponInfos() const;   // +144
};

class Character : public LevelObject {
public:
    bool isKnockedOut() const;
    bool hasStateFlags(unsigned int mask) const { return (stateFlags & mask) == mask; }

    unsigned char unknown40[1400 - 40];
    int health;                         // +1400
    int armor;                          // +1404
    int unknown1408;
    unsigned int stateFlags;            // +1412
};

class Vehicle : public LevelObject {
public:
    unsigned char unknown40[292 - 40];
    bool unknown292;                    // +292
    unsigned char unknown293[901 - 293];
    bool unknown901;                    // +901
    unsigned char unknown902[980 - 902];
    float health;                       // +980
};

class Player : public MarkerInterface, public Character {
public:
    void setCash(int cash);
    void addArmor(int amount);
    static void switchPlayer(Player* player);

    static Player* s_player;
    static Player* s_defaultPlayer;
};

#undef UNOBSERVED_SLOT

class GSFailure {
public:
    static bool s_bCutsceneDie;
    static bool s_bCutsceneBusted;
    static bool s_bCutsceneMissionFailed;
};

class AchievementManager {
public:
    void resetNumMissionStat();

    static AchievementManager* s_achievementManager;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void rewindRunningScripts(int target);
    void resetStoryScripts(bool keepProgress, int chapter);

    static bool s_bTutoCallContact;

    unsigned char unknown0[956];
    unsigned char tutorialState[72];    // +956
};

class CControlManager {
public:
    static bool s_cameraTutorial;
    static bool s_sniperTutorial;
};

class Moto {
public:
    static bool s_motoTutorial;
};

// Owned objects are released through their deleting destructor (vtable +4).
class Mission {
public:
    Mission();
    virtual ~Mission();
    void draw();
    void resumeFadeOut();
    void skipFadeOut();
    bool objective(int id, bool silent);
    void fail();
    bool start(int id, int duration, bool);
    bool end();
    void clearConditions();
    void idle();
    int* getMissionMasks();

private:
    unsigned char storage[172];
};

class Race {
public:
    Race();
    virtual ~Race();

private:
    unsigned char storage[32];
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char* GetDefaultFilename();
    void SampleAndSave(const char* filename);
    bool LoadAndApply(const char* filename);
    void MiniSaveErase();

private:
    int unknown0;
    int unknown4;
};

struct TargetEntry {
    TargetEntry(LevelObject* object, int value) : object(object), value(value) {}
    TargetEntry(const TargetEntry& other) : object(other.object), value(other.value) {}

    LevelObject* object;
    int value;
};

// STLport 5.1 vector excerpts, as in src/game/world/Metro.cpp. One copy helper serves the growth
// of every element type and erase.
struct __true_type {};

template<class T> inline const T& (max)(const T& a, const T& b) { return a < b ? b : a; }

inline void* __copy_trivial(const void* first, const void* last, void* result)
{
    const unsigned int count = (const char*)last - (const char*)first;
    return count ? (void*)((char*)memmove(result, first, count) + count) : result;
}

template<class T> class GameAllocator {
public:
    // Written out in the source: the inlined constructor ends the basic block, so the increment
    // of newFinish in the growth function stays in front of the CustomFree call.
    GameAllocator() {}
    T* allocate(unsigned int count, unsigned int& allocated)
    {
        T* result = static_cast<T*>(CustomAlloc(count * sizeof(T)));
        allocated = count;
        return result;
    }
    void deallocate(T* pointer, unsigned int) { CustomFree(pointer, 0); }
};

template<class T> class GameVector {
public:
    GameVector() : start(0), finish(0), endOfStorage(0) {}

    ~GameVector()
    {
        if (start)
            CustomFree(start, 0);
    }

    unsigned int size() const { return finish - start; }
    T* end() const { return finish; }

    void clear()
    {
        if (start != finish)
            finish = start;
    }

    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            _M_insert_overflow(finish, value, __true_type(), 1, true);
        }
    }

    void _M_insert_overflow(T* position, const T& value, const __true_type&, unsigned int fillLength,
                            bool atEnd);

    T* begin() { return start; }

    T* erase(T* position)
    {
        if (position + 1 != finish)
            __copy_trivial(position + 1, finish, position);
        --finish;
        return position;
    }

    T* start;
    T* finish;
    T* endOfStorage;
};

// The entry lists construct the new element in place.
template<> inline void GameVector<TargetEntry>::push_back(const TargetEntry& value)
{
    if (finish != endOfStorage) {
        new (finish) TargetEntry(value);
        ++finish;
    } else {
        _M_insert_overflow(finish, value, __true_type(), 1, true);
    }
}

// Growth of a vector of trivial elements, defined outside the class.
template<class T>
void GameVector<T>::_M_insert_overflow(T* position, const T& value, const __true_type&,
                                       unsigned int fillLength, bool atEnd)
{
    const unsigned int oldSize = size();
    unsigned int length = oldSize + (max)(oldSize, fillLength);
    T* newStart = GameAllocator<T>().allocate(length, length);
    T* newFinish = static_cast<T*>(__copy_trivial(start, position, newStart));
    for (unsigned int n = fillLength; n > 0; --n, ++newFinish)
        *newFinish = value;
    if (!atEnd)
        newFinish = static_cast<T*>(__copy_trivial(position, finish, newFinish));
    GameAllocator<T>().deallocate(start, endOfStorage - start);
    start = newStart;
    finish = newFinish;
    endOfStorage = newStart + length;
}

#define STORY_MANAGER_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\Story\\StoryManager.cpp"

class StoryManager {
public:
    static StoryManager* getInstance();
    static void setup();
    static void tearDown();
    static void missionAbort();
    StoryManager();
    ~StoryManager();

    const GameVector<TargetEntry>& getEscapeList() const;
    int getNumHitTargets() const;
    bool protectFailed();
    bool isProtected(LevelObject* object);
    void setDetected(bool detected);
    bool isDetected() const;
    void setFailureStringID(int id);
    int getFailureStringID() const;
    void draw();
    void missionResumeFadeOut();
    void missionSkipFadeOut();
    void missionObjective(int id, bool silent);
    void missionFail();
    void missionStart(int id, int duration, bool flag);
    void gameSave();
    void gameReset(bool keepProgress, int chapter);
    void gameLoad(bool reset);
    void clearProtectList();
    void clearFailConditions();
    void missionStop();
    void addEscapeTarget(LevelObject* object, int value);
    void addProtectTarget(LevelObject* object, int value);
    void clearEscapeList();
    void removeProtectTarget(LevelObject* object);
    void removeEscapeTarget(const LevelObject* object);
    void addHitTarget(LevelObject* object);
    void removeHitTarget(LevelObject* object);
    void updateHitList(bool keepKnockedOut);

    static StoryManager* s_instance;
    static int s_raceTimer;
    static int s_raceTimeSeconds;
    static int s_bribeTimer;

private:
    int unknown0;
    Mission* mission;                       // +4
    Race* race;                             // +8
    GameVector<LevelObject*> hitTargets;    // +12
    GameVector<TargetEntry> escapeTargets;  // +24
    GameVector<TargetEntry> protectTargets; // +36
    bool detected;                          // +48
    int failureStringID;                    // +52
};

// ---------------------------------------------------------------------------
// Definitions, in retail address order.

StoryManager* StoryManager::s_instance = 0;
int StoryManager::s_raceTimer = 0;
int StoryManager::s_raceTimeSeconds = 0;
int StoryManager::s_bribeTimer = -9999;

StoryManager* StoryManager::getInstance()
{
    return s_instance;
}

const GameVector<TargetEntry>& StoryManager::getEscapeList() const
{
    return escapeTargets;
}

int StoryManager::getNumHitTargets() const
{
    return hitTargets.size();
}

bool StoryManager::isProtected(LevelObject* object)
{
    for (TargetEntry* entry = protectTargets.start; entry != protectTargets.finish; ++entry) {
        if (entry->object == object)
            return true;
    }
    return false;
}

void StoryManager::setDetected(bool value)
{
    detected = value;
}

bool StoryManager::isDetected() const
{
    return detected;
}

void StoryManager::setFailureStringID(int id)
{
    failureStringID = id;
}

int StoryManager::getFailureStringID() const
{
    return failureStringID;
}

void StoryManager::draw()
{
    if (mission)
        mission->draw();
}

// Used by protectFailed. As a helper it ends in its own joined value, so the test of `vehicle` gets even odds.
static inline bool isWrecked(const LevelObject* object, bool vehicle)
{
    return vehicle && (static_cast<const Vehicle*>(object)->unknown901 ||
                       (static_cast<const Vehicle*>(object)->unknown292 &&
                        static_cast<const Vehicle*>(object)->health <= 0.1f));
}

bool StoryManager::protectFailed()
{
    for (TargetEntry* entry = protectTargets.start; entry != protectTargets.end(); ++entry) {
        LevelObject* object = entry->object;
        const bool vehicle = GameObjectManager::isVehicle(object);
        if ((GameObjectManager::isCharacter(object) &&
             static_cast<Character*>(object)->hasStateFlags(0x4000) &&
             !static_cast<Character*>(object)->hasStateFlags(0x2000) && !object->canBeProtected()) ||
            isWrecked(object, vehicle) ||
            (GameObjectManager::isBoat(object) && object->isInState(149)) || !object->isEnabled()) {
            setFailureStringID(entry->value);
            return true;
        }
    }
    return false;
}

StoryManager::~StoryManager()
{
    delete mission;
    delete race;
}

void StoryManager::missionResumeFadeOut()
{
    if (mission)
        mission->resumeFadeOut();
}

void StoryManager::missionSkipFadeOut()
{
    if (mission)
        mission->skipFadeOut();
}

void StoryManager::missionObjective(int id, bool silent)
{
    if (mission)
        mission->objective(id, silent);
}

void StoryManager::missionAbort()
{
    ScriptManager::getInstance()->rewindRunningScripts(-1);
    Player* current = Player::s_player;
    Player::switchPlayer(Player::s_defaultPlayer);
    if (current != Player::s_player)
        current->onSwitchedOut();
}

void StoryManager::missionFail()
{
    if (mission)
        mission->fail();
}

void StoryManager::missionStart(int id, int duration, bool flag)
{
    if (mission) {
        mission->start(id, duration, flag);
        setDetected(false);
    }
}

void StoryManager::gameSave()
{
    SaveGame game;
    game.SampleAndSave(SaveGame::GetDefaultFilename());
}

void StoryManager::gameReset(bool keepProgress, int chapter)
{
    getInstance()->mission->idle();
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
        switch (LevelObject::s_type[object->type]) {
        case 9:
            CHudManager::displayOnMinimap(object, false, true);
            object->sceneNode->setVisible(false);
            break;
        case 21:
            static_cast<Shop*>(object)->lock();
            break;
        }
    }

    Player* player = Player::s_player;
    player->health = player->getMaxHealth();
    player->setCash(0);
    player->armor = 0;
    player->addArmor(0);
    WantedLevelManager::getInstance()->forceWantedLevel(0);
    WantedLevelManager::s_bTutoWantedLevel = false;
    WeaponManager::s_weaponManager->lockAllWeapons(Player::s_player->getWeaponInfos());
    GSFailure::s_bCutsceneDie = false;
    GSFailure::s_bCutsceneBusted = false;
    GSFailure::s_bCutsceneMissionFailed = false;
    AchievementManager::s_achievementManager->resetNumMissionStat();
    ScriptManager::s_bTutoCallContact = false;
    CControlManager::s_cameraTutorial = false;
    CControlManager::s_sniperTutorial = false;
    Moto::s_motoTutorial = false;
    ScriptManager::getInstance()->resetStoryScripts(keepProgress, chapter);
    s_bribeTimer = -9999;

    int* masks = mission->getMissionMasks();
    memset(masks, 0, 8 * sizeof(int));

    SaveGame save;
    save.MiniSaveErase();
    CHudManager::s_hudManager->hideMinisave();
    memset(ScriptManager::getInstance()->tutorialState, 0, sizeof(ScriptManager::getInstance()->tutorialState));
}

void StoryManager::gameLoad(bool reset)
{
    SaveGame game;
    if (reset || !game.LoadAndApply(SaveGame::GetDefaultFilename()))
        getInstance()->gameReset(false, -1);
}

void StoryManager::tearDown()
{
    delete s_instance;
    s_instance = 0;
}

StoryManager::StoryManager()
    : unknown0(1), hitTargets(), escapeTargets(), protectTargets(), detected(false), failureStringID(-1)
{
    mission = new (STORY_MANAGER_FILE, 41, 1) Mission();
    race = new (STORY_MANAGER_FILE, 42, 1) Race();
}

void StoryManager::setup()
{
    if (!s_instance)
        s_instance = new (STORY_MANAGER_FILE, 60, 1) StoryManager();
}

// Drops the targets that are gone, dead or, unless they are to be kept, knocked out.
void StoryManager::updateHitList(bool keepKnockedOut)
{
    LevelObject** it = hitTargets.begin();
    while (it != hitTargets.end()) {
        LevelObject* target = *it;
        bool remove = false;
        if (!target->isEnabled()) {
            remove = true;
        } else if (GameObjectManager::isVehicle(target)) {
            Vehicle* vehicle = static_cast<Vehicle*>(target);
            if (vehicle->unknown901
                || (GameObjectManager::isBoat(target) && target->isInState(149))
                || vehicle->unknown292)
                remove = true;
        } else if (target->isDead()
            || (GameObjectManager::isCharacter(target) && !keepKnockedOut
                && static_cast<Character*>(target)->isKnockedOut())) {
            remove = true;
        }

        if (remove) {
            target->showHighlight(-1);
            CHudManager::displayOnMinimap(target, false, true);
            it = hitTargets.erase(it);
        } else {
            ++it;
        }
    }
}

void StoryManager::addEscapeTarget(LevelObject* object, int value)
{
    escapeTargets.push_back(TargetEntry(object, value));
}

void StoryManager::addProtectTarget(LevelObject* object, int value)
{
    protectTargets.push_back(TargetEntry(object, value));
}

void StoryManager::clearProtectList()
{
    protectTargets.clear();
}

void StoryManager::clearFailConditions()
{
    if (mission)
        mission->clearConditions();
    clearProtectList();
}

void StoryManager::missionStop()
{
    if (mission) {
        mission->end();
        clearProtectList();
    }
}

void StoryManager::clearEscapeList()
{
    escapeTargets.clear();
}

void StoryManager::removeProtectTarget(LevelObject* object)
{
    for (TargetEntry* entry = protectTargets.start; entry != protectTargets.finish; ++entry) {
        if (entry->object == object) {
            protectTargets.erase(entry);
            return;
        }
    }
}

void StoryManager::removeEscapeTarget(const LevelObject* object)
{
    for (TargetEntry* entry = escapeTargets.start; entry != escapeTargets.finish; ++entry) {
        if (entry->object == object) {
            escapeTargets.erase(entry);
            return;
        }
    }
}

void StoryManager::removeHitTarget(LevelObject* object)
{
    for (LevelObject** entry = hitTargets.start; entry != hitTargets.finish; ++entry) {
        if (*entry == object) {
            hitTargets.erase(entry);
            return;
        }
    }
}

void StoryManager::addHitTarget(LevelObject* object)
{
    hitTargets.push_back(object);
}
