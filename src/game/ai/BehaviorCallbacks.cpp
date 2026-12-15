// Reconstructed from Miami retail assembly (no WCH counterpart).
// A Behavior has enter/exit predicates (+0x04/+0x08), enter/update/exit
// scripts (+0x1c/+0x20/+0x24) and an optional native listener at +0x2c.

class LevelObject;

class Predicate {
public:
    static bool evaluate(int*& program, const LevelObject* object, bool flag);
};

class Script {
public:
    enum eState { STATE_0 = 0, STATE_2 = 2 };
    void reset(eState state);
    void update(int elapsed);

    unsigned char unknown00[0x14];
    LevelObject* owner;     // +0x14
};

class BehaviorListener {
public:
    virtual bool canEnter(const LevelObject* object);           // +0
    virtual bool canExit(const LevelObject* object);            // +4
    virtual void onEnter(LevelObject* object);                  // +8
    virtual void onUpdate(LevelObject* object, int elapsed);    // +12
    virtual void onExit(LevelObject* object);                   // +16
};

class Behavior {
public:
    bool canExit(const LevelObject* object) const;
    bool canEnter(const LevelObject* object) const;
    void exit(LevelObject* object) const;
    void update(LevelObject* object, int elapsed) const;
    void enter(LevelObject* object) const;

private:
    unsigned char unknown00[0x04];
    int* enterPredicate;            // +0x04
    int* exitPredicate;             // +0x08
    unsigned char unknown0c[0x1c - 0x0c];
    Script* enterScript;            // +0x1c
    Script* updateScript;           // +0x20
    Script* exitScript;             // +0x24
    unsigned char unknown28[0x2c - 0x28];
    BehaviorListener* listener;     // +0x2c
};

bool Behavior::canExit(const LevelObject* object) const
{
    int* program = exitPredicate;
    if (program && !Predicate::evaluate(program, object, false))
        return false;
    if (listener)
        return listener->canExit(object);
    return true;
}

bool Behavior::canEnter(const LevelObject* object) const
{
    int* program = enterPredicate;
    if (program && !Predicate::evaluate(program, object, false))
        return false;
    if (listener)
        return listener->canEnter(object);
    return true;
}

void Behavior::exit(LevelObject* object) const
{
    if (exitScript) {
        exitScript->reset(Script::STATE_2);
        exitScript->owner = object;
        exitScript->update(0);
        exitScript->reset(Script::STATE_0);
    }
    if (listener)
        listener->onExit(object);
}

void Behavior::update(LevelObject* object, int elapsed) const
{
    if (updateScript) {
        updateScript->reset(Script::STATE_2);
        updateScript->owner = object;
        updateScript->update(elapsed);
        updateScript->reset(Script::STATE_0);
    }
    if (listener)
        listener->onUpdate(object, elapsed);
}

void Behavior::enter(LevelObject* object) const
{
    if (enterScript) {
        enterScript->reset(Script::STATE_2);
        enterScript->owner = object;
        enterScript->update(0);
        enterScript->reset(Script::STATE_0);
    }
    if (listener)
        listener->onEnter(object);
}
