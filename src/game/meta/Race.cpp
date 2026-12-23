// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.
// Retail translation unit Race.cpp (file symbol 6521), merged from the former
// race-accessors, race-add-opponent and race-reset units.
// addOpponent: the opponent's vehicle is flagged, given a km/h speed limit
// converted to m/s, highlighted and shown on the minimap before the opponent
// starts following the path.
// setNextTurnRotation and setPlayerPath are folded in from the misc-2 pool worker.
// The player checkpoint is turned to face from the target toward the player's next
// waypoint, as a whole-degree Z rotation. setPlayerPath adapts the reference
// project's Race.cpp: Miami keeps the waypoint index on the player.

extern "C" float atanf(float value);

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d(T nx, T ny, T nz) : X(nx), Y(ny), Z(nz) {}
    vector3d& operator-=(const vector3d& other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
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

typedef glitch::core::vector3d<float> Vector3;

class Path {
public:
    bool getWaypoint(int index, Vector3& position) const;
};

// Only the virtual slots used here are named; the rest are unexamined.
class LevelObject {
public:
    virtual void v0(); virtual void v1(); virtual void v2();
    virtual ~LevelObject();                 // +0x0c, +0x10
    virtual void v5(); virtual void v6();
    virtual void setActive(int active);  // +0x1c
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22(); virtual void v23();
    virtual void v24(); virtual void v25(); virtual void v26();
    virtual void SetPosition(const Vector3& position);  // +0x6c
    virtual void SetRotation(const Vector3& rotation);  // +0x70
    virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
    virtual void v36(); virtual void v37(); virtual void v38(); virtual void v39();
    virtual void v40();
    virtual void Stop();  // +0xa4
    virtual void enable();  // +0xa8
    virtual void disable();  // +0xac
    void showHighlight(int mode);

    unsigned char unknown4[0x180 - 4];
    unsigned int flags;             // +0x180
    unsigned char unknown184[0x29c - 0x184];
    float maxSpeed;                 // +0x29c
};

// Checkpoint is used only as a LevelObject here.
class Checkpoint : public LevelObject {
};

class Character : public LevelObject {
public:
    virtual void v44(); virtual void v45(); virtual void v46(); virtual void v47();
    virtual void v48(); virtual void v49(); virtual void v50(); virtual void v51();
    virtual void v52(); virtual void v53(); virtual void v54(); virtual void v55();
    virtual void v56(); virtual void v57(); virtual void v58(); virtual void v59();
    virtual void v60(); virtual void v61(); virtual void v62(); virtual void v63();
    virtual void v64(); virtual void v65(); virtual void v66();
    virtual LevelObject* getVehicle();      // +0x10c

    void allowCatchup();
    void setFollowPath(const Path* path, bool loop, int mode);
    void clearFollowPath();
    bool getNextWaypoint(Vector3& waypoint);
    void setDriveRecklessly(bool reckless);

    // The interval before the two observed words is unexamined storage.
    unsigned char unknown2a0[0x59c - 0x2a0];
    unsigned int unknown59c;        // +0x59c
    int unknown5a0;                 // +0x5a0
    unsigned char unknown5a4[0x5ec - 0x5a4];
    int currentWaypoint;            // +0x5ec
};

class Player {
public:
    static Player* s_player;
    Character* characterContext()
    {
        return reinterpret_cast<Character*>(reinterpret_cast<unsigned char*>(this) + 4);
    }
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject*, bool, bool);
};

class ScriptManager {
public:
    static LevelObject* findObject(const char* name);
};

class MenuManager {
public:
    // Numeric identities only; original enum semantics/complete members unknown.
    enum eText { ObservedText13 = 13, ObservedText19 = 19 };
    static MenuManager* getInstance();
    void setText(eText, int, int*);
};

// Retail vtable _ZTV4Race: D1, D0.
class Race {
public:
    Race();
    virtual ~Race();
    bool isPlayerWinner() const;
    int getState() const;
    void ready();
    void go();
    Checkpoint* getCheckpoint() const;
    void reset();
    void setNextTurnRotation(const Vector3& target);
    void setPlayerPath(const Path* path);
    bool addOpponent(Character* opponent, const Path* path, float speedKmh);

    Checkpoint* currentCheckpoint;  // +0x04
    Checkpoint* finishCheckpoint;   // +0x08
    int opponentCount;              // +0x0c
    int playerRank;                 // +0x10
    int state;                      // +0x14
    Character* opponents[3];        // +0x18
};

