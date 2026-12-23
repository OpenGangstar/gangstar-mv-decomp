// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.
// Retail translation unit Race.cpp (file symbol 6521), merged from the former
// race-accessors, race-add-opponent and race-reset units.
// addOpponent: the opponent's vehicle is flagged, given a km/h speed limit
// converted to m/s, highlighted and shown on the minimap before the opponent
// starts following the path.

class Path;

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
    virtual void v24(); virtual void v25(); virtual void v26(); virtual void v27();
    virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
    virtual void v36(); virtual void v37(); virtual void v38(); virtual void v39();
    virtual void v40();
    virtual void Stop();  // +0xa4
    virtual void v42();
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
    void setDriveRecklessly(bool reckless);

    // The interval before the two observed words is unexamined storage.
    unsigned char unknown2a0[0x59c - 0x2a0];
    unsigned int unknown59c;        // +0x59c
    int unknown5a0;                 // +0x5a0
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
