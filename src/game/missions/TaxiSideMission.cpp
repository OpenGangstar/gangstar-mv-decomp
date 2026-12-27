// Translation unit Game/SideMissions/TaxiSideMission.cpp
// (TaxiSideMission.cpp#6154), in retail address order.
// Reconstructed from Miami retail assembly; adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/{SideMission,TaxiSideMission}.cpp. See
// src/game/world/WCH-LICENSE.txt. Partial Miami ABI views only; field
// names are provisional and the placeholder virtual slots are unobserved.
//
// Retail side-mission destructors are not virtual, and retail has no
// deleting destructor for TaxiSideMission. The virtual order is read from
// retail _ZTV11SideMission (all pure) and _ZTV15TaxiSideMission; begin is the
// key function, so this file emits the vtable.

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

class Vehicle;

class LevelObject {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16(); virtual Vehicle* getVehicle();  // +68
    virtual void slot18(); virtual void slot19(); virtual void slot20();
    virtual void slot21(); virtual void slot22();
    virtual vector3d<float> getPosition() const;                // +92

    unsigned short flags;                                       // +4
};

class Vehicle {
public:
    void mobilize();
    void immobilize();

    unsigned char unknown0[0x3fb];
    bool passengerAboard;                                       // +1019
};

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();

class Checkpoint : public LevelObject {
public:
    UNOBSERVED_SLOT(24) UNOBSERVED_SLOT(25) UNOBSERVED_SLOT(26) UNOBSERVED_SLOT(27) UNOBSERVED_SLOT(28) UNOBSERVED_SLOT(29) UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31) UNOBSERVED_SLOT(32) UNOBSERVED_SLOT(33) UNOBSERVED_SLOT(34) UNOBSERVED_SLOT(35) UNOBSERVED_SLOT(36) UNOBSERVED_SLOT(37) UNOBSERVED_SLOT(38) UNOBSERVED_SLOT(39) UNOBSERVED_SLOT(40) UNOBSERVED_SLOT(41) UNOBSERVED_SLOT(42)
    virtual void hide(); // +172
};

#undef UNOBSERVED_SLOT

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
    virtual void setVehicle(Vehicle* vehicle);                  // +264
    virtual bool isBusy();                                      // +268
    virtual void slot68();
    virtual void slot69(); virtual void slot70(); virtual void slot71();
    virtual void slot72(); virtual void slot73(); virtual void slot74();
    virtual void slot75(); virtual void slot76(); virtual void slot77();
    virtual void slot78(); virtual void slot79(); virtual void slot80();
    virtual void slot81(); virtual void slot82(); virtual void slot83();
    virtual void slot84(); virtual void slot85(); virtual void slot86();
    virtual void setDriving(bool driving);                      // +348
    virtual void slot88(); virtual void slot89();
    virtual void slot90(); virtual void slot91(); virtual void slot92();
    virtual void slot93(); virtual void slot94(); virtual void slot95();
    virtual void slot96(); virtual void slot97();
    virtual void setAnimation(int animation, float speed, int start, int blend,
        int priority, int flags);                               // +392

    void shutDown(bool shut);
    void stopDriving();
    void initAsPassenger();
    bool hasStateFlags(unsigned int mask) const { return (stateFlags & mask) == mask; }

    unsigned char unknown6[0x4a0 - 0x6];
    bool driving;                                               // +1184
    unsigned char unknown4a1[0x584 - 0x4a1];
    unsigned int stateFlags;                                    // +1412
    unsigned char unknown588[0x670 - 0x588];
    int aiState;                                                // +1648
};

class NPC : public Character {
};

class Player : public LevelObject {
public:
    static Player* s_player;
};

struct PlayerDispatch {
    void* unknown0[17];
    Vehicle* (*getVehicle)(Player*);                            // +68
};

inline Vehicle* playerVehicle()
{
    Player* player = Player::s_player;
    return (*reinterpret_cast<const PlayerDispatch* const*>(player))->getVehicle(player);
}

class PhysicAttributes {
public:
    static unsigned short MATERIAL_TYPE_SIDEWALK;
};

class Script {
public:
    enum eType { TYPE_0 };
    void run();
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    Script* getScript(int id, Script::eType type) const;
};

class SideMission {
public:
    SideMission()
        : unknown04(0), level(0), unknown0c(0), timer(0.0f), unknown14(0), npc(0), active(false)
    {
    }
    virtual void begin(vector3d<float> origin, int newLevel, int& time, float& money) = 0;
    virtual bool pickUp(vector3d<float> position, int& time, float& money, int elapsed) = 0;
    virtual bool dropOff(vector3d<float> position, int elapsed) = 0;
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
    static bool isInCheckpointRange(vector3d<float> position, Checkpoint* checkpoint);
    static void removeCheckpoint(Checkpoint*& checkpoint);
    static int calculateTime(vector3d<float> from, vector3d<float> to, int speed, int level);
    static float calculateMoney(vector3d<float> from, vector3d<float> to, int rate, int level);

protected:
    int unknown04;
    int level;          // +0x08
    int unknown0c;
    float timer;        // +0x10
    int unknown14;
    NPC* npc;           // +0x18
    bool active;        // +0x1c
};