Race::~Race()
{
}

bool Race::isPlayerWinner() const { return playerRank == 1; }

int Race::getState() const { return state; }

void Race::ready() { state = 1; }

void Race::go() { state = 2; }

Checkpoint* Race::getCheckpoint() const
{
    return currentCheckpoint ? currentCheckpoint : finishCheckpoint;
}

void Race::setNextTurnRotation(const Vector3& target)
{
    Vector3 next(0, 0, 0);
    if (!Player::s_player->characterContext()->getNextWaypoint(next))
        return;
    next -= target;
    int angle;
    if (next.X >= 0)
        angle = (int)(atanf(next.Y / next.X) * -57.295776f + 90.0f);
    else
        angle = (int)(atanf(next.Y / next.X) * -57.295776f + 270.0f);
    currentCheckpoint->SetRotation(Vector3(0, 0, (float)angle));
}

void Race::reset()
{
    state = 0;
    Player::s_player->characterContext()->clearFollowPath();
    Player::s_player->characterContext()->unknown59c = 0;
    Player::s_player->characterContext()->unknown5a0 = -1;
    playerRank = 0;
    for (int i = 0; i < opponentCount; ++i) {
        LevelObject* vehicle = opponents[i]->getVehicle();
        if (vehicle) {
            CHudManager::displayOnMinimap(vehicle, false, true);
            vehicle->showHighlight(-1);
        }
        opponents[i]->clearFollowPath();
        opponents[i]->unknown59c = 0;
        opponents[i]->unknown5a0 = -1;
        opponents[i]->setDriveRecklessly(false);
        opponents[i]->Stop();
        opponents[i] = 0;
    }
    opponentCount = 0;
    if (finishCheckpoint) {
        CHudManager::displayOnMinimap(finishCheckpoint, false, true);
        finishCheckpoint->disable();
    }
    if (currentCheckpoint) {
        CHudManager::displayOnMinimap(currentCheckpoint, false, true);
        currentCheckpoint->disable();
    }
    MenuManager::getInstance()->setText(MenuManager::ObservedText19, -1, 0);
    MenuManager::getInstance()->setText(MenuManager::ObservedText13, -1, 0);
}

bool Race::addOpponent(Character* opponent, const Path* path, float speedKmh)
{
    if (!opponent)
        return false;
    opponent->allowCatchup();
    opponent->setActive(0);
    opponents[opponentCount++] = opponent;
    LevelObject* vehicle = opponent->getVehicle();
    vehicle->flags |= 0x20000000;
    vehicle->maxSpeed = speedKmh * 1000.0f / 3600.0f;
    vehicle->showHighlight(0);
    CHudManager::displayOnMinimap(vehicle, true, true);
    opponent->setFollowPath(path, false, 1);
    opponent->setDriveRecklessly(true);
    state = 2;
    return true;
}

// This unit is built without per-object data sections, as in retail, so the default section name of
// a string that has its own .rodata row is spelled out.
static const char checkpointDummy[] __attribute__((section(".rodata._ZL15checkpointDummy"))) = "CheckpointRace_dummy";
static const char checkpointEndDummy[] __attribute__((section(".rodata._ZL18checkpointEndDummy"))) = "CheckpointRaceEnd_dummy";

void Race::setPlayerPath(const Path* path)
{
    Player::s_player->characterContext()->setFollowPath(path, false, 1);
    Player::s_player->characterContext()->currentWaypoint = 0;
    Vector3 position(0, 0, 0);
    if (!currentCheckpoint) {
        currentCheckpoint = static_cast<Checkpoint*>(ScriptManager::findObject(checkpointDummy));
        finishCheckpoint = static_cast<Checkpoint*>(ScriptManager::findObject(checkpointEndDummy));
    }
    if (path->getWaypoint(Player::s_player->characterContext()->currentWaypoint, position)) {
        setNextTurnRotation(position);
        currentCheckpoint->enable();
        currentCheckpoint->SetPosition(position);
        CHudManager::displayOnMinimap(currentCheckpoint, true, true);
    }
    Player::s_player->characterContext()->unknown59c = 0;
    Player::s_player->characterContext()->unknown5a0 = -1;
}

Race::Race()
{
    currentCheckpoint = 0;
    finishCheckpoint = 0;
    opponentCount = 0;
    playerRank = 0;
    state = 0;
    opponents[0] = 0;
    opponents[1] = 0;
    opponents[2] = 0;
}
