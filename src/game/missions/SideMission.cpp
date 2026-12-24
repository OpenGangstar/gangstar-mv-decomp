// SideMission.cpp: one source for the retail translation unit SideMission.cpp
// (STT_FILE #6062), verified in miami_tu_v1. It merges the bodies of the former
// per-function units (SideMissionMembers.cpp, SideMissionStop.cpp,
// SideMissionSpawn.cpp, SideMissionMoneyRange.cpp, SideMissionCalculateTime.cpp and
// the SideMission parts of MissionTrivial.cpp and MissionForwarders.cpp) and pool
// work from SideMissionLifecycle.cpp, SideMissionEnableCheckpoints.cpp and
// StateMachineTransitions.cpp on one class view. Functions appear in retail address
// order. getCheckpoints inlines STLport's
// vector push_back; the vector view follows STLport 5.1's trivial-copy overflow path.
// No SideMission virtual is defined here, so its vtable stays external, as in retail.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/SideMission.cpp and src/StateMachine/StateMachine.h. MIT notice
// retained in src/game/world/WCH-LICENSE.txt. Miami differences are reconstructed
// from Miami retail assembly: checkpoints are held in a std::vector, init() clears a
// byte at +28, and isInCheckpointsRange has no WCH counterpart. LevelObject slot
// order follows the retail _ZTV6Rocket; unobserved Character slots are placeholders.
// Field names are provisional.

extern "C" double sqrt(double);
extern "C" int sprintf(char*, const char*, ...);

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
    T getLength() const { return (T)sqrt((double)(X * X + Y * Y + Z * Z)); }
    T getDistanceFrom(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLength();
    }

    T X, Y, Z;
};
class quaternion;
}  // namespace core
namespace scene { class ISceneNode; }
namespace video { class IVideoDriver; }
}  // namespace glitch

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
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

typedef glitch::core::vector3d<float> Vector3;

namespace std {

typedef unsigned int size_t;

extern "C" void* memmove(void* destination, const void* source, size_t count);

template<class T> class allocator {
public:
    T* allocate(size_t count, size_t& allocated);
    void deallocate(T* pointer, size_t count);
};

namespace priv {

// STLport 5.1: the allocator proxy holds the end-of-storage pointer.
template<class T, class Alloc> struct _STLP_alloc_proxy : public Alloc {
    T _M_data;
};

template<class T> inline T* __ucopy_trivial(const T* first, const T* last, T* result)
{
    const size_t count = reinterpret_cast<const char*>(last) - reinterpret_cast<const char*>(first);
    return count == 0 ? result
        : reinterpret_cast<T*>(static_cast<char*>(memmove(result, first, count)) + count);
}

}  // namespace priv

template<class T> inline const T& (max)(const T& a, const T& b) { return a < b ? b : a; }

template<class T, class Alloc> class vector {
public:
    unsigned int size() const { return static_cast<unsigned int>(_M_finish - _M_start); }
    T& operator[](unsigned int index) { return _M_start[index]; }

    void push_back(const T& value)
    {
        if (_M_finish != _M_end_of_storage._M_data) {
            *_M_finish = value;
            ++_M_finish;
        } else {
            _M_insert_overflow(_M_finish, value, 1);
        }
    }

    T* _M_start;
    T* _M_finish;
    priv::_STLP_alloc_proxy<T*, Alloc> _M_end_of_storage;

private:
    // The at-end form of STLport's trivial-copy overflow path.
    void _M_insert_overflow(T* position, const T& value, size_t fillLength)
    {
        const size_t oldSize = size();
        size_t length = oldSize + (max)(oldSize, fillLength);
        T* newStart = _M_end_of_storage.allocate(length, length);
        T* newFinish = priv::__ucopy_trivial(_M_start, position, newStart);
        for (; fillLength > 0; --fillLength, ++newFinish)
            *newFinish = value;
        _M_end_of_storage.deallocate(_M_start, _M_end_of_storage._M_data - _M_start);
        _M_set(newStart, newFinish, newStart + length);
    }

    void _M_set(T* start, T* finish, T* endOfStorage)
    {
        _M_start = start;
        _M_finish = finish;
        _M_end_of_storage._M_data = endOfStorage;
    }
};

}  // namespace std

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vector3 getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vector3 GetPosition() const;                     // +92
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3&);                // +108
    virtual void SetRotation(const Vector3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void enable();                                   // +168
    virtual void disable();                                  // +172
    virtual void init();
    virtual void clean();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void playSFX(int);

    int GetMetatype();
    int getObjectType() const { return typeId; }

    static signed char s_type[];

    unsigned short flags;           // +4
    unsigned char unobserved6[0xc - 0x6];
    LevelObject* next;              // +12
    unsigned char unobserved10[0x24 - 0x10];
    unsigned char typeId;           // +36
    unsigned char unobserved25[0x2c - 0x25];
};

