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

class GSIGP : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSIGP();
    virtual ~GSIGP();
};

GSIGP::GSIGP() {}

GSIGP::~GSIGP() {}

// GSMoviePlayer's constructors and destructors are defined in GSMoviePlayer.cpp (its
// retail TU).

class GSSplash : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSSplash();
    virtual ~GSSplash();
};

GSSplash::GSSplash() {}

GSSplash::~GSSplash() {}
