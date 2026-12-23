// StateMachine.cpp: one source for the retail translation unit StateMachine.cpp (STT_FILE #1004),
// verified in got-tools per-TU mode (miami_tu_v1). It merges the former units state-machine,
// state-machine-queries, state-machine-thunks and isleepable-destructor.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ai/StateMachine.cpp, src/game/ai/StateMachine.h and
// src/game/core/FrameInterfaces.h. See src/game/world/WCH-LICENSE.txt.
//
// Miami differences verified from retail assembly:
// - StateBase places isKindOf(int) at vtable slot 44 and isDrawable() at 48
//   (West Coast Hustle has them in the opposite order).
// - popState() queries isKindOf(5) on the outgoing state and calls
//   ResumeStateFromInterrupt() after resuming when that state was an
//   interrupt state.
// - update() updates every stacked state while StateMachine::s_isInMainMenu is set.
// - The destructor only releases the state vector's storage.
// The interface destructors are inline, so this file emits the WEAK IUpdatable,
// IDrawable and ISleepable vtables and destructors that retail keeps from it.
// _pushState() is not defined here; its near match and the inlined STLport growth path are in
// nonmatching/ai/StateMachineWakeupPushState.cpp: see nonmatching/ai/StateMachineWakeupPushState.md.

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

void CustomFree(void* pointer, int category);
void ResumeStateFromInterrupt();

class StateMachine;

// Partial interface; only the vtable order is relied on.
class StateBase {
public:
    virtual ~StateBase();                        // 0x00 / 0x04
    virtual void ctor(const StateMachine*);      // 0x08
    virtual void dtor(const StateMachine*);      // 0x0c
    virtual void pause(const StateMachine*);     // 0x10
    virtual void resume(const StateMachine*);    // 0x14
    virtual void update(StateMachine*);          // 0x18
    virtual void draw(const StateMachine*);      // 0x1c
    virtual void draw2d(const StateMachine*);    // 0x20
    virtual void sleep(const StateMachine*);     // 0x24
    virtual void wakeup(const StateMachine*);    // 0x28
    virtual bool isKindOf(int);                  // 0x2c
    virtual bool isDrawable();                   // 0x30

    static bool s_musicPlaying;
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable() {}
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class ISleepable {
public:
    virtual ~ISleepable() {}
    virtual void sleep() = 0;
    virtual void wakeup() = 0;
};

// STLport vector<StateBase*> storage (+0x0c first, +0x10 last, +0x14 limit).
struct StateStack {
    StateBase** first;
    StateBase** last;
    StateBase** limit;

    ~StateStack()
    {
        if (first)
            CustomFree(first, 0);
    }

    StateBase** begin() const { return first; }
    StateBase** end() const { return last; }
    unsigned int size() const { return last - first; }
    StateBase* back() const { return last[-1]; }
    StateBase* operator[](unsigned int n) const { return first[n]; }
};

class StateMachine : public IUpdatable, public IDrawable, public ISleepable {
public:
    StateMachine();
    void _trace(const char* message) const;
    double getTimeStamp() const;
    virtual ~StateMachine();
    virtual void update(double timestamp);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;
    virtual void sleep();
    virtual void wakeup();
    bool isDrawable();
    void recurseDraw() const;
    void popState();
    void _pushState(StateBase* value);
    void _switchState(StateBase* value);

    static bool s_isInMainMenu;

private:
    StateStack states;          // +0x0c
    double timestamp;           // +0x18
    mutable int drawIndex;      // +0x20
    mutable bool drawing;       // +0x24
};

typedef char StateMachineExtent[sizeof(StateMachine) == 40 ? 1 : -1];

bool StateBase::s_musicPlaying;
bool StateMachine::s_isInMainMenu;

void StateMachine::recurseDraw() const
{
    if (drawing) {
        int previous = drawIndex;
        if (drawIndex == -1) drawIndex = states.size() - 1;
        if (drawIndex) {
            --drawIndex;
            states.first[drawIndex]->draw(this);
        }
        drawIndex = previous;
    }
}

bool StateMachine::isDrawable()
{
    return states.size() && states.back()->isDrawable();
}

void StateMachine::draw() const
{
    if (states.size()) {
        drawing = true;
        states.back()->draw(this);
        drawing = false;
    }
}

void StateMachine::draw2d() const
{
    if (states.size()) {
        drawing = true;
        states.back()->draw2d(this);
        drawing = false;
    }
}

int StateMachine::getDrawingLayer() const { return -1; }

class ReverseStateIterator {
    StateBase** current;
public:
    explicit ReverseStateIterator(StateBase** value) : current(value) {}
    StateBase** base() const { return current; }
    StateBase*& operator*() const { StateBase** copy = current; return *--copy; }
    ReverseStateIterator& operator++() { --current; return *this; }
};

static inline bool operator!=(const ReverseStateIterator& a, const ReverseStateIterator& b)
{
    return a.base() != b.base();
}

void StateMachine::sleep()
{
    for (ReverseStateIterator it(states.last); it != ReverseStateIterator(states.first); ++it)
        (*it)->sleep(this);
}

void StateMachine::wakeup()
{
    for (StateBase** it = states.begin(); it != states.end(); ++it)
        (*it)->wakeup(this);
}

void StateMachine::popState()
{
    if (states.size()) {
        bool interrupt = states.back()->isKindOf(5);
        states.back()->dtor(this);
        delete states.back();
        --states.last;
        if (states.size()) states.back()->resume(this);
        if (interrupt) ResumeStateFromInterrupt();
    }
}

void StateMachine::_switchState(StateBase* value)
{
    while (states.size()) {
        states.back()->dtor(this);
        delete states.back();
        --states.last;
    }
    _pushState(value);
}

void StateMachine::_trace(const char*) const {}

double StateMachine::getTimeStamp() const { return timestamp; }

// Miami: in the main menu every stacked state is updated, bottom first.
void StateMachine::update(double value)
{
    timestamp = value;
    if (states.size()) {
        if (s_isInMainMenu) {
            // Separate counter and index: GCC keeps both registers as retail does.
            for (unsigned int n = 0, i = 0; n < states.size(); i = ++n)
                states[i]->update(this);
        } else {
            states.back()->update(this);
        }
    }
}

StateMachine::StateMachine()
    : states(), timestamp(0.0), drawIndex(-1), drawing(false)
{
}

// Miami's destructor only releases the state vector's storage.
StateMachine::~StateMachine()
{
}
