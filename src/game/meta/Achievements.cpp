// Achievements.cpp: one source for the retail translation unit Achievements.cpp (STT_FILE #4869,
// retail path Game/Achievements/Achievements.cpp), verified in got-tools-v3.7 per-TU mode
// (miami_tu_v1). Functions appear in retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/meta/Achievements.cpp and src/game/meta/Achievements.h (the WCH MIT notice is retained
// at src/game/world/WCH-LICENSE.txt), and reconstructed from Miami retail assembly. Miami
// differences verified from retail assembly:
// - Stat and AchievementRule own an STLport vector<int, GameAllocator<int> > at +0x10 (WCH used an
//   irr::core::array). The destructors clear it and release its storage through
//   CustomFree(pointer, 0). push_back reaches the local _M_insert_overflow IPA clone (byte-equal,
//   local_extras verified; needs -finline-limit=72 so the body is cloned, not inlined).
// - load reads each record directly (no per-record id) and allocates the three tables with new[].
//   Each 28-byte element has a destructor, so new[] writes a cookie, and its constructor clears
//   the dynamic fields.
// - The completed-achievement queue is an STLport list (8-byte head, 12-byte nodes) whose nodes
//   come from the game's untagged allocator.
// - The mission count is stat 45 (WCH reads stat 49); recordRepair feeds stat 18; recordDeath uses
//   a Character category at +0x598 followed by a metatype classification; recordCarStolen ignores
//   its vehicle type. Several records (stoppie, wheelie, cover, distances, collectibles,
//   side-mission clears) have no WCH counterpart and are reconstructed directly.
// - Achievements whose first rule is 36 or 37 run scripts 77 and 3 when completed.
// - init stores each achievement's one-based index at +24, then gives stat 36 the flags 0x5aa3.
// - The Android build has no trophy service, so uploadTrophy is empty.
//
// Not matched yet: clear. updateRule and
// updateStat come from the former bespoke units (AchievementUpdateRule.cpp,
// AchievementUpdateStat.cpp).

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

extern "C" char* strcpy(char* destination, const char* source);
extern "C" int sprintf(char* buffer, const char* format, ...);
extern "C" void* memmove(void* destination, const void* source, unsigned int size);

void* CustomAlloc(unsigned int size);
void* CustomAlloc(unsigned int size, const char* source, int line, int category);
void CustomFree(void* pointer, int category);

inline void* operator new[](unsigned int size, const char* source, int line, int category)
{
    return CustomAlloc(size, source, line, category);
}

void uploadTrophy(int trophy);

class Stream {
public:
    virtual ~Stream() {}
    virtual void keyFunction();  // keeps the Stream vtable external
};

class ResStream : public Stream {
public:
    ResStream(const char* name, int flags);
    ~ResStream();

private:
    unsigned char storage[1052];
};

class DataStream : public Stream {
public:
    enum endian { BigEndian };
    DataStream(Stream& stream, endian order);
    virtual void dataKeyFunction(); // keeps the DataStream vtable external
    ~DataStream() {}
    int ReadInt();

private:
    unsigned int storage[3];
};

class GSLoading {
public:
    static bool isGameLoaded();
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char* GetDefaultFilename();
    void SampleAndSave(const char* filename);

private:
    unsigned int storage[2];
};

class Script {
public:
    enum eType { TYPE_0 = 0 };
    void run();
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    Script* getScript(int id, Script::eType type) const;
};

class StringManager {
public:
    const char* formatAmount(int amount, bool separators, bool currency) const;
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

    unsigned char unknownPrefix[0x179e0];
    StringManager* stringManager;   // +0x179e0
};

class Item {
public:
    int getId() const;
};

class Vehicle;

class LevelObject {
public:
    int GetMetatype();
};

class Character : public LevelObject {
public:
    bool isCurrentPlayer() const;
};

// Character category read by recordDeath (+0x598); full layout unknown.
struct CharacterDeathView {
    unsigned char unknown0[0x598];
    int category;
};