class TaxiSideMission : public SideMission {
public:
    TaxiSideMission();
    ~TaxiSideMission();

    virtual void begin(vector3d<float> origin, int newLevel, int& time, float& money);
    virtual bool pickUp(vector3d<float> position, int& time, float& money, int elapsed);
    virtual bool dropOff(vector3d<float> position, int elapsed);
    virtual void end();
    virtual void clean();
    virtual int getMoneyReward();
    virtual int getGoalMessage();
    virtual int getStartMessage();
    virtual int getEndMessage();
    virtual int getObj1Message();
    virtual int getObj2Message();

private:
    Checkpoint* checkpoint;  // +0x20
    int unknown24;           // +0x24
    bool pickedUp;           // +0x28
};

TaxiSideMission::~TaxiSideMission()
{
}

void TaxiSideMission::end()
{
}

int TaxiSideMission::getMoneyReward()
{
    return 3000;
}

int TaxiSideMission::getGoalMessage()
{
    return 0x312d;
}

int TaxiSideMission::getStartMessage()
{
    return 0x312c;
}

int TaxiSideMission::getEndMessage()
{
    return 0x3139;
}

int TaxiSideMission::getObj1Message()
{
    return 0x312e;
}

int TaxiSideMission::getObj2Message()
{
    return 0x312f;
}

void TaxiSideMission::clean()
{
    removeCheckpoint(checkpoint);
    unknown24 = 0;
}

bool TaxiSideMission::dropOff(vector3d<float> position, int)
{
    if ((checkpoint && isInCheckpointRange(position, checkpoint)) || unknown24 > 0) {
        if (!playerVehicle()->passengerAboard) {
            playerVehicle()->immobilize();
            removeCheckpoint(checkpoint);
            unknown24 = 1;
            return false;
        }
        if (npc->driving) {
            npc->shutDown(false);
            npc->aiState = 2;
            npc->setDriving(false);
            npc->stopDriving();
            npc->flags |= 0x80;
            return false;
        }
        if (!npc->hasStateFlags(0x2000000) || !npc->isBusy()) {
            playerVehicle()->mobilize();
            unknown24 = 0;
            return true;
        }
    }
    return false;
}

bool TaxiSideMission::pickUp(vector3d<float> position, int& time, float& money, int elapsed)
{
    pickedUp = true;
    if (isInCheckpointRange(position, checkpoint) || unknown24 > 0) {
        active = false;

        if (Player::s_player->getVehicle()->passengerAboard) {
            unknown24 -= elapsed;
            if (__builtin_expect(unknown24 <= 0, 0)) {
                ScriptManager::getInstance()->getScript(78, Script::TYPE_0)->run();
                Player::s_player->getVehicle()->mobilize();
                npc->setVehicle(Player::s_player->getVehicle());
                npc->initAsPassenger();
                return true;
            }
        } else {
            ScriptManager::getInstance()->getScript(79, Script::TYPE_0)->run();
            Player::s_player->getVehicle()->immobilize();
            unknown24 = 300;
            removeCheckpoint(checkpoint);

            float minDistance, maxDistance;
            getRange(minDistance, maxDistance, level, 300, 400, 600, 700);
            unsigned short node;
            checkpoint = addCheckpoint(44, position, minDistance, maxDistance,
                PhysicAttributes::MATERIAL_TYPE_SIDEWALK, node);
            int travelTime = calculateTime(position, checkpoint->getPosition(), 80, level);
            float reward = calculateMoney(position, checkpoint->getPosition(), 100, level);
            time += travelTime;
            money += reward;
        }
    }
    return false;
}

void TaxiSideMission::begin(vector3d<float> origin, int newLevel, int& time, float& money)
{
    active = true;
    level = newLevel;
    float minDistance;
    float maxDistance;
    getRange(minDistance, maxDistance, newLevel, 300, 400, 600, 700);
    unsigned short node;
    checkpoint = addCheckpoint(47, origin, minDistance, maxDistance,
        PhysicAttributes::MATERIAL_TYPE_SIDEWALK, node);
    addNPC(-1, -1, checkpoint->getPosition(), PhysicAttributes::MATERIAL_TYPE_SIDEWALK, node);
    npc->shutDown(true);
    npc->setAnimation(170, 1.0f, 0, 6, 125, 0);
    int travelTime = calculateTime(origin, checkpoint->getPosition(), level == 1 ? 150 : 80,
        level);
    float reward = calculateMoney(origin, checkpoint->getPosition(), 100, level);
    time += travelTime;
    money = reward;
}

TaxiSideMission::TaxiSideMission()
{
    init();
    checkpoint = 0;
    unknown24 = 0;
    pickedUp = false;
    active = false;
}
