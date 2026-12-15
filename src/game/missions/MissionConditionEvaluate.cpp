// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/MissionConditionProtectCar.cpp:29,
// MissionConditionProtectNPC.cpp:32 and MissionConditionSetUsUpTheBomb.cpp:30.
// See src/game/world/WCH-LICENSE.txt. Partial Miami ABI views only.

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
    void explode(bool, bool);

private:
    unsigned char unknown4[0x1c9 - 0x4];
    bool explosionFlag; // +457
};

class IMissionCondition {
protected:
    const void* vtable;
};

class MissionConditionProtectCar : public IMissionCondition {
public:
    bool evaluate(int);

private:
    Vehicle* target; // +4
};

class MissionConditionProtectNPC : public IMissionCondition {
public:
    bool evaluate(int);

private:
    LevelObject* target; // +4
};

class MissionConditionBeQuick : public IMissionCondition {
public:
    bool evaluate(int elapsed);

protected:
    int remaining; // +4
};

class MissionConditionSetUsUpTheBomb : public MissionConditionBeQuick {
public:
    bool evaluate(int elapsed);

private:
    Vehicle* target; // +8
};

bool MissionConditionProtectCar::evaluate(int)
{
    return !target->isDead() || !target->hasExplosionFlag();
}

bool MissionConditionProtectNPC::evaluate(int)
{
    return !target->isDead();
}

bool MissionConditionSetUsUpTheBomb::evaluate(int elapsed)
{
    if (MissionConditionBeQuick::evaluate(elapsed))
        return true;
    target->explode(true, true);
    return false;
}