// Generated readers (readstrct_Achievements.h). Weak in retail: defined inline in the generated
// header. load calls each one out of line, so they are marked noinline here.
namespace Structs {
struct AchievementRule {
    int fields[3];
    void Read(DataStream& stream) __attribute__((noinline))
    {
        fields[0] = stream.ReadInt();
        fields[1] = stream.ReadInt();
        fields[2] = stream.ReadInt();
    }
};

struct Stat {
    int fields[3];
    void Read(DataStream& stream) __attribute__((noinline))
    {
        fields[0] = stream.ReadInt();
        fields[1] = stream.ReadInt();
        fields[2] = stream.ReadInt();
    }
};

struct Achievement {
    int id;
    int count;
    int* values;
    int unknownC;
    int unknown10;
    void Read(DataStream& stream) __attribute__((noinline))
    {
        id = stream.ReadInt();
        count = stream.ReadInt();
        values = static_cast<int*>(CustomAlloc(static_cast<unsigned int>(count) * sizeof(int),
            "..\\..\\..\\project_vs2008/..\\sources/Generated/readstrct_Achievements.h", 12, 2));
        for (int i = 0; i < count; ++i)
            values[i] = stream.ReadInt();
        unknownC = stream.ReadInt();
        unknown10 = stream.ReadInt();
    }
};
}

struct GameIntVector;

// STLport vector<int, GameAllocator<int> >::_M_insert_overflow; see its definition.
static void achievementIntVectorInsertOverflow(GameIntVector* vector, int* position, const int& value,
                                               unsigned int fillLength, bool atEnd);

// STLport vector<int, GameAllocator<int> > storage.
struct GameIntVector {
    GameIntVector() : start(0), finish(0), endOfStorage(0) {}
    ~GameIntVector()
    {
        if (start)
            CustomFree(start, 0);
    }
    void clear()
    {
        if (start != finish)
            finish = start;
    }
    unsigned int size() const
    {
        return static_cast<unsigned int>(finish - start);
    }
    void push_back(const int& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            achievementIntVectorInsertOverflow(this, finish, value, 1, true);
        }
    }

    int* start;
    int* finish;
    int* endOfStorage;
};

template<class T> class GameAllocator;

// ABI view of the STLport list; its destructor is library code.
namespace std {
template<class T, class Allocator>
struct list {
    struct NodeBase {
        NodeBase* next;
        NodeBase* prev;
    };
    struct Node : NodeBase {
        T data;
    };

    struct Iterator {
        Iterator(NodeBase* node) : node(node) {}
        bool operator!=(const Iterator& other) const { return node != other.node; }
        Iterator& operator++()
        {
            node = node->next;
            return *this;
        }

        NodeBase* node;
    };

    list()
    {
        head.next = &head;
        head.prev = &head;
    }
    ~list();

    NodeBase head;

    NodeBase* sentinel() { return &head; }

    // STLport size(): distance(begin(), end()) for an input iterator.
    unsigned int size()
    {
        unsigned int count = 0;
        for (Iterator it(head.next), last(&head); it != last; ++it)
            ++count;
        return count;
    }

    void push_back(const T& value)
    {
        Node* node = static_cast<Node*>(CustomAlloc(sizeof(Node)));
        node->data = value;
        NodeBase* last = head.prev;
        node->next = &head;
        node->prev = last;
        last->next = node;
        head.prev = node;
    }

    void clear()
    {
        NodeBase* node = head.next;
        while (node != sentinel()) {
            NodeBase* current = node;
            node = node->next;
            CustomFree(static_cast<Node*>(current), 0);
        }
        head.next = &head;
        head.prev = &head;
    }
};
}

// The Stat and AchievementRule destructors are retail WEAK and called only by clear. The compiler would
// inline them there; retail has the calls, so they are marked noinline.
class AchievementManager {
public:
    struct Stat {
        Stat() : value(0) {}
        ~Stat() __attribute__((noinline))
        {
            rules.clear();
        }
        int getValue() const;
        char* formatString(char* buffer) const;

        int unknown0;
        int format;              // +0x04
        int unknown8;
        int value;               // +0x0c, also flags for mask stats
        GameIntVector rules;     // +0x10
    };

    struct AchievementRule {
        AchievementRule() : flags(0) {}
        ~AchievementRule() __attribute__((noinline))
        {
            achievements.clear();
        }

        unsigned int operation;
        int statId;
        int threshold;
        unsigned int flags;      // +0x0c, bit 1 = completed
        GameIntVector achievements;     // +0x10
    };

