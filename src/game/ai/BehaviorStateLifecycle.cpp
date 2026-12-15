// Reconstructed from Miami retail assembly (no WCH counterpart).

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

BehaviorState::BehaviorState()
{
    behavior = 0;
    elapsed = 0;
}

BehaviorState::~BehaviorState()
{
}

void BehaviorState::reset(const Behavior* value)
{
    behavior = value;
    elapsed = 0;
}
