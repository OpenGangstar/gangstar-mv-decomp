// AmbulanceSideMission.cpp: one source for the retail translation unit
// AmbulanceSideMission.cpp (STT_FILE #5985), verified in got-tools-v3.7 per-TU mode
// (miami_tu_v1). It merges the former unit AmbulanceSideMissionBegin.cpp and the
// AmbulanceSideMission parts of MissionTrivial.cpp and SideMissionCleanup.cpp, plus the
// exact constructors and destructors by Claude pool worker legacy-a
// (SideMissionLifecycle.cpp), on one class view. Functions appear in retail address
// order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/SideMission.cpp and AmbulanceSideMission.cpp; see
// src/game/world/WCH-LICENSE.txt. begin, the extra Miami field clears and the
// structors are reconstructed from Miami retail assembly. Partial Miami ABI views only;
// field names are provisional.
//
// SideMission's virtual order is read from retail _ZTV11SideMission (all pure) and
// _ZTV20AmbulanceSideMission. Retail side-mission destructors are not virtual.
// AmbulanceSideMission's key function is begin, so its vtable is emitted here (an
// uncredited extra). The checkpoint vector follows
// the STLport layout: an allocator proxy holds the end-of-storage pointer, and
// deallocation goes through the out-of-line std::allocator member.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d() {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
}
}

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

using glitch::core::vector3d;

class LevelObject {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16(); virtual void slot17();
    virtual void slot18(); virtual void slot19(); virtual void slot20();
    virtual void slot21(); virtual void slot22();
    virtual vector3d<float> getPosition() const;                // +92
};

class Checkpoint : public LevelObject {
public:
    virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void slot27(); virtual void slot28(); virtual void slot29();
    virtual void slot30(); virtual void slot31(); virtual void slot32();
    virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38();
    virtual void slot39(); virtual void slot40(); virtual void slot41();
    virtual void slot42();
    virtual void hide();                                        // +172
};

class Character : public LevelObject {
public:
    virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void slot27(); virtual void slot28(); virtual void slot29();
    virtual void slot30(); virtual void slot31(); virtual void slot32();
    virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38();
    virtual void slot39(); virtual void slot40();
    virtual void makeInvulnerable();                            // +164
    virtual void slot42(); virtual void slot43(); virtual void slot44();
    virtual void slot45(); virtual void slot46(); virtual void slot47();
    virtual void slot48(); virtual void slot49(); virtual void slot50();
    virtual void slot51(); virtual void slot52(); virtual void slot53();
    virtual void slot54(); virtual void slot55(); virtual void slot56();
    virtual void slot57(); virtual void slot58(); virtual void slot59();
    virtual void slot60(); virtual void slot61(); virtual void slot62();
    virtual void slot63(); virtual void slot64(); virtual void slot65();
    virtual void slot66(); virtual void slot67(); virtual void slot68();
    virtual void slot69(); virtual void slot70(); virtual void slot71();
    virtual void slot72(); virtual void slot73(); virtual void slot74();
    virtual void slot75(); virtual void slot76(); virtual void slot77();
    virtual void slot78(); virtual void slot79(); virtual void slot80();
    virtual void slot81(); virtual void slot82(); virtual void slot83();
    virtual void slot84(); virtual void slot85(); virtual void slot86();
    virtual void slot87(); virtual void slot88(); virtual void slot89();
    virtual void slot90(); virtual void slot91(); virtual void slot92();
    virtual void slot93(); virtual void slot94(); virtual void slot95();
    virtual void slot96(); virtual void slot97();
    virtual void setAnimation(int animation, float speed, int start, int blend,
        int priority, int flags);                               // +392

    void shutDown(bool shut);
};

class NPC : public Character {
};

class Vehicle {
public:
    void mobilize();
    void immobilize();

    // Set by immobilize, cleared by mobilize.
    bool isImmobilized() const { return immobilized; }

private:
    unsigned char unknown0[0x3fb];
    bool immobilized;                                           // +0x3fb
};

class Player {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16();
    virtual Vehicle* getVehicle();                              // +68

    static Player* s_player;
};

class Script {
public:
    enum eType {};
    void run();
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    Script* getScript(int id, Script::eType type) const;
};

class GS3DStuff {
public:
    static void forceDespawn(LevelObject* object);
};

class PhysicAttributes {
public:
    static unsigned short MATERIAL_TYPE_SIDEWALK;
};