    struct Achievement {
        Achievement() : unknown0(0), ruleCount(0), rules(0), unknown12(0), unknown16(0), flags(0) {}
        ~Achievement()
        {
            delete[] rules;
            rules = 0;
        }

        unsigned int unknown0;
        int ruleCount;           // +0x04
        int* rules;              // +0x08
        unsigned int unknown12;
        unsigned int unknown16;
        unsigned int flags;      // +0x14, bit 1 = completed
        int number;              // +0x18, one-based index
    };

    typedef char StatSize[sizeof(Stat) == 28 ? 1 : -1];
    typedef char RuleSize[sizeof(AchievementRule) == 28 ? 1 : -1];
    typedef char AchievementSize[sizeof(Achievement) == 28 ? 1 : -1];

    enum {
        FLAG_COMPLETED = 2,
        STAT_DESTROYED_VEHICLES = 12,
        STAT_MAX_DAMAGE = 17,
        STAT_WANTED_LEVEL = 34,
        STAT_WEAPONS = 35,
        STAT_ALL_CARS = 36,
        STAT_MISSIONS = 45
    };

    Achievement* getAchievementFromID(int id) const;
    AchievementRule* getAchievementRuleFromID(int id) const;
    Stat* getStatFromID(int id) const;
    bool evaluateRule(AchievementRule& rule) const;
    bool IsAchievementCompleted(int id);
    int GetNumAchievementCompleted();
    static AchievementManager* setup();
    bool hasNewCompletedAchievements();
    void updateProgressStat();
    void resetNumMissionStat();
    void reset();
    Achievement* popCompletedAchievement();
    void pushCompletedAchievement(const Achievement* achievement);
    void addCompletedAchievement(Achievement* achievement);
    void completeAchievement(int id);
    void setNextAchievementAsCompleted();
    bool evaluate(Achievement& achievement) const;
    void checkAchievement(int id);
    void updateRule(int id);
    void updateStat(int id);
    void setMaxStat(int id, int value);
    void recordJump(int value);
    void recordDrift(int value);
    void recordDamage(int damage);
    void recordVehicleSpeed(int value);
    void recordStoppie(int value);
    void recordWheelie(int value);
    void updateMaskStat(int id, int bit);
    void recordShopCarRental(int bit);
    void recordShopWeapon(int bit);
    void recordBoatCollectible(const Item& item);
    void recordCarCollectible(const Item& item);
    void recordWeapon(int weapon, bool lost);
    void recordWantedLevel(int level);
    void recordAllCar(int car);
    void clearStat(int id);
    void clearDeliverySideMission();
    void clearAmbulanceSideMission();
    void clearTaxiSideMission();
    void incrementStat(int id, int amount);
    void recordMissionEnded();
    void recordDeliverySideMission();
    void recordAmbulanceSideMission();
    void recordTaxiSideMission();
    void recordEndChapter(int chapter);
    void recordRanOverPed();
    void recordBadgesEscaped(int count);
    void recordNbArrests();
    void recordCarStolen(int type);
    void recordRepair(int value);
    void recordDestroyedVehicle(const Vehicle& vehicle);
    void recordCashSpent(int amount);
    void recordArmor(const Item& item);
    void recordHealthPack(const Item& item);
    void recordMissionCash(int amount);
    void recordDroppedCash(int amount);
    void recordTimeInCover(int amount);
    void recordFallToDeath();
    void recordDistanceByBoat();
    void recordDistanceByChopper();
    void recordDistanceByCarBike();
    void recordDistanceOnFoot();
    void recordNumPplBurntStat();
    void recordDeath(Character& character);
    void load(const char* name);
    void clear();
    void init();

    static int s_statCount;
    static int s_ruleCount;
    static int s_achievementCount;
    static Stat* s_stats;
    static AchievementRule* s_rules;
    static Achievement* s_achievements;
    static std::list<const Achievement*, GameAllocator<const Achievement*> > s_completedAchievements;
    static AchievementManager* s_achievementManager;
};

typedef std::list<const AchievementManager::Achievement*,
                  GameAllocator<const AchievementManager::Achievement*> > CompletedList;

void uploadTrophy(int trophy)
{
}

int AchievementManager::Stat::getValue() const
{
    return value;
}