class Checkpoint : public LevelObject {
public:
    int getRadius() const { return radius; }

private:
    unsigned char unobserved2c[76 - 0x2c];
    int radius;                     // +76
};

class CharacterAnimator {
public:
    bool isCurrentAnimation(int animation, bool exact) const;
};

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();

class Character : public LevelObject {
public:
    UNOBSERVED_SLOT(52) UNOBSERVED_SLOT(53) UNOBSERVED_SLOT(54) UNOBSERVED_SLOT(55)
    UNOBSERVED_SLOT(56) UNOBSERVED_SLOT(57) UNOBSERVED_SLOT(58) UNOBSERVED_SLOT(59)
    UNOBSERVED_SLOT(60)
    virtual void stopAnimation(int layer, int blend);           // +244
    UNOBSERVED_SLOT(62) UNOBSERVED_SLOT(63) UNOBSERVED_SLOT(64) UNOBSERVED_SLOT(65)
    UNOBSERVED_SLOT(66) UNOBSERVED_SLOT(67) UNOBSERVED_SLOT(68) UNOBSERVED_SLOT(69)
    UNOBSERVED_SLOT(70) UNOBSERVED_SLOT(71) UNOBSERVED_SLOT(72) UNOBSERVED_SLOT(73)
    UNOBSERVED_SLOT(74) UNOBSERVED_SLOT(75) UNOBSERVED_SLOT(76) UNOBSERVED_SLOT(77)
    UNOBSERVED_SLOT(78) UNOBSERVED_SLOT(79) UNOBSERVED_SLOT(80) UNOBSERVED_SLOT(81)
    UNOBSERVED_SLOT(82) UNOBSERVED_SLOT(83) UNOBSERVED_SLOT(84) UNOBSERVED_SLOT(85)
    UNOBSERVED_SLOT(86) UNOBSERVED_SLOT(87) UNOBSERVED_SLOT(88) UNOBSERVED_SLOT(89)
    UNOBSERVED_SLOT(90) UNOBSERVED_SLOT(91) UNOBSERVED_SLOT(92) UNOBSERVED_SLOT(93)
    UNOBSERVED_SLOT(94) UNOBSERVED_SLOT(95) UNOBSERVED_SLOT(96)
    virtual void playAnimation(int animation, float speed, int start, int blend,
        int priority, int flags);                               // +388

    void goToIdle();
    void turnToward(const Vector3& position, bool instant);

    CharacterAnimator animator;     // +44
};

#undef UNOBSERVED_SLOT

class NPC : public Character {
};

class GameObjectManager {
public:
    virtual void unobservedSlot0();
    virtual void unobservedSlot1();
    virtual void Remove(LevelObject* object);                   // +8
    virtual void RemoveAndDestroy(LevelObject* object);         // +12

    LevelObject* GetFirst(int layer);
    void Add(LevelObject* object, int layer);
    LevelObject* CreateGameObjectFromMetatype(int metatype);
    NPC* spawnNPC(int type, int model, Vector3 position, unsigned short zone,
        unsigned short node);
    static GameObjectManager* s_gom;
};

class PhysicAttributes {
public:
    static Vector3 GetRandomDestination(unsigned short zone, unsigned short& node,
        const Vector3& origin, float minDistance, float maxDistance);
};

class MenuManager {
public:
    enum eText {};
    static MenuManager* getInstance();
    void setText(eText text, const char* string, int* values);
};

class Message {
public:
    void setMessage(int text, int duration, MenuManager::eText type);
    void setMessage(const char* text, int duration);
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool shown, bool blink);

    unsigned char unknown0[0xc4];
    Message* missionMessage;        // +196
    Message* headingMessage;        // +200
    static CHudManager* s_hudManager;
};

class Script;

class Player;

// The parts of Player's two virtual tables that update() calls, as explicit slots.
struct PlayerSlots {
    void (*unobserved0[17])();
    LevelObject* (*getVehicle)(const Player* player);           // +68
};

struct PlayerCharacter;

struct PlayerCharacterSlots {
    void (*unobserved0[23])();
    Vector3 (*GetPosition)(const PlayerCharacter* character);   // +92
};

struct PlayerCharacter {
    const PlayerCharacterSlots* slots;
};

