// Constructors and complete/base destructors of the Miami game states.
// Adapted from gangstar-wch-decomp 69988911, src/game/core/StateBase.h and the
// app/GS*.cpp state files. See src/game/world/WCH-LICENSE.txt.
// Every destructor body is empty: only the inline StateBase destructor's vtable
// store survives. Vtables are defined with the states' key functions elsewhere.

class StateMachine;
class Vehicle;
class AnimObject;

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine*);
};

class GSFade : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSFade();
    virtual ~GSFade();

private:
    int phase;         // +4
    int duration;      // +8
    int remaining;     // +12
    Vehicle* vehicle;  // +16
};

GSFade::GSFade() : duration(0), remaining(0) {}

GSFade::~GSFade() {}

class GSFailure : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSFailure();
    virtual ~GSFailure();

private:
    AnimObject* animation;  // +4
    int timer;              // +8
    int unknown12;          // +12
};

GSFailure::GSFailure() : animation(0), timer(0), unknown12(0) {}

GSFailure::~GSFailure() {}

class GSGameloftLogo : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSGameloftLogo();
    virtual ~GSGameloftLogo();

private:
    int unknown4;
};

GSGameloftLogo::GSGameloftLogo() : unknown4(0) {}

GSGameloftLogo::~GSGameloftLogo() {}

class GSIGP : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSIGP();
    virtual ~GSIGP();
};

GSIGP::GSIGP() {}

GSIGP::~GSIGP() {}

class GSInterruptLoading : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSInterruptLoading();
    virtual ~GSInterruptLoading();

    static bool IsLoading;
};

GSInterruptLoading::GSInterruptLoading()
{
    IsLoading = true;
}

GSInterruptLoading::~GSInterruptLoading()
{
    IsLoading = false;
}

class GSMinisave : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSMinisave();
    virtual ~GSMinisave();

private:
    int unknown4;
    int unknown8;
    int unknown12;
    int unknown16;
};

GSMinisave::GSMinisave() : unknown4(0), unknown8(0), unknown12(0), unknown16(0) {}

GSMinisave::~GSMinisave() {}

class GSMoviePlayer : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSMoviePlayer();
    virtual ~GSMoviePlayer();

private:
    int unknown4;
    int unknown8;
    bool unknown12;
    bool unknown13;
    int unknown16;
};

GSMoviePlayer::GSMoviePlayer()
    : unknown4(0), unknown8(0), unknown12(false), unknown13(false), unknown16(0)
{
}

GSMoviePlayer::~GSMoviePlayer() {}

class GSSplash : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSSplash();
    virtual ~GSSplash();
};

GSSplash::GSSplash() {}

GSSplash::~GSSplash() {}
