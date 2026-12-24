// MissionConditionProtectCar.cpp: Miami translation unit (retail file symbol
// index 6346).
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/MissionConditionProtectCar.cpp and IMissionCondition.h.
// See src/game/world/WCH-LICENSE.txt. Partial Miami ABI views only.
// The destructor is the key function, so the vtable is emitted here.
// s_hudManager is declared as a const pointer: the constructors' store scheduling needs it.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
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
    static CHudManager* const s_hudManager;
    void useDriveBadBGInSpyGauge();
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

MissionConditionProtectCar::~MissionConditionProtectCar()
{
    CHudManager::s_hudManager->useSpyBGInSpyGauge();
}

MissionConditionProtectCar::MissionConditionProtectCar(Vehicle* target, int failureCause)
    : target(target), failureCause(failureCause)
{
    CHudManager::s_hudManager->useDriveBadBGInSpyGauge();
}