class Player {
public:
    enum eContext { AnyContext = -1 };

    const PlayerSlots* slots;
    PlayerCharacter character;      // +4, the Character base of the player
    static Player* s_player;
};

class StringManager {
public:
    const char* getString(int id) const;
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179e0];
    StringManager* strings;         // +0x179e0
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void freezeRunningScripts(const Script* except, Player::eContext context, int id);
    void unlockFrozenScripts();
};

class AchievementManager {
public:
    void clearTaxiSideMission();
    void clearDeliverySideMission();
    void clearAmbulanceSideMission();
    void recordTaxiSideMission();
    void recordDeliverySideMission();
    void recordAmbulanceSideMission();
    static AchievementManager* s_achievementManager;
};

#define STATE_MACHINE_HEADER "..\\..\\..\\project_vs2008/..\\sources/StateMachine/StateMachine.h"

class StateBase {
};

class StateMachine {
public:
    static StateMachine* getInstance();
    template<class T> T* pushState();
    void _pushState(StateBase* state);
};

template<class T> T* StateMachine::pushState()
{
    T* state = new (STATE_MACHINE_HEADER, 93, 1) T();
    _pushState(state);
    return state;
}

class GSFade : public StateBase {
public:
    GSFade();

private:
    unsigned char storage[20];
};

typedef std::vector<Checkpoint*, std::allocator<Checkpoint*> > CheckpointVector;

class SideMission;

class SideMissionManager {
public:
    static SideMission* s_taxiSideMission;
    static SideMission* s_deliverySideMission;
    static SideMission* s_ambulanceSideMission;
};

class SideMission {
public:
    virtual void begin(Vector3 position, int level, int& timer, float& reward);
    virtual bool pickUp(Vector3 position, int& timer, float& reward, int elapsed);
    virtual bool dropOff(Vector3 position, int elapsed);
    virtual void unobservedSlot3();
    virtual void reset();                                       // +16
    virtual int getMoneyReward();
    virtual int getGoalMessage();
    virtual int getStartMessage();
    virtual int getEndMessage();
    virtual int getObj1Message();
    virtual int getObj2Message();                               // +40

    static void getRange(float& minimum, float& maximum, int level,
                         int baseMin, int baseMax, int finalMin, int finalMax);
    void removeNPC();
    void init();
    bool inProgress();
    int getTimer();
    bool finished();
    int getReward();
    void fadeInFadeOut();
    void stop(bool failed);
    void updateTimer(int elapsed);
    void update(int elapsed);
    void start();
    void addNPC(int type, int model, Vector3 position, unsigned short zone,
        unsigned short node);
    static void getCheckpoints(int metatype, CheckpointVector& checkpoints);
    static void disableCheckpoints(CheckpointVector& checkpoints);
    static Checkpoint* enableCheckpoints(CheckpointVector& checkpoints, Vector3 position);
    static void removeCheckpoint(Checkpoint*& checkpoint);
    static LevelObject* addCheckpoint(int metatype, Vector3 origin, float minDistance,
        float maxDistance, unsigned short zone, unsigned short& node);
    static bool isInCheckpointRange(Vector3 position, Checkpoint* checkpoint);
    static bool isInCheckpointsRange(Vector3 position, CheckpointVector& checkpoints);
    static float calculateMoney(Vector3 from, Vector3 to, int baseRate, int multiplier);
    static int calculateTime(Vector3 from, Vector3 to, int timePerKilometer, int level);

protected:
    int activeState;                // +4
    int difficulty;                 // +8
    int timer;                      // +12
    float reward;                   // +16
    int stopReason;                 // +20
    Character* npc;                 // +24
    bool unknown28;                 // +28
};

void SideMission::getRange(float& minimum, float& maximum, int level,
                           int baseMin, int baseMax, int finalMin, int finalMax)
{
    minimum = (baseMin + level * ((finalMin - baseMin) / 10)) * 100;
    maximum = (baseMax + level * ((finalMax - baseMax) / 10)) * 100;
}

void SideMission::removeNPC()
{
    GameObjectManager::s_gom->RemoveAndDestroy(npc);
    npc = 0;
}

void SideMission::init()
{
    activeState = 0;
    difficulty = 1;
    timer = -9999;
    reward = 0.0f;
    stopReason = 0;
    npc = 0;
    unknown28 = false;
}

bool SideMission::inProgress()
{
    return activeState != 0;
}

int SideMission::getTimer()
{
    return timer;
}

bool SideMission::finished()
{
    return stopReason == 1 || stopReason == 2;
}

