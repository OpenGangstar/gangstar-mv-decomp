// Reconstructed from Miami retail assembly (no WCH counterpart).
// AIController owns two pairs of Decision stacks (92 bytes each) with their
// active indices and pointers to the first stack of each pair.

class LevelObject;
class Behavior;

class BehaviorState {
public:
    BehaviorState();
    ~BehaviorState();

private:
    const Behavior* behavior;   // +0x00
    int elapsed;                // +0x04
};

class AIController {
public:
    class Decision {
    public:
        Decision();

    private:
        BehaviorState states[11];   // +0x00
        int count;                  // +0x58
    };

    AIController(LevelObject* owner);
    ~AIController();

private:
    LevelObject* owner;             // +0x000
    const Behavior* behavior;       // +0x004
    Decision primary[2];            // +0x008
    int primaryIndex;               // +0x0c0
    Decision secondary[2];          // +0x0c4
    int secondaryIndex;             // +0x17c
    Decision* secondaryStacks;      // +0x180
    Decision* primaryStacks;        // +0x184
};

AIController::AIController(LevelObject* value)
    : owner(value), behavior(0), primaryIndex(0), secondaryIndex(0)
{
    primaryStacks = primary;
    secondaryStacks = secondary;
}

AIController::~AIController()
{
}
