// MissionConditionSetUsUpTheBomb.cpp: one source for the retail translation unit
// MissionConditionSetUsUpTheBomb.cpp (STT_FILE #6401), verified in got-tools-v3.7 per-TU
// mode (miami_tu_v1). It merges the SetUsUpTheBomb functions of MissionForwarders.cpp (draw)
// and MissionConditionEvaluate.cpp (evaluate) with the destructors and constructors
// reconstructed by the legacy-a worker. Functions appear in retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/MissionConditionSetUsUpTheBomb.cpp:30 and IMissionCondition.h. See
// src/game/world/WCH-LICENSE.txt. Partial Miami ABI views. This TU defines every virtual of
// MissionConditionSetUsUpTheBomb, so it emits the class vtable; MissionConditionBeQuick and
// IMissionCondition::cause are defined elsewhere.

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

class Vehicle {
public:
    void explode(bool, bool);
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const;
};

class MissionConditionBeQuick : public IMissionCondition {
public:
    virtual bool evaluate(int elapsed);
    MissionConditionBeQuick(int duration);
    virtual ~MissionConditionBeQuick();
    virtual void draw();

private:
    int duration; // +4
};

class MissionConditionSetUsUpTheBomb : public MissionConditionBeQuick {
public:
    virtual bool evaluate(int elapsed);
    MissionConditionSetUsUpTheBomb(int duration, Vehicle* vehicle);
    virtual ~MissionConditionSetUsUpTheBomb();
    virtual void draw();

private:
    Vehicle* vehicle; // +8
};

void MissionConditionSetUsUpTheBomb::draw()
{
    MissionConditionBeQuick::draw();
}

bool MissionConditionSetUsUpTheBomb::evaluate(int elapsed)
{
    if (MissionConditionBeQuick::evaluate(elapsed))
        return true;
    vehicle->explode(true, true);
    return false;
}

MissionConditionSetUsUpTheBomb::~MissionConditionSetUsUpTheBomb()
{
}

MissionConditionSetUsUpTheBomb::MissionConditionSetUsUpTheBomb(int duration, Vehicle* vehicle)
    : MissionConditionBeQuick(duration), vehicle(vehicle)
{
}
