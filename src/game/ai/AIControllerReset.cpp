// Reconstructed from Miami retail assembly (no WCH counterpart).
// Layout matches AIControllerLifecycle.cpp: index +0x0c0 selects a stack in
// the array at +0x180; index +0x17c selects one in the array at +0x184.

class Behavior;

class BehaviorState {
    const Behavior* behavior;
    int elapsed;
};

class AIController {
public:
    class Decision {
    public:
        bool pop();

        BehaviorState states[11];   // +0x00
        int count;                  // +0x58
    };

    void reset();

private:
    unsigned char unknown000[0x0c0];
    int stackIndex;                 // +0x0c0
    unsigned char unknown0c4[0x17c - 0x0c4];
    int subStackIndex;              // +0x17c
    Decision* stacks;               // +0x180
    Decision* subStacks;            // +0x184
};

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
