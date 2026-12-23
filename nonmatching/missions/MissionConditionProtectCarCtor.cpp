// MissionConditionProtectCar constructors (C1 0x2e639c, C2 0x2e63cc, 48 bytes
// each). Near miss, see MissionConditionProtectCarCtor.md. Snapshot of
// tu-mission-condition-protect-car (src/game/missions/MissionConditionProtectCar.cpp)
// with the constructor added. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984; see src/game/world/WCH-LICENSE.txt.

class LevelObject;

// Miami LevelObject vtable slot used here.
struct LevelObjectDispatch {
    void* unknown0[34];
    bool (*isDead)(LevelObject*); // +136
};

class LevelObject {
public:
    bool isDead() { return dispatch->isDead(this); }

    const LevelObjectDispatch* dispatch;
};

class Vehicle : public LevelObject {
public:
    bool hasExplosionFlag() const { return explosionFlag; }

private:
    unsigned char unknown4[0x1c9 - 0x4];
    bool explosionFlag; // +457
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void useDriveBadBGInSpyGauge();
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const;
};

class MissionConditionProtectCar : public IMissionCondition {
public:
    MissionConditionProtectCar(Vehicle* target, int failureCause);
    virtual ~MissionConditionProtectCar();
    virtual bool evaluate(int elapsed);
    virtual void draw();
    virtual int cause() const;

private:
    Vehicle* target;  // +4
    int failureCause; // +8
};

bool MissionConditionProtectCar::evaluate(int)
{
    return !target->isDead() || !target->hasExplosionFlag();
}

void MissionConditionProtectCar::draw()
{
}

int MissionConditionProtectCar::cause() const
{
    return failureCause;
}

MissionConditionProtectCar::MissionConditionProtectCar(Vehicle* target, int failureCause)
    : target(target), failureCause(failureCause)
{
    CHudManager::s_hudManager->useDriveBadBGInSpyGauge();
}
