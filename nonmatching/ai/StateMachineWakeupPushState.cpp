// NONMATCHING: _pushState() (vector growth clamp).
// The matched wakeup() reads the vector through begin()/end() accessors. The other functions here are verified EXACT in src/game/ai/StateMachine.cpp.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ai/StateMachine.cpp:31 and src/game/ai/StateMachine.h.
// See src/game/world/WCH-LICENSE.txt.
//
// Miami differences verified from retail assembly:
// - StateBase places isKindOf(int) at vtable slot 44 and isDrawable() at 48
//   (West Coast Hustle has them in the opposite order).
// - popState() queries isKindOf(5) on the outgoing state and calls
//   ResumeStateFromInterrupt() after resuming when that state was an
//   interrupt state.
// - The STLport vector<StateBase*> growth path is inlined into _pushState()
//   using the CustomAlloc/CustomFree allocator.

extern "C" void* memmove(void*, const void*, unsigned int);
void* CustomAlloc(unsigned int size);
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
};

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class ISleepable {
public:
    virtual ~ISleepable();
    virtual void sleep() = 0;
    virtual void wakeup() = 0;
};

template <class T> static inline const T& maxOf(const T& a, const T& b) { return a < b ? b : a; }

// STLport vector<StateBase*> storage (+0x0c first, +0x10 last, +0x14 limit).
struct StateStack {
    StateBase** first;
    StateBase** last;
    StateBase** limit;

    unsigned int size() const { return last - first; }
    StateBase* back() const { return last[-1]; }

    void insertOverflow(StateBase** position, StateBase* const& value)
    {
        unsigned int count = size();
        unsigned int length = count + (count > 1 ? count : 1);
        StateBase** replacement = static_cast<StateBase**>(CustomAlloc(length * sizeof(StateBase*)));
        unsigned int bytes = reinterpret_cast<char*>(position) - reinterpret_cast<char*>(first);
        StateBase** cursor = replacement;
        if (bytes)
            cursor = reinterpret_cast<StateBase**>(
                static_cast<char*>(memmove(replacement, first, bytes)) + bytes);
        *cursor++ = value;
        CustomFree(first, 0);
        first = replacement;
        last = cursor;
        limit = replacement + length;
    }

    void push_back(StateBase* const& value)
    {
        if (last != limit) {
            *last = value;
            ++last;
        } else {
            insertOverflow(last, value);
        }
    }
};

class StateMachine : public IUpdatable, public IDrawable, public ISleepable {
public:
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

private:
    StateStack states;          // +0x0c
    double timestamp;           // +0x18
    mutable int drawIndex;      // +0x20
    mutable bool drawing;       // +0x24
};

typedef char StateMachineExtent[sizeof(StateMachine) == 40 ? 1 : -1];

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
    for (StateBase** it = states.first; it != states.last; ++it)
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

void StateMachine::_pushState(StateBase* value)
{
    if (states.size()) states.back()->pause(this);
    states.push_back(value);
    states.back()->ctor(this);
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
