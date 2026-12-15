// Reconstructed from Miami retail assembly (no WCH counterpart).

class Behavior;

class BehaviorManager {
public:
    BehaviorManager();
    Behavior* getBehavior(int index) const;

private:
    int count;              // +0x00
    Behavior** behaviors;   // +0x04
};

BehaviorManager::BehaviorManager()
{
    count = 0;
    behaviors = 0;
}

Behavior* BehaviorManager::getBehavior(int index) const
{
    Behavior** list = behaviors;
    Behavior* result = 0;
    if (index >= 0 && list && index < count)
        result = list[index];
    return result;
}
