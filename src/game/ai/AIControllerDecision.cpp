// Reconstructed from Miami retail assembly (no WCH counterpart).
// AIController keeps the current Behavior at +0x04. Its Decision stack holds
// up to 11 BehaviorState entries (8 bytes each) with the depth at +0x58.

class Behavior;

class BehaviorState {
public:
    void reset(const Behavior* behavior);

private:
    const Behavior* behavior;   // +0x00
    int elapsed;                // +0x04
};

class AIController {
public:
    class Decision {
    public:
        const BehaviorState* top() const;
        BehaviorState* top();
        bool push(const Behavior* behavior);
        bool pop();

    private:
        BehaviorState states[11];   // +0x00
        int count;                  // +0x58
    };

    void setBehavior(const Behavior* value);
    const Behavior* getBehavior() const;
    bool hasBehavior();

private:
    unsigned char unknown00[0x04];
    const Behavior* behavior;   // +0x04
};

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
