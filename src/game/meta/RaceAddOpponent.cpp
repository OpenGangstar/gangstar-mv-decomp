// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.
// Layout matches src/game/meta/RaceReset.cpp. The opponent's vehicle is
// flagged, given a km/h speed limit converted to m/s, highlighted and
// shown on the minimap before the opponent starts following the path.

class Path;

class LevelObject {
public:
    void showHighlight(int mode);

    unsigned char unknown0[0x180];
    unsigned int flags;             // +0x180
    unsigned char unknown184[0x29c - 0x184];
    float maxSpeed;                 // +0x29c
};

class Character {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6();
    virtual void setActive(int active);     // +0x1c
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22(); virtual void v23();
    virtual void v24(); virtual void v25(); virtual void v26(); virtual void v27();
    virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
    virtual void v36(); virtual void v37(); virtual void v38(); virtual void v39();
    virtual void v40(); virtual void v41(); virtual void v42(); virtual void v43();
    virtual void v44(); virtual void v45(); virtual void v46(); virtual void v47();
    virtual void v48(); virtual void v49(); virtual void v50(); virtual void v51();
    virtual void v52(); virtual void v53(); virtual void v54(); virtual void v55();
    virtual void v56(); virtual void v57(); virtual void v58(); virtual void v59();
    virtual void v60(); virtual void v61(); virtual void v62(); virtual void v63();
    virtual void v64(); virtual void v65(); virtual void v66();
    virtual LevelObject* getVehicle();      // +0x10c

    void allowCatchup();
    void setFollowPath(const Path* path, bool loop, int mode);
    void setDriveRecklessly(bool reckless);
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject*, bool, bool);
};

class Race {
public:
    virtual ~Race();
    bool addOpponent(Character* opponent, const Path* path, float speedKmh);

    LevelObject* marker4;
    LevelObject* marker8;
    int opponentCount;              // +0x0c
    int rank;
    int state;                      // +0x14
    Character* opponents[3];        // +0x18
};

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
