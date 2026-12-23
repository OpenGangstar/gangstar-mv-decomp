// Nonmatching candidate for MissionConditionDriveWell::evaluate (0x2e5d50, 636 bytes), see
// MissionConditionDriveWellEvaluate.md. Snapshot of
// src/game/missions/MissionConditionDriveWell.cpp with evaluate added; compile it with the
// flags of unit tu-mission-condition-drive-well.
//
// Reconstructed from Miami retail assembly; class shapes follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984 src/game/missions/IMissionCondition.h and
// MissionConditionDriveWell.{h,cpp}. See src/game/world/WCH-LICENSE.txt. LevelObject,
// Vehicle, CHudManager and WantedLevelManager are minimal partial views.

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();
#define UNOBSERVED_SLOTS10(t)                                                   \
    UNOBSERVED_SLOT(t##0) UNOBSERVED_SLOT(t##1) UNOBSERVED_SLOT(t##2)           \
    UNOBSERVED_SLOT(t##3) UNOBSERVED_SLOT(t##4) UNOBSERVED_SLOT(t##5)           \
    UNOBSERVED_SLOT(t##6) UNOBSERVED_SLOT(t##7) UNOBSERVED_SLOT(t##8)           \
    UNOBSERVED_SLOT(t##9)

class LevelObject {
public:
    UNOBSERVED_SLOTS10()
    UNOBSERVED_SLOTS10(1)
    UNOBSERVED_SLOTS10(2)
    UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31) UNOBSERVED_SLOT(32)
    virtual int getHealth() const;    // +132
    virtual bool isDead() const;
    virtual float GetSpeed() const;   // +140
};

#undef UNOBSERVED_SLOTS10
#undef UNOBSERVED_SLOT

class Vehicle : public LevelObject {
public:
    bool isAirborne() const;

    unsigned char unknown4[0x221];
    unsigned char eventFlags; // +0x225, bit 1: collision
    unsigned char unknown226[0x3e];
    float skidAmount;         // +0x264
};

struct PlayerDispatch;

class Player {
public:
    Vehicle* getVehicle();

    const PlayerDispatch* dispatch;
    static Player* s_player;
};

struct PlayerDispatch {
    void* unknown0[17];
    Vehicle* (*getVehicle)(Player*); // +68
};

inline Vehicle* Player::getVehicle()
{
    return dispatch->getVehicle(this);
}

class Gauge {
public:
    void setPercentage(float percentage);
};

class CHudManager {
public:
    void showSpyGauge(bool show);
    void useSpyBGInSpyGauge();
    bool useDriveWellBGInSpyGauge();

    unsigned char unknown0[0xb0];
    Gauge* spyGauge; // +0xb0

    static CHudManager* s_hudManager;
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    int getWantedLevel() const { return wantedLevel; }

    int unknown00;
    int wantedLevel; // +4
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const;
};

class MissionConditionDriveWell : public IMissionCondition {
public:
    virtual bool evaluate(int elapsed);
    MissionConditionDriveWell(Vehicle* vehicle);
    virtual ~MissionConditionDriveWell();
    virtual void draw();

private:
    Vehicle* vehicle;    // +4
    int vehicleHealth;   // +8
    int wantedLevel;     // +0xc
    float remainingScore;        // +0x10
    float speedPenalty;          // +0x14
    float jumpPenalty;           // +0x18
    float driftPenalty;          // +0x1c
    float wantedOvertimePenalty; // +0x20
};

void MissionConditionDriveWell::draw()
{
}

bool MissionConditionDriveWell::evaluate(int elapsed)
{
    CHudManager* hud = CHudManager::s_hudManager;
    hud->useDriveWellBGInSpyGauge();
    hud->showSpyGauge(vehicle == Player::s_player->getVehicle());

    const int health = vehicle->getHealth();
    if (health != vehicleHealth) {
        if (health < vehicleHealth) {
            const float penalty = (vehicleHealth - health) * 5;
            if (penalty > 0.0f)
                remainingScore -= penalty;
        }
        vehicleHealth = health;
    }

    if (vehicle->eventFlags & 2) {
        vehicle->eventFlags &= ~2;
        remainingScore -= 20.0f;
    }

    if (vehicle->GetSpeed() > 75.0f) {
        const float penalty = (elapsed * 25) / 1000.0f;
        if (penalty > 0.0f) {
            speedPenalty += penalty;
            remainingScore -= penalty;
        }
    } else if (speedPenalty > 0.0f) {
        speedPenalty = 0.0f;
    }

    if (vehicle->isAirborne()) {
        const float penalty = (elapsed * 50) / 1000.0f;
        if (penalty > 0.0f) {
            jumpPenalty += penalty;
            remainingScore -= penalty;
        }
    } else if (jumpPenalty > 0.0f) {
        jumpPenalty = 0.0f;
    }

    if (vehicle->skidAmount > 0.0f) {
        const float penalty = (elapsed * 50) / 1000.0f;
        if (penalty > 0.0f) {
            driftPenalty += penalty;
            remainingScore -= penalty;
        }
    } else if (driftPenalty > 0.0f) {
        driftPenalty = 0.0f;
    }

    const int currentWantedLevel = WantedLevelManager::getInstance()->getWantedLevel();
    if (currentWantedLevel) {
        const float scaledElapsed = elapsed * 10;
        const float penalty = scaledElapsed / 1000.0f;
        if (penalty > 0.0f) {
            wantedOvertimePenalty += penalty;
            remainingScore += scaledElapsed / -1000.0f;
        }
    } else if (wantedOvertimePenalty > 0.0f) {
        wantedOvertimePenalty = 0.0f;
    }

    const int previousWantedLevel = wantedLevel;
    if (previousWantedLevel != currentWantedLevel) {
        if (previousWantedLevel < currentWantedLevel) {
            const float penalty = (currentWantedLevel - previousWantedLevel) * 100;
            if (penalty > 0.0f)
                remainingScore -= penalty;
        }
        wantedLevel = currentWantedLevel;
    }

    CHudManager::s_hudManager->spyGauge->setPercentage((1000.0f - remainingScore) / 1000.0f);
    return remainingScore >= 0.0f;
}

MissionConditionDriveWell::MissionConditionDriveWell(Vehicle* vehicle)
    : vehicle(vehicle)
{
    vehicleHealth = vehicle->getHealth();
    wantedLevel = WantedLevelManager::getInstance()->wantedLevel;
    remainingScore = 1000.0f;
    speedPenalty = 0.0f;
    jumpPenalty = 0.0f;
    driftPenalty = 0.0f;
    wantedOvertimePenalty = 0.0f;
    CHudManager* hud = CHudManager::s_hudManager;
    hud->showSpyGauge(true);
    hud->useDriveWellBGInSpyGauge();
}

MissionConditionDriveWell::~MissionConditionDriveWell()
{
    CHudManager* hud = CHudManager::s_hudManager;
    hud->showSpyGauge(false);
    hud->useSpyBGInSpyGauge();
}
