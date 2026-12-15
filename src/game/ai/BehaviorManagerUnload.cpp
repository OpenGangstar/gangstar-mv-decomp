// Reconstructed from Miami retail assembly (no WCH counterpart).
// Behaviors are deleted through their virtual deleting destructor (slot 6).

class Behavior {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual ~Behavior();    // +20 complete, +24 deleting
    void resolveScripts();
};

class BehaviorManager {
public:
    ~BehaviorManager();
    void unload();
    void resolveScripts();

private:
    int count;              // +0x00
    Behavior** behaviors;   // +0x04
};

void BehaviorManager::unload()
{
    for (int i = 0; i < count; ++i) {
        if (behaviors[i])
            delete behaviors[i];
    }
    if (behaviors)
        delete[] behaviors;
    behaviors = 0;
}

void BehaviorManager::resolveScripts()
{
    for (int i = 0; i < count; ++i)
        behaviors[i]->resolveScripts();
}
