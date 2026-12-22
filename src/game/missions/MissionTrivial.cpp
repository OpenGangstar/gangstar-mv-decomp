// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only: the classes are declared without their virtual
// tables, and field names are provisional.

class IEvent;
class EventManager;

class Mission {
public:
    int failureCause() const;
    int failureCount() const;
    void setFailureCount(int count);
    void* getMissionMasks();
    void skipFadeOut();
    void resumeFadeOut();

private:
    unsigned char unknown0[0x7c];
    int cause;                 // +124
    int failures;              // +128
    unsigned char unknown132;
    bool fadeOutSkipped;       // +133
    unsigned char unknown134[0x90 - 0x86];
    unsigned char missionMasks[4]; // +144
};

int Mission::failureCause() const
{
    return cause;
}

int Mission::failureCount() const
{
    return failures;
}

void Mission::setFailureCount(int count)
{
    failures = count;
}

void* Mission::getMissionMasks()
{
    return missionMasks;
}

void Mission::skipFadeOut()
{
    fadeOutSkipped = true;
}

void Mission::resumeFadeOut()
{
    fadeOutSkipped = false;
}

class IMissionCondition {
public:
    // Retail exports this body WEAK: it was an inline (header) body.
    __attribute__((used)) int cause() const { return -1; }
};

class MissionConditionBeQuick {
public:
    void draw();
};

void MissionConditionBeQuick::draw()
{
}

class MissionConditionDriveWell {
public:
    void draw();
};

void MissionConditionDriveWell::draw()
{
}

class MissionConditionPhotographQuickly {
public:
    void draw();
};

void MissionConditionPhotographQuickly::draw()
{
}

class MissionConditionProtectCar {
public:
    void draw();
    int cause() const;

private:
    unsigned char unknown0[8];
    int failCause; // +8
};

void MissionConditionProtectCar::draw()
{
}

int MissionConditionProtectCar::cause() const
{
    return failCause;
}

class MissionConditionProtectNPC {
public:
    void draw();
    int cause() const;

private:
    unsigned char unknown0[8];
    int failCause; // +8
};

void MissionConditionProtectNPC::draw()
{
}

int MissionConditionProtectNPC::cause() const
{
    return failCause;
}

class MissionConditionSneakFrom {
public:
    // Retail exports this empty body WEAK: it was an inline (header) body.
    __attribute__((used)) void draw() {}
    int cause() const;
};

int MissionConditionSneakFrom::cause() const
{
    return 0x305e;
}

// Both bases are really polymorphic so GCC emits the ARM this-adjusting
// thunk for onEvent (IEventReceiver at +4); each base declares a bodiless
// virtual first, so this TU emits no vtables.
class MissionConditionBase {
public:
    virtual void missionConditionKey();
};

class IEventReceiver {
public:
    virtual void eventReceiverKeyFunction();
    virtual void onEvent(const IEvent* event, const EventManager* manager);
};

class MissionConditionStayBetween : public MissionConditionBase, public IEventReceiver {
public:
    virtual void missionConditionKey();
    virtual void onEvent(const IEvent* event, const EventManager* manager);

    void draw();
    int cause() const;

private:
    unsigned char unknown8[0x14 - 0x8];
    int failCause; // +20
};

void MissionConditionStayBetween::draw()
{
}

void MissionConditionStayBetween::onEvent(const IEvent*, const EventManager*)
{
}

int MissionConditionStayBetween::cause() const
{
    return failCause;
}

class MissionConditionStayWithin {
public:
    int cause() const;
};

int MissionConditionStayWithin::cause() const
{
    return 0x305d;
}

class SideMission {
public:
    int getTimer();
    bool inProgress();

private:
    const void* vtable;
    int state;   // +4
    int unknown8;
    int timer;   // +12
};

int SideMission::getTimer()
{
    return timer;
}

bool SideMission::inProgress()
{
    return state != 0;
}

class SideMissionManager {
public:
    void debug();
};

void SideMissionManager::debug()
{
}

class AmbulanceSideMission {
public:
    void end();
    int getMoneyReward();
    int getGoalMessage();
    int getStartMessage();
    int getEndMessage();
    int getObj1Message();
    int getObj2Message();
};

void AmbulanceSideMission::end()
{
}

int AmbulanceSideMission::getMoneyReward()
{
    return 2000;
}

int AmbulanceSideMission::getGoalMessage()
{
    return 0x3131;
}

int AmbulanceSideMission::getStartMessage()
{
    return 0x3130;
}

int AmbulanceSideMission::getEndMessage()
{
    return 0x313a;
}

int AmbulanceSideMission::getObj1Message()
{
    return 0x3132;
}

int AmbulanceSideMission::getObj2Message()
{
    return 0x3133;
}

class DeliverySideMission {
public:
    void end();
    int getMoneyReward();
    int getGoalMessage();
    int getStartMessage();
    int getEndMessage();
    int getObj1Message();
    int getObj2Message();
};

void DeliverySideMission::end()
{
}

int DeliverySideMission::getMoneyReward()
{
    return 2000;
}

int DeliverySideMission::getGoalMessage()
{
    return 0x3135;
}

int DeliverySideMission::getStartMessage()
{
    return 0x3134;
}

int DeliverySideMission::getEndMessage()
{
    return 0x3138;
}

int DeliverySideMission::getObj1Message()
{
    return 0x3136;
}

int DeliverySideMission::getObj2Message()
{
    return 0x3137;
}

class TaxiSideMission {
public:
    void end();
    int getMoneyReward();
    int getGoalMessage();
    int getStartMessage();
    int getEndMessage();
    int getObj1Message();
    int getObj2Message();
};

void TaxiSideMission::end()
{
}

int TaxiSideMission::getMoneyReward()
{
    return 3000;
}

int TaxiSideMission::getGoalMessage()
{
    return 0x312d;
}

int TaxiSideMission::getStartMessage()
{
    return 0x312c;
}

int TaxiSideMission::getEndMessage()
{
    return 0x3139;
}

int TaxiSideMission::getObj1Message()
{
    return 0x312e;
}

int TaxiSideMission::getObj2Message()
{
    return 0x312f;
}