namespace std {

template<class T> class allocator {
public:
    void deallocate(T* pointer, unsigned int count);
};

namespace priv {

template<class T, class Alloc> struct _STLP_alloc_proxy : public Alloc {
    T _M_data;
};

} // namespace priv

template<class T, class Alloc = allocator<T> > class vector {
public:
    vector() : _M_start(0), _M_finish(0) { _M_end_of_storage._M_data = 0; }
    ~vector()
    {
        if (_M_start)
            _M_end_of_storage.deallocate(_M_start, _M_end_of_storage._M_data - _M_start);
    }
    unsigned int size() const { return _M_finish - _M_start; }
    T& operator[](unsigned int index) { return _M_start[index]; }
    void clear()
    {
        if (_M_start != _M_finish)
            _M_finish = _M_start;
    }

    T* _M_start;
    T* _M_finish;
    priv::_STLP_alloc_proxy<T*, Alloc> _M_end_of_storage;
};

} // namespace std

typedef std::vector<Checkpoint*> CheckpointVector;

class SideMission {
public:
    SideMission()
        : unknown04(0), level(0), unknown0c(0), timer(0.0f), unknown14(0), npc(0), active(false)
    {
    }
    // Declared without a body (retail slot is pure): SideMission's key function is
    // undefined here, so its WEAK vtable stays with its retail owner.
    virtual void begin(vector3d<float> origin, int newLevel, int& time, float& money);
    virtual bool pickUp(vector3d<float> position, int& time, float& money, int) = 0;
    virtual bool dropOff(vector3d<float> position, int) = 0;
    virtual void end() = 0;
    virtual void clean() = 0;
    virtual int getMoneyReward() = 0;
    virtual int getGoalMessage() = 0;
    virtual int getStartMessage() = 0;
    virtual int getEndMessage() = 0;
    virtual int getObj1Message() = 0;
    virtual int getObj2Message() = 0;

    void init();
    static void getRange(float& minDistance, float& maxDistance, int level, int range1,
        int range2, int range3, int range4);
    void addNPC(int type, int model, vector3d<float> position, unsigned short zone,
        unsigned short node);
    static Checkpoint* addCheckpoint(int metatype, vector3d<float> origin, float minDistance,
        float maxDistance, unsigned short zone, unsigned short& node);
    static void removeCheckpoint(Checkpoint*& checkpoint);
    static LevelObject* enableCheckpoints(CheckpointVector& checkpoints,
        vector3d<float> position);
    static void disableCheckpoints(CheckpointVector& checkpoints);
    static bool isInCheckpointRange(vector3d<float> position, Checkpoint* checkpoint);
    static bool isInCheckpointsRange(vector3d<float> position, CheckpointVector& checkpoints);
    static void getCheckpoints(int type, CheckpointVector& checkpoints);
    static int calculateTime(vector3d<float> from, vector3d<float> to, int speed, int level);
    static float calculateMoney(vector3d<float> from, vector3d<float> to, int rate, int level);

protected:
    int unknown04;
    int level;        // +0x08
    int unknown0c;
    float timer;      // +0x10
    int unknown14;
    NPC* npc;         // +0x18
    bool active;      // +0x1c
};

class AmbulanceSideMission : public SideMission {
public:
    AmbulanceSideMission();
    ~AmbulanceSideMission();
    virtual void begin(vector3d<float> origin, int newLevel, int& time, float& money);
    virtual bool pickUp(vector3d<float> position, int& time, float& money, int);
    virtual bool dropOff(vector3d<float> position, int);
    virtual void end();
    virtual void clean();
    virtual int getMoneyReward();
    virtual int getGoalMessage();
    virtual int getStartMessage();
    virtual int getEndMessage();
    virtual int getObj1Message();
    virtual int getObj2Message();

private:
    Checkpoint* checkpoint;             // +0x20
    CheckpointVector hospitals;         // +0x24
    int pickUpTime;                     // +0x30, counts down while the patient gets in or out
    bool pickedUp;                      // +0x34
    bool delivered;                     // +0x35, set in the range of a hospital
};

void AmbulanceSideMission::end()
{
}

int AmbulanceSideMission::getMoneyReward()
{
    return 2000;
}

int AmbulanceSideMission::getGoalMessage()
{
    return 0x3131;
}

int AmbulanceSideMission::getStartMessage()
{
    return 0x3130;
}