int SideMission::getReward()
{
    return static_cast<int>(reward);
}

void SideMission::fadeInFadeOut()
{
    StateMachine::getInstance()->pushState<GSFade>();
}

void SideMission::stop(bool failed)
{
    if (!inProgress())
        return;
    if (failed)
        CHudManager::s_hudManager->missionMessage->setMessage(0x3058, 3000,
            (MenuManager::eText)9);
    ScriptManager::getInstance()->unlockFrozenScripts();
    if (npc) {
        npc->flags |= 0x80;
        GameObjectManager::s_gom->Remove(npc);
        GameObjectManager::s_gom->Add(npc, 0);
        if (npc->animator.isCurrentAnimation(217, true)) {
            npc->playAnimation(-1, 1.0f, 0, 6, 125, 0);
            npc->stopAnimation(0, 1);
        } else {
            npc->goToIdle();
        }
    }
    reward = 0;
    timer = -9999;
    activeState = 0;
    reset();
    if (this == SideMissionManager::s_taxiSideMission)
        AchievementManager::s_achievementManager->clearTaxiSideMission();
    else if (this == SideMissionManager::s_deliverySideMission)
        AchievementManager::s_achievementManager->clearDeliverySideMission();
    else if (this == SideMissionManager::s_ambulanceSideMission)
        AchievementManager::s_achievementManager->clearAmbulanceSideMission();
    MenuManager::getInstance()->setText((MenuManager::eText)16, 0, 0);
}

void SideMission::updateTimer(int elapsed)
{
    if (timer != -9999) {
        timer -= elapsed;
        if (timer <= 0) {
            stopReason = 2;
            stop(true);
        }
    }
}

static const char sideMissionGoalFormat[] __attribute__((section(".rodata._ZL21sideMissionGoalFormat"))) =
    "%s %i/%i";

void SideMission::update(int elapsed)
{
    updateTimer(elapsed);
    Player* player = Player::s_player;
    LevelObject* vehicle = player->slots->getVehicle(player);

    if (npc && unknown28) {
        PlayerCharacter* actor = &player->character;
        // Both positions are temporaries, as in NPC::requestToken: named copies change the schedule.
        if (actor->slots->GetPosition(actor).getDistanceFrom(npc->GetPosition()) < 5000.0f) {
            Character* rider = npc;
            rider->turnToward(actor->slots->GetPosition(actor), false);
        }
    }
    if (!vehicle)
        return;

    const Vector3 position = vehicle->GetPosition();
    switch (activeState) {
    case 1: {
        char label[32];
        StringManager* strings = Application::GetInstance()->strings;
        const char* goal = strings->getString(getGoalMessage());
        sprintf(label, sideMissionGoalFormat, goal, difficulty, 10);
        CHudManager* hud = CHudManager::s_hudManager;
        hud->headingMessage->setMessage(label, 3000);
        const int message = getObj1Message();
        hud->missionMessage->setMessage(message, 3000, (MenuManager::eText)9);

        if (reward > 0.0f)
            reward = 0.0f;
        else
            timer = 0;
        begin(position, difficulty, timer, reward);
        activeState = 2;
        break;
    }
    case 2:
        if (pickUp(position, timer, reward, elapsed))
            activeState = 3;
        break;
    case 3: {
        CHudManager* hud = CHudManager::s_hudManager;
        const int message = getObj2Message();
        hud->missionMessage->setMessage(message, 3000, (MenuManager::eText)9);
        activeState = 4;
        break;
    }
    case 4:
        if (dropOff(position, elapsed))
            activeState = 5;
        break;
    case 5:
        activeState = 6;
        break;
    case 6:
        ++difficulty;
        if (this == SideMissionManager::s_taxiSideMission)
            AchievementManager::s_achievementManager->recordTaxiSideMission();
        else if (this == SideMissionManager::s_deliverySideMission)
            AchievementManager::s_achievementManager->recordDeliverySideMission();
        else if (this == SideMissionManager::s_ambulanceSideMission)
            AchievementManager::s_achievementManager->recordAmbulanceSideMission();

        if (difficulty > 10) {
            reward += getMoneyReward();
            CHudManager* hud = CHudManager::s_hudManager;
            hud->headingMessage->setMessage(0x3053, 3000, (MenuManager::eText)11);
            const int message = getEndMessage();
            hud->missionMessage->setMessage(message, 3000, (MenuManager::eText)9);
            stopReason = 1;
            ScriptManager::getInstance()->unlockFrozenScripts();
        }
        activeState = 0;
        break;
    }
}

