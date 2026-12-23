// MissionConditionStayBetween.cpp: one source for the retail translation unit
// MissionConditionStayBetween.cpp (STT_FILE #6456, retail path
// Game/Scripts/MissionConditionStayBetween.cpp), verified in got-tools-v3.7 per-TU mode
// (miami_tu_v1). It merges the MissionConditionStayBetween part of MissionTrivial.cpp (draw,
// onEvent with its thunk, cause) and legacy-a's MissionConditionStayBetweenDestructors.cpp.
// evaluate and the static initializer are not matched yet.
//
// This unit is compiled without -fno-strict-aliasing. Its other functions compile to the same
// bytes with or without that flag, but the constructors match only without it. Most of the game's
// units need the flag, so this may stand in for a source form that has not been found yet.
//
// Reconstructed from Miami retail assembly; class shape follows gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/missions/IMissionCondition.h (see
// src/game/world/WCH-LICENSE.txt).
// - The condition receives events through a secondary IEventReceiver base at +4, so GCC emits the
//   ARM this-adjusting thunks (_ZThn4_) for onEvent and the destructors.
// - The destructor hides the spy gauge, detaches from event 16 and removes the target from the
//   minimap and its highlight.
// - The destructor is declared first, so it is the key function and this file emits
//   _ZTV27MissionConditionStayBetween. The base interfaces' out-of-line members are only declared.

class IEvent;
class EventManager;

class LevelObject {
public:
    void showHighlight(int duration);
};

class CHudManager {
public:
    void showSpyGauge(bool show);
    bool useSpyBGInSpyGauge();
    static void displayOnMinimap(LevelObject* object, bool display, bool blink);

    static CHudManager* s_hudManager;
};

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent* event, const EventManager* manager);
};

class EventManager {
public:
    void attach(int type, IEventReceiver* receiver);
    void detach(int type, IEventReceiver* receiver);

    static EventManager* s_eventManager;
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const;
};

class MissionConditionStayBetween : public IMissionCondition, public IEventReceiver {
public:
    MissionConditionStayBetween(LevelObject* target, float maximum, float minimum);
    virtual ~MissionConditionStayBetween();
    virtual bool evaluate(int elapsed);
    virtual void draw();
    virtual int cause() const;
    virtual void onEvent(const IEvent* event, const EventManager* manager);

private:
    LevelObject* target;    // +8
    float maximum;          // +12
    float minimum;          // +16
    int failCause;          // +20
    bool eventReceived;     // +24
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

MissionConditionStayBetween::~MissionConditionStayBetween()
{
    CHudManager::s_hudManager->showSpyGauge(false);
    EventManager::s_eventManager->detach(16, this);
    CHudManager::displayOnMinimap(target, false, true);
    target->showHighlight(-1);
}

MissionConditionStayBetween::MissionConditionStayBetween(LevelObject* target, float maximum, float minimum)
    : target(target), maximum(maximum), minimum(minimum), failCause(-1), eventReceived(false)
{
    CHudManager* hud = CHudManager::s_hudManager;
    hud->useSpyBGInSpyGauge();
    hud->showSpyGauge(true);
    EventManager::s_eventManager->attach(16, this);
    this->target->showHighlight(0);
    CHudManager::displayOnMinimap(this->target, true, true);
}
