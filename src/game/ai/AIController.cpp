// AIController.cpp: one source for the retail translation unit AIController.cpp
// (STT_FILE #4518, Game/AI), verified in per-TU mode (miami_tu_v1). It merges the former
// units AIControllerDecision.cpp, AIControllerReset.cpp, AIControllerLifecycle.cpp and
// AIControllerDecisionCtor.cpp on one class view. Functions appear in retail address order.
// Not reconstructed here yet: update (nonmatching/ai/AIControllerUpdate.md).
//
// Reconstructed from Miami retail assembly (no WCH counterpart). AIController keeps its
// owner at +0x000 and the current Behavior at +0x004, then two pairs of Decision stacks
// (92 bytes each) with their active indices and pointers to the first stack of each pair.
// Each Decision stack holds up to 11 BehaviorState entries (8 bytes each) with the depth at
// +0x58. reset() walks the stacks reached through +0x180 with the index at +0x0c0, and the
// stacks reached through +0x184 with the index at +0x17c.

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

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}
namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator;
}
}

// STLport's string with its 16-byte short buffer; only the default constructor is observed here.
namespace std {
template <class T> class char_traits;
template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string() : finish(buffer), endOfStorage(buffer + 16) { buffer[0] = 0; }
    ~basic_string();

private:
    T buffer[16];
    T* finish;                  // +0x10
    T* endOfStorage;            // +0x14
};
}

class LevelObject;

class Behavior {
public:
    struct Child {
        int behaviorId;             // +0x00
        int scriptId;               // +0x04
        const Behavior* behavior;   // +0x08
        int* predicate;             // +0x0c
        void* transition;           // +0x10

        void applyTransition(LevelObject* object) const;
    };

    virtual bool canEnter(const LevelObject* object) const;
    virtual bool canExit(const LevelObject* object) const;
    virtual void enter(LevelObject* object) const;
    virtual void update(LevelObject* object, int elapsed) const;
    virtual void exit(LevelObject* object) const;

    const Child* resolveChild(const LevelObject* object, int list) const;
};

class BehaviorState {
public:
    BehaviorState();
    ~BehaviorState();
    void reset(const Behavior* behavior);

private:
    friend class AIController;

    const Behavior* behavior;   // +0x00
    int elapsed;                // +0x04
};

class AIController {
public:
    class Decision {
    public:
        Decision();

        const BehaviorState* top() const;
        BehaviorState* top();
        bool push(const Behavior* behavior);
        bool pop();

        BehaviorState states[11];   // +0x00
        int count;                  // +0x58
    };

    AIController(LevelObject* owner);
    ~AIController();

    void setBehavior(const Behavior* value);
    const Behavior* getBehavior() const;
    bool hasBehavior();
    void reset();
    void update(int elapsed);

private:
    LevelObject* owner;             // +0x000
    const Behavior* behavior;       // +0x004
    Decision primary[2];            // +0x008
    int stackIndex;                 // +0x0c0
    Decision secondary[2];          // +0x0c4
    int subStackIndex;              // +0x17c
    Decision* stacks;               // +0x180, set to secondary
    Decision* subStacks;            // +0x184, set to primary
};

// ---------------------------------------------------------------------------
// Bodies, retail address order.

const BehaviorState* AIController::Decision::top() const
{
    return count > 0 ? &states[count - 1] : 0;
}

BehaviorState* AIController::Decision::top()
{
    return count > 0 ? &states[count - 1] : 0;
}

void AIController::setBehavior(const Behavior* value) { behavior = value; }
const Behavior* AIController::getBehavior() const { return behavior; }
bool AIController::hasBehavior() { return behavior != 0; }

bool AIController::Decision::push(const Behavior* value)
{
    if (count > 10)
        return false;
    states[count++].reset(value);
    return true;
}

bool AIController::Decision::pop()
{
    if (count <= 0)
        return false;
    states[count - 1].reset(0);
    --count;
    return true;
}

void AIController::reset()
{
    while (stackIndex != 0) {
        while (stacks[stackIndex - 1].count != 0)
            stacks[stackIndex - 1].pop();
        --stackIndex;
    }
    while (subStacks[subStackIndex].count > 0)
        subStacks[subStackIndex].pop();
    subStackIndex = 0;
}