AchievementManager::Achievement* AchievementManager::getAchievementFromID(int id) const
{
    return &s_achievements[id];
}

AchievementManager::AchievementRule* AchievementManager::getAchievementRuleFromID(int id) const
{
    return &s_rules[id];
}

AchievementManager::Stat* AchievementManager::getStatFromID(int id) const
{
    return &s_stats[id];
}

// Marks the rule complete when its statistic passes the test. Operations 0, 6, 7 and
// everything above 8 fail. The order of the cases decides how GCC merges their tails.
bool AchievementManager::evaluateRule(AchievementRule& rule) const
{
    if (rule.flags & 2)
        return true;
    Stat* stat = getStatFromID(rule.statId);
    bool result;
    switch (rule.operation) {
    case 3: {
        int value = stat->getValue();
        result = rule.threshold <= value;
        break;
    }
    case 5: {
        int value = stat->getValue();
        result = rule.threshold >= value;
        break;
    }
    case 1: {
        int value = stat->getValue();
        result = rule.threshold == value;
        break;
    }
    case 2: {
        int value = stat->getValue();
        result = rule.threshold < value;
        break;
    }
    case 4: {
        int value = stat->getValue();
        result = rule.threshold > value;
        break;
    }
    case 8: {
        int value = stat->getValue();
        result = (rule.threshold & ~value) == 0;
        break;
    }
    default:
        return false;
    }
    if (result)
        rule.flags |= 2;
    return result;
}

bool AchievementManager::IsAchievementCompleted(int id)
{
    return (s_achievements[id].flags >> 1) & 1;
}

int AchievementManager::GetNumAchievementCompleted()
{
    int completed = 0;
    for (int i = 0; i < s_achievementCount; ++i)
        if (s_achievements[i].flags & FLAG_COMPLETED)
            ++completed;
    return completed;
}

AchievementManager* AchievementManager::setup()
{
    static AchievementManager man;
    return &man;
}

bool AchievementManager::hasNewCompletedAchievements()
{
    return s_completedAchievements.size() != 0;
}

void AchievementManager::updateProgressStat()
{
    int missions = s_stats[STAT_MISSIONS].value;
    int completed = GetNumAchievementCompleted();
    Stat& progress = s_stats[0];
    if (missions > 63)
        missions = 63;
    float missionProgress = missions * 90 / 63.0;
    float achievementProgress = completed * 10 / double(s_achievementCount);
    progress.value = missionProgress + achievementProgress;
}

void AchievementManager::resetNumMissionStat()
{
    s_stats[STAT_MISSIONS].value = 0;
    updateProgressStat();
}

void AchievementManager::reset()
{
    for (int i = 0; i < s_statCount; i++)
        s_stats[i].value = 0;
    for (int i = 0; i < s_ruleCount; i++)
        s_rules[i].flags &= ~2;
    for (int i = 0; i < s_achievementCount; i++)
        s_achievements[i].flags &= ~2;
    s_completedAchievements.clear();
}

AchievementManager::Achievement* AchievementManager::popCompletedAchievement()
{
    CompletedList::NodeBase* node = s_completedAchievements.head.next;
    Achievement* achievement = 0;
    if (node != &s_completedAchievements.head) {
        achievement = const_cast<Achievement*>(static_cast<CompletedList::Node*>(node)->data);
        CompletedList::NodeBase* next = node->next;
        CompletedList::NodeBase* previous = node->prev;
        previous->next = next;
        next->prev = previous;
        CustomFree(static_cast<CompletedList::Node*>(node), 0);
    }
    return achievement;
}

void AchievementManager::pushCompletedAchievement(const Achievement* achievement)
{
    CompletedList::NodeBase* first = s_completedAchievements.head.next;
    CompletedList::Node* node = static_cast<CompletedList::Node*>(CustomAlloc(sizeof(CompletedList::Node)));
    node->data = achievement;
    CompletedList::NodeBase* previous = first->prev;
    node->next = first;
    node->prev = previous;
    previous->next = node;
    first->prev = node;
}

void AchievementManager::addCompletedAchievement(Achievement* achievement)
{
    s_completedAchievements.push_back(achievement);
    if (GSLoading::isGameLoaded())
        updateProgressStat();
    SaveGame save;
    save.SampleAndSave(SaveGame::GetDefaultFilename());
}

