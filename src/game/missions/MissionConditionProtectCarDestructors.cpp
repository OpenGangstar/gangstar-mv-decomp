// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984.
// See src/game/missions/MissionConditionProtectCar.cpp and IMissionCondition.h.
// The upstream MIT notice is retained in WCH-LICENSE.txt.

class Vehicle;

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
    MissionConditionProtectCar(Vehicle* target, int failureCause);
    virtual ~MissionConditionProtectCar();
    virtual bool evaluate(int elapsed);
    virtual void draw();
    virtual int cause() const;

private:
    Vehicle* target;
    int failureCause;
};

typedef char ProtectCarExtent[sizeof(MissionConditionProtectCar) == 12 ? 1 : -1];

MissionConditionProtectCar::~MissionConditionProtectCar()
{
    CHudManager::s_hudManager->useSpyBGInSpyGauge();
}