// Inferred: an object with an empty inline constructor. Its label keeps the test after the copy loop
// apart from the loop's exits, as in retail.
struct ResumeScope {
    ResumeScope() {}
};

// Inferred only from the branch estimates that retail's block order needs; retail holds no
// trace of these names. GCC inlines the empty function after it has estimated the branches,
// so a call leaves no code but makes its branch less likely.
template <typename T>
struct AIControllerTrace {
    static void event() {}
};
extern template struct AIControllerTrace<int>;

static inline void trace(void (*event)())
{
    event();
}

// Rebuilds the decision stacks into subStacks, reusing last frame's stack while its root
// behavior is unchanged, leaves the behaviors that were dropped, updates the active ones
// and swaps the two sets.
void AIController::update(int elapsed)
{
    const Behavior* next = 0;
    if (behavior && behavior->canEnter(owner))
        next = behavior;

    while (next && subStackIndex < 2) {
        const Behavior::Child* child = 0;
        int running;
        int level = 0;
        if (stackIndex > subStackIndex) {
            const Behavior* root = stacks[subStackIndex].states[0].behavior;
            if (next == root) {
                subStacks[subStackIndex] = stacks[subStackIndex];
                const Behavior* last = 0;
                level = subStacks[subStackIndex].count;
                running = level;
                while (running > 0) {
                    --running;
                    last = subStacks[subStackIndex].states[running].behavior;
                    if (!last->canExit(owner)) {
                        level = running + 1;
                        break;
                    }
                    level = running;
                }
                ResumeScope scope;
                if (level != 0) {
                    child = last->resolveChild(owner, 0);
                    next = child ? child->behavior : 0;
                }
            }
        }

        while (next && level <= 10) {
            const Behavior* current = subStacks[subStackIndex].states[level].behavior;
            if (next != current) {
                while (subStacks[subStackIndex].count > level) {
                    subStacks[subStackIndex].top()->behavior->exit(owner);
                    subStacks[subStackIndex].pop();
                }
                if (child)
                    child->applyTransition(owner);
                next->enter(owner);
                subStacks[subStackIndex].push(next);
            }
            child = next->resolveChild(owner, 0);
            if (child) {
                next = child->behavior;
            } else {
                trace(AIControllerTrace<int>::event); // Inferred.
                next = 0;
            }
            ++level;
        }

        while (subStacks[subStackIndex].count > level) {
            subStacks[subStackIndex].top()->behavior->exit(owner);
            subStacks[subStackIndex].pop();
        }

        child = 0;
        level = subStacks[subStackIndex].count - 1;
        if (level > 0) {
            for (;;) {
                child = subStacks[subStackIndex].states[level].behavior->resolveChild(owner, 1);
                --level;
                if (level <= 0)
                    break;
                if (!child)
                    continue;
                trace(AIControllerTrace<int>::event); // Inferred.
                break;
            }
        }
        next = child ? child->behavior : 0;
        ++subStackIndex;
    }

    while (subStackIndex < stackIndex) {
        while (stacks[stackIndex - 1].count != 0) {
            stacks[stackIndex - 1].top()->behavior->exit(owner);
            stacks[stackIndex - 1].pop();
        }
        --stackIndex;
    }
    while (stackIndex != 0) {
        while (stacks[stackIndex - 1].count != 0)
            stacks[stackIndex - 1].pop();
        --stackIndex;
    }

    for (int i = 0; i < subStackIndex; ++i) {
        for (int j = 0; j < subStacks[i].count; ++j)
            subStacks[i].states[j].behavior->update(owner, elapsed);
    }

    Decision* previous = stacks;
    stacks = subStacks;
    subStacks = previous;
    stackIndex = subStackIndex;
    subStackIndex = 0;
}

AIController::Decision::Decision()
{
    count = 0;
}

AIController::AIController(LevelObject* value)
    : owner(value), behavior(0), stackIndex(0), subStackIndex(0)
{
    subStacks = primary;
    stacks = secondary;
}

AIController::~AIController()
{
}

bool gDebugPlayerAI;
bool gDebugNPCAI;
std::basic_string<char, std::char_traits<char>,
                  glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > gDebugNPCWithID;
bool gDebugOnlyNPCWithID;