void AchievementManager::completeAchievement(int id)
{
    Achievement* achievement = &s_achievements[id];
    achievement->flags |= FLAG_COMPLETED;
    addCompletedAchievement(achievement);
    uploadTrophy(id);
}

void AchievementManager::setNextAchievementAsCompleted()
{
    for (int i = 0; i < s_achievementCount; i++) {
        if (!(s_achievements[i].flags & 2)) {
            completeAchievement(i);
            return;
        }
    }
}

bool AchievementManager::evaluate(Achievement& achievement) const
{
    for (int i = 0; i < achievement.ruleCount; i++) {
        if (!evaluateRule(s_rules[achievement.rules[i]]))
            return false;
    }
    if (achievement.rules[0] == 36) {
        Script* script = ScriptManager::getInstance()->getScript(77, Script::TYPE_0);
        if (script)
            script->run();
    }
    if (achievement.rules[0] == 37) {
        Script* script = ScriptManager::getInstance()->getScript(3, Script::TYPE_0);
        if (script)
            script->run();
    }
    achievement.flags |= 2;
    return true;
}

void AchievementManager::checkAchievement(int id)
{
    Achievement* achievement = &s_achievements[id];
    if (achievement->flags & FLAG_COMPLETED)
        return;
    if (evaluate(*achievement)) {
        addCompletedAchievement(achievement);
        uploadTrophy(id);
    }
}

void AchievementManager::updateRule(int id)
{
    if (evaluateRule(s_rules[id])) {
        const int count = static_cast<int>(s_rules[id].achievements.size());
        for (int i = 0; i < count; ++i)
            checkAchievement(s_rules[id].achievements.start[i]);
    }
}

void AchievementManager::updateStat(int id)
{
    const int count = static_cast<int>(s_stats[id].rules.size());
    for (int i = 0; i < count; ++i)
        updateRule(s_stats[id].rules.start[i]);
}

void AchievementManager::setMaxStat(int id, int value)
{
    if (s_stats[id].getValue() < value) {
        s_stats[id].value = value;
        updateStat(id);
    }
}

void AchievementManager::recordJump(int value)
{
    setMaxStat(16, value);
}

void AchievementManager::recordDrift(int value)
{
    setMaxStat(15, value);
}

void AchievementManager::recordDamage(int damage)
{
    s_stats[STAT_MAX_DAMAGE].getValue();
    setMaxStat(STAT_MAX_DAMAGE, damage);
    s_stats[STAT_MAX_DAMAGE].getValue();
}

void AchievementManager::recordVehicleSpeed(int value)
{
    setMaxStat(14, value);
}

void AchievementManager::recordStoppie(int value) { setMaxStat(26, value); }
void AchievementManager::recordWheelie(int value) { setMaxStat(25, value); }

void AchievementManager::updateMaskStat(int id, int bit)
{
    s_stats[id].value |= 1 << bit;
    updateStat(id);
}

void AchievementManager::recordShopCarRental(int bit) { updateMaskStat(38, bit); }
void AchievementManager::recordShopWeapon(int bit) { updateMaskStat(37, bit); }
void AchievementManager::recordBoatCollectible(const Item& item) { updateMaskStat(48, item.getId()); }
void AchievementManager::recordCarCollectible(const Item& item) { updateMaskStat(47, item.getId()); }

void AchievementManager::recordWeapon(int weapon, bool lost)
{
    if (!lost)
        s_stats[STAT_WEAPONS].value |= 1 << weapon;
    else
        s_stats[STAT_WEAPONS].value &= ~(1 << weapon);
    updateStat(STAT_WEAPONS);
}

void AchievementManager::recordWantedLevel(int level)
{
    s_stats[STAT_WANTED_LEVEL].value = level;
    updateStat(STAT_WANTED_LEVEL);
}

void AchievementManager::recordAllCar(int car)
{
    if (car != -1) {
        s_stats[STAT_ALL_CARS].value |= 1 << car;
        updateStat(STAT_ALL_CARS);
    }
}

void AchievementManager::clearStat(int id)
{
    s_stats[id].value = 0;
    updateStat(id);
}

