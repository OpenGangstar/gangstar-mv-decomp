// MissionConditionProtectCar.cpp: Miami translation unit (retail file symbol
// index 6346).
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/MissionConditionProtectCar.cpp and IMissionCondition.h.
// See src/game/world/WCH-LICENSE.txt. Partial Miami ABI views only.
// The destructor is the key function and is declared only here, so the
// vtable stays external. The destructors stay in their bespoke-profile unit
// mission-condition-protect-car-destructors. Not matched yet: the static
// initializer and the constructors. The constructors (target(target),
// failureCause(failureCause), then
// CHudManager::s_hudManager->useDriveBadBGInSpyGauge()) compile to the right
// size, but retail stores target after loading the s_hudManager GOT slot,
// while GCC stores it earlier. Assignment order, body assignments and a
// local hud pointer did not change this.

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
    void useSpyBGInSpyGauge();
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

MissionConditionProtectCar::~MissionConditionProtectCar()
{
    CHudManager::s_hudManager->useSpyBGInSpyGauge();
}