void SideMission::start()
{
    stopReason = 0;
    activeState = 1;
    ScriptManager::getInstance()->freezeRunningScripts(0, Player::AnyContext, -1);
}

void SideMission::addNPC(int type, int model, Vector3 position, unsigned short zone,
    unsigned short node)
{
    npc = GameObjectManager::s_gom->spawnNPC(type, model, position, zone, node);
    npc->flags &= ~0x80;
}

void SideMission::disableCheckpoints(CheckpointVector& checkpoints)
{
    for (int i = 0; static_cast<unsigned int>(i) < checkpoints.size(); ++i) {
        if (checkpoints[i]) {
            CHudManager::displayOnMinimap(checkpoints[i], false, true);
            checkpoints[i]->disable();
        }
    }
}

Checkpoint* SideMission::enableCheckpoints(CheckpointVector& checkpoints, Vector3 position)
{
    int i;
    int nearest = 0;
    float nearestDistance = position.getDistanceFromSQ(checkpoints[0]->GetPosition());
    checkpoints[0]->enable();
    CHudManager::displayOnMinimap(checkpoints[0], true, true);
    for (i = 0; i < checkpoints.size(); ++i) {
        checkpoints[i]->enable();
        CHudManager::displayOnMinimap(checkpoints[i], true, true);
        float distance = (position - checkpoints[i]->GetPosition()).getLengthSQ();
        if (nearestDistance > distance) {
            nearestDistance = distance;
            nearest = i;
        }
    }
    return checkpoints[nearest];
}

void SideMission::removeCheckpoint(Checkpoint*& checkpoint)
{
    if (checkpoint) {
        CHudManager::displayOnMinimap(checkpoint, false, true);
        checkpoint->disable();
        GameObjectManager::s_gom->RemoveAndDestroy(checkpoint);
    }
    checkpoint = 0;
}

LevelObject* SideMission::addCheckpoint(int metatype, Vector3 origin, float minDistance,
    float maxDistance, unsigned short zone, unsigned short& node)
{
    Vector3 position = PhysicAttributes::GetRandomDestination(zone, node, origin,
        minDistance, maxDistance);
    LevelObject* checkpoint = GameObjectManager::s_gom->CreateGameObjectFromMetatype(metatype);
    checkpoint->SetPosition(position);
    checkpoint->enable();
    CHudManager::displayOnMinimap(checkpoint, true, true);
    return checkpoint;
}

// s_type value 9 is the checkpoint class.
void SideMission::getCheckpoints(int metatype, CheckpointVector& checkpoints)
{
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(2); object; object = object->next) {
        if (LevelObject::s_type[object->getObjectType()] == 9 && object->GetMetatype() == metatype)
            checkpoints.push_back(static_cast<Checkpoint*>(object));
    }
}

bool SideMission::isInCheckpointRange(Vector3 position, Checkpoint* checkpoint)
{
    const Vector3 center = checkpoint->GetPosition();
    const float dx = position.X - center.X;
    const float dy = position.Y - center.Y;
    const float dz = position.Z - center.Z;
    const float distance = static_cast<float>(sqrt(static_cast<double>(dx * dx + dy * dy + dz * dz)));
    return static_cast<float>(checkpoint->getRadius()) >= distance;
}

bool SideMission::isInCheckpointsRange(Vector3 position, CheckpointVector& checkpoints)
{
    for (int i = 0; static_cast<unsigned int>(i) < checkpoints.size(); ++i) {
        if (isInCheckpointRange(position, checkpoints[i]))
            return true;
    }
    return false;
}

float SideMission::calculateMoney(Vector3 from, Vector3 to, int baseRate, int multiplier)
{
    const float dx = from.X - to.X;
    const float dy = from.Y - to.Y;
    const float dz = from.Z - to.Z;
    const float distance = static_cast<float>(sqrt(static_cast<double>(dx * dx + dy * dy + dz * dz)));
    return baseRate * (distance / 100000.0f) * multiplier;
}

int SideMission::calculateTime(Vector3 from, Vector3 to, int timePerKilometer, int level)
{
    const float dx = from.X - to.X;
    const float dy = from.Y - to.Y;
    const float dz = from.Z - to.Z;
    const float distance = static_cast<float>(sqrt(static_cast<double>(dx * dx + dy * dy + dz * dz))) / 100000.0f;
    const float time = timePerKilometer * distance;
    const float levelFactor = (level * -2.5f + 100.0f) * 0.01f;
    const int seconds = static_cast<int>(time * levelFactor);
    return seconds >= 30 ? seconds * 1000 : 30000;
}
