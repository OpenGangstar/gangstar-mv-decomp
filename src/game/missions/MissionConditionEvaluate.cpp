// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/MissionConditionProtectCar.cpp:29.
// src/game/missions/MissionConditionProtectNPC.cpp:32 and MissionConditionSetUsUpTheBomb.cpp:30.
// See src/game/world/WCH-LICENSE.txt. Partial Miami ABI views only.
// The other mission conditions' evaluate functions are in their own TU sources.
// MissionConditionProtectCar::evaluate is in MissionConditionProtectCar.cpp.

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

class IMissionCondition {
protected:
    const void* vtable;
};

