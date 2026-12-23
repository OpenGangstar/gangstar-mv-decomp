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
