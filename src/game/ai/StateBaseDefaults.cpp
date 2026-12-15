// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ai/StateMachine.cpp. See src/game/world/WCH-LICENSE.txt.
// Miami StateBase default hooks are empty; IsKindOf returns false.
// Declared non-virtual here so this unit emits no vtable.

class StateMachine;

class StateBase {
public:
    void ctor(const StateMachine* machine);
    void dtor(const StateMachine* machine);
    void pause(const StateMachine* machine);
    void resume(const StateMachine* machine);
    void update(StateMachine* machine);
    void draw(const StateMachine* machine);
    void draw2d(const StateMachine* machine);
    void sleep(const StateMachine* machine);
    void wakeup(const StateMachine* machine);
    bool IsKindOf(int kind);
};

void StateBase::ctor(const StateMachine*) {}
void StateBase::dtor(const StateMachine*) {}
void StateBase::pause(const StateMachine*) {}
void StateBase::resume(const StateMachine*) {}
void StateBase::update(StateMachine*) {}
void StateBase::draw(const StateMachine*) {}
void StateBase::draw2d(const StateMachine*) {}
void StateBase::sleep(const StateMachine*) {}
void StateBase::wakeup(const StateMachine*) {}
bool StateBase::IsKindOf(int) { return false; }