void AchievementManager::clearDeliverySideMission() { clearStat(44); }
void AchievementManager::clearAmbulanceSideMission() { clearStat(43); }
void AchievementManager::clearTaxiSideMission() { clearStat(42); }

void AchievementManager::incrementStat(int id, int amount)
{
    s_stats[id].value += amount;
    updateStat(id);
}

void AchievementManager::recordMissionEnded()
{
    incrementStat(STAT_MISSIONS, 1);
    updateProgressStat();
}

void AchievementManager::recordDeliverySideMission() { incrementStat(44, 1); }
void AchievementManager::recordAmbulanceSideMission() { incrementStat(43, 1); }
void AchievementManager::recordTaxiSideMission() { incrementStat(42, 1); }

void AchievementManager::recordEndChapter(int chapter)
{
    if (chapter == 0)
        incrementStat(49, 1);
    else if (chapter == 1)
        incrementStat(50, 1);
    else if (chapter == 2)
        incrementStat(51, 1);
    else if (chapter == 3)
        incrementStat(52, 1);
    else if (chapter == 4)
        incrementStat(53, 1);
}

void AchievementManager::recordRanOverPed() { incrementStat(19, 1); }

void AchievementManager::recordBadgesEscaped(int count)
{
    incrementStat(21, count);
}

void AchievementManager::recordNbArrests() { incrementStat(33, 1); }
void AchievementManager::recordCarStolen(int) { incrementStat(20, 1); }

void AchievementManager::recordRepair(int value)
{
    incrementStat(13, 1);
    setMaxStat(18, value);
}

void AchievementManager::recordDestroyedVehicle(const Vehicle& vehicle)
{
    incrementStat(STAT_DESTROYED_VEHICLES, 1);
    s_stats[STAT_DESTROYED_VEHICLES].getValue();
}

void AchievementManager::recordCashSpent(int amount) { incrementStat(11, amount); }

void AchievementManager::recordArmor(const Item& item)
{
    incrementStat(7, 1);
    updateMaskStat(40, item.getId());
}

void AchievementManager::recordHealthPack(const Item& item)
{
    incrementStat(6, 1);
    updateMaskStat(39, item.getId());
}

void AchievementManager::recordMissionCash(int amount)
{
    incrementStat(8, amount);
    incrementStat(9, amount);
}

void AchievementManager::recordDroppedCash(int amount)
{
    incrementStat(8, amount);
    incrementStat(10, amount);
}

void AchievementManager::recordTimeInCover(int amount) { incrementStat(32, amount); }
void AchievementManager::recordFallToDeath() { incrementStat(46, 1); }
void AchievementManager::recordDistanceByBoat() { incrementStat(28, 1); }
void AchievementManager::recordDistanceByChopper() { incrementStat(30, 1); }
void AchievementManager::recordDistanceByCarBike() { incrementStat(29, 1); }
void AchievementManager::recordDistanceOnFoot() { incrementStat(31, 1); }
void AchievementManager::recordNumPplBurntStat() { incrementStat(27, 1); }

void AchievementManager::recordDeath(Character& character)
{
    if (character.isCurrentPlayer()) {
        incrementStat(5, 1);
        return;
    }
    incrementStat(1, 1);
    switch (reinterpret_cast<CharacterDeathView&>(character).category) {
    case 0:
        break;
    case 1:
        incrementStat(2, 1);
        break;
    case 2:
        incrementStat(4, 1);
        break;
    default:
        incrementStat(3, 1);
        break;
    }
    switch (character.GetMetatype()) {
    case 91:
        incrementStat(24, 1);
        break;
    case 90:
    case 196:
        incrementStat(22, 1);
        break;
    case 190:
        incrementStat(23, 1);
        break;
    }
}

#define ACHIEVEMENTS_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\Achievements\\Achievements.cpp"

// Defined ahead of its retail place, so that GCC emits its strings after those of load.
char* AchievementManager::Stat::formatString(char* buffer) const
{
    switch (format) {
    case 0: case 1: {
        StringManager* strings = Application::GetInstance()->GetStringManager();
        strcpy(buffer, strings->formatAmount(getValue(), true, format == 1));
        break;
    }
    case 2:
        sprintf(buffer, "%i%", getValue() <= 0);
        break;
    case 3: {
        int total = getValue();
        int minutes = total / 60;
        int hours = minutes / 60;
        sprintf(buffer, "%02i:%02i:%02i", hours, minutes % 60, total % 60);
        break;
    }
    }
    return buffer;
}

