// Reconstructed from Miami retail assembly (no WCH counterpart).
// Layout matches AIControllerDecision.cpp.

class Behavior;

class BehaviorState {
public:
    BehaviorState();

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
};

AIController::Decision::Decision()
{
    count = 0;
}