int AmbulanceSideMission::getEndMessage()
{
    return 0x313a;
}

int AmbulanceSideMission::getObj1Message()
{
    return 0x3132;
}

int AmbulanceSideMission::getObj2Message()
{
    return 0x3133;
}

void AmbulanceSideMission::clean()
{
    removeCheckpoint(checkpoint);
    disableCheckpoints(hospitals);
    pickUpTime = 0;
}

// Stops the vehicle at a hospital, runs the exit script halfway through the timer, and then
// lets the vehicle go. Returns true when that is done.
bool AmbulanceSideMission::dropOff(vector3d<float> position, int elapsed)
{
    if (!delivered) {
        for (int i = 0; i < hospitals.size(); ++i) {
            if (hospitals[i] && isInCheckpointRange(position, hospitals[i]))
                delivered = true;
        }
    }
    bool done = false;
    if (delivered) {
        if (!Player::s_player->getVehicle()->isImmobilized()) {
            ScriptManager::getInstance()->getScript(79, (Script::eType)0)->run();
            Player::s_player->getVehicle()->immobilize();
            pickUpTime = 600;
            if (isInCheckpointsRange(position, hospitals))
                disableCheckpoints(hospitals);
            return false;
        }
        pickUpTime -= elapsed;
        if (pickUpTime <= 300) {
            if (pickedUp) {
                pickedUp = false;
                ScriptManager::getInstance()->getScript(78, (Script::eType)0)->run();
                return false;
            }
            done = pickUpTime <= 0;
            if (done) {
                delivered = false;
                Player::s_player->getVehicle()->mobilize();
            }
        }
    }
    return done;
}

// Stops the vehicle at the patient, sends the player to the nearest hospital, and once the
// patient is in, lets the vehicle go. Returns true when that is done.
bool AmbulanceSideMission::pickUp(vector3d<float> position, int& time, float& money, int elapsed)
{
    pickedUp = true;
    if (checkpoint && !isInCheckpointRange(position, checkpoint)) {
        if (checkpoint && pickUpTime <= 0)
            return false;
    }
    if (!Player::s_player->getVehicle()->isImmobilized()) {
        ScriptManager::getInstance()->getScript(79, (Script::eType)0)->run();
        Player::s_player->getVehicle()->immobilize();
        pickUpTime = 300;
        removeCheckpoint(checkpoint);
        LevelObject* hospital = enableCheckpoints(hospitals, position);
        int travelTime = calculateTime(position, hospital->getPosition(), 80, level);
        float reward = calculateMoney(position, hospital->getPosition(), 75, level);
        time += travelTime;
        money += reward;
        return false;
    }
    pickUpTime -= elapsed;
    // Tested and returned: with two uses GCC does not fold the comparison into the branch
    // before it predicts it.
    bool done = pickUpTime <= 0;
    if (done) {
        ScriptManager::getInstance()->getScript(78, (Script::eType)0)->run();
        Player::s_player->getVehicle()->mobilize();
        GS3DStuff::forceDespawn(npc);
    }
    return done;
}

void AmbulanceSideMission::begin(vector3d<float> origin, int newLevel, int& time, float& money)
{
    level = newLevel;
    float minDistance;
    float maxDistance;
    getRange(minDistance, maxDistance, newLevel, 300, 400, 600, 700);
    unsigned short node;
    checkpoint = addCheckpoint(47, origin, minDistance, maxDistance,
        PhysicAttributes::MATERIAL_TYPE_SIDEWALK, node);
    addNPC(-1, -1, checkpoint->getPosition(), PhysicAttributes::MATERIAL_TYPE_SIDEWALK, node);
    npc->makeInvulnerable();
    npc->shutDown(true);
    npc->setAnimation(73, 1.0f, 0, 6, 125, 0);
    int travelTime = calculateTime(origin, checkpoint->getPosition(), level == 1 ? 150 : 80,
        level);
    float reward = calculateMoney(origin, checkpoint->getPosition(), 75, level);
    time += travelTime;
    money = reward;
}

AmbulanceSideMission::~AmbulanceSideMission()
{
    hospitals.clear();
}

AmbulanceSideMission::AmbulanceSideMission()
{
    init();
    checkpoint = 0;
    getCheckpoints(45, hospitals);
    pickedUp = false;
    pickUpTime = 0;
    delivered = false;
    active = false;
}
