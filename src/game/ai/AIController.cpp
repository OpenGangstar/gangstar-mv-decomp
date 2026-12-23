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
class Behavior;

class BehaviorState {
public:
    BehaviorState();
    ~BehaviorState();
    void reset(const Behavior* behavior);

private:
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

std::basic_string<char, std::char_traits<char>,
                  glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > gDebugNPCWithID;
