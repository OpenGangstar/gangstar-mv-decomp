// GSGameloftLogo.cpp: one source for the retail translation unit GSGameloftLogo.cpp (STT_FILE
// #1693, retail path Game/States/GSGameloftLogo.cpp), verified in got-tools-v3.7 per-TU mode
// (miami_tu_v1). It merges the former GSGameloftLogo.cpp (dtor hook), the GSGameloftLogo
// structors from GameStateStructors.cpp and the empty update/draw hooks from GameStateHooks.cpp.
// GSGameloftLogo::ctor and the static initializer are not matched yet.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/app/GSGameloftLogo.cpp, GSGameloftLogo.h and src/game/core/StateBase.h (license
// retained in ../rendering/WCH-LICENSE.txt).
// - The Miami state keeps an ASprite pointer at +4; its deleting virtual destructor is the second
//   entry at the resource's vtable address point.
// - Every destructor body is empty: only the inline StateBase destructor's vtable store survives.
// - StateBase's other hooks are retail WEAK, emitted with StateBase's vtable in GS3DStuff.cpp. They
//   are only declared here, so this file references them instead of emitting copies; no linked
//   byte changes.

class StateMachine;

class ASprite {
public:
    virtual ~ASprite();
};

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine*);
    virtual void dtor(const StateMachine*);
    virtual void pause(const StateMachine*);
    virtual void resume(const StateMachine*);
    virtual void update(StateMachine*);
    virtual void draw(const StateMachine*);
    virtual void draw2d(const StateMachine*);
    virtual void sleep(const StateMachine*);
    virtual void wakeup(const StateMachine*);
    virtual bool IsKindOf(int);
    virtual bool isDrawable();
};

class GSGameloftLogo : public StateBase {
public:
    GSGameloftLogo();
    virtual ~GSGameloftLogo();
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);

private:
    ASprite* resource;  // +4
};

GSGameloftLogo::GSGameloftLogo() : resource(0) {}

GSGameloftLogo::~GSGameloftLogo() {}

void GSGameloftLogo::dtor(const StateMachine*)
{
    delete resource;
    resource = 0;
}

void GSGameloftLogo::update(StateMachine*)
{
}

void GSGameloftLogo::draw(const StateMachine*)
{
}