void AchievementManager::load(const char* name)
{
    ResStream resource(name, 1);
    DataStream stream(resource, DataStream::BigEndian);
    s_ruleCount = stream.ReadInt();
    s_rules = new (ACHIEVEMENTS_SOURCE, 84, 2) AchievementRule[s_ruleCount];
    for (int i = 0; i < s_ruleCount; ++i)
        reinterpret_cast<Structs::AchievementRule*>(&s_rules[i])->Read(stream);
    s_achievementCount = stream.ReadInt();
    s_achievements = new (ACHIEVEMENTS_SOURCE, 92, 2) Achievement[s_achievementCount];
    for (int i = 0; i < s_achievementCount; ++i)
        reinterpret_cast<Structs::Achievement*>(&s_achievements[i])->Read(stream);
    s_statCount = stream.ReadInt();
    s_stats = new (ACHIEVEMENTS_SOURCE, 100, 2) Stat[s_statCount];
    for (int i = 0; i < s_statCount; ++i)
        reinterpret_cast<Structs::Stat*>(&s_stats[i])->Read(stream);
}

static inline void* copyTrivial(const void* first, const void* last, void* result)
{
    unsigned int bytes = static_cast<const char*>(last) - static_cast<const char*>(first);
    if (__builtin_expect(bytes != 0, 0))
        return static_cast<char*>(memmove(result, first, bytes)) + bytes;
    return result;
}

template <class T> inline const T& maxOf(const T& a, const T& b)
{
    return a < b ? b : a;
}

// STLport vector<int, GameAllocator<int> >::_M_insert_overflow for trivially copyable elements.
// Every caller appends one element at the end, so GCC specialises it into a local IPA clone, as
// retail does (retail .clone.4 at 0x2cdbb5).
static void achievementIntVectorInsertOverflow(GameIntVector* vector, int* position, const int& value,
                                               unsigned int fillLength, bool atEnd)
{
    const unsigned int oldSize = vector->size();
    const unsigned int length = oldSize + maxOf(oldSize, fillLength);
    int* newStart = static_cast<int*>(CustomAlloc(length * sizeof(int)));
    int* newFinish = static_cast<int*>(copyTrivial(vector->start, position, newStart));
    for (unsigned int n = fillLength; n > 0; --n, ++newFinish)
        *newFinish = value;
    if (!atEnd)
        newFinish = static_cast<int*>(copyTrivial(position, vector->finish, newFinish));
    CustomFree(vector->start, 0);
    vector->start = newStart;
    vector->finish = newFinish;
    vector->endOfStorage = newStart + length;
}

// The helper has to be a template: its instances are compiled at the end of the file, which places clear
// behind the static initializer and keeps the array pointer apart from the loop pointer.
template <class T> inline void SafeDeleteArray(T*& pointer)
{
    delete[] pointer;
    pointer = 0;
}

void AchievementManager::clear()
{
    SafeDeleteArray(s_stats);
    SafeDeleteArray(s_rules);
    SafeDeleteArray(s_achievements);
}

void AchievementManager::init()
{
    for (int i = 0; i < s_ruleCount; ++i) {
        Stat& stat = s_stats[s_rules[i].statId];
        const int id = i;
        stat.rules.push_back(id);
    }
    for (int i = 0; i < s_achievementCount; ++i) {
        Achievement& achievement = s_achievements[i];
        achievement.number = i + 1;
        for (int j = 0; j < achievement.ruleCount; ++j) {
            AchievementRule& rule = s_rules[achievement.rules[j]];
            const int id = i;
            rule.achievements.push_back(id);
        }
    }
    s_stats[36].value |= 0x5aa3;
    updateStat(36);
}

int AchievementManager::s_statCount;
int AchievementManager::s_ruleCount;
int AchievementManager::s_achievementCount;
AchievementManager::Stat* AchievementManager::s_stats;
AchievementManager::AchievementRule* AchievementManager::s_rules;
AchievementManager::Achievement* AchievementManager::s_achievements;
CompletedList AchievementManager::s_completedAchievements;
AchievementManager* AchievementManager::s_achievementManager = AchievementManager::setup();
