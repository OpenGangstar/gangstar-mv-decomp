// MissionConditionProtectNPC.cpp: Miami translation unit (retail file symbol
// index 6374).
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/MissionConditionProtectNPC.cpp and IMissionCondition.h.
// See src/game/world/WCH-LICENSE.txt. Partial Miami ABI views only.
// The destructor is the key function, so the vtable is emitted here.
// IMissionCondition::cause is declared out of line, so the base vtable is
// not. Not matched yet: the static initializer.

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

class NPC : public LevelObject {
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const;
};

class MissionConditionProtectNPC : public IMissionCondition {
public:
    MissionConditionProtectNPC(NPC* target, int failureCause);
    virtual ~MissionConditionProtectNPC();
    virtual bool evaluate(int elapsed);
    virtual void draw();
    virtual int cause() const;

private:
    NPC* target;      // +4
    int failureCause; // +8
};

MissionConditionProtectNPC::MissionConditionProtectNPC(NPC* target, int failureCause)
    : target(target), failureCause(failureCause)
{
}

MissionConditionProtectNPC::~MissionConditionProtectNPC()
{
}

bool MissionConditionProtectNPC::evaluate(int)
{
    return !target->isDead();
}

void MissionConditionProtectNPC::draw()
{
}

int MissionConditionProtectNPC::cause() const
{
    return failureCause;
}
