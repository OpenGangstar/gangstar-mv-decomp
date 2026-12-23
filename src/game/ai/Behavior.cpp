// Behavior.cpp: one source for the retail translation unit Behavior.cpp (STT_FILE #4542),
// verified in got-tools per-TU mode (miami_tu_v1). It merges the former per-function units
// BehaviorChild.cpp, BehaviorChildOps.cpp, BehaviorResolve.cpp and BehaviorCallbacks.cpp, and
// misc-2's Behavior destructors.
//
// Reconstructed from Miami retail assembly (no WCH counterpart).
// A Behavior has enter/exit predicates (+0x04/+0x08), two child lists (counts at
// +0x0c/+0x10, arrays at +0x14/+0x18), enter/update/exit scripts (+0x1c..+0x24) resolved
// from the script ids at +0x30..+0x38, and a parent behavior id/pointer at +0x28/+0x2c.
// The parent receives every callback through the virtual interface (slots canEnter,
// canExit, enter, update, exit, then the destructor). Field names are provisional.

class LevelObject;
class Behavior;

class Script {
public:
    enum eState { STATE_0 = 0, STATE_2 = 2 };
    enum eType { TYPE_0 = 0, TYPE_1 = 1 };
    void reset(eState state);
    void update(int elapsed);

    unsigned char unknown00[0x14];
    LevelObject* owner;     // +0x14
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    Script* getScript(int id, Script::eType type) const;
};

class BehaviorManager {
public:
    static BehaviorManager* getInstance();
    Behavior* getBehavior(int index) const;
};

class Predicate {
public:
    static bool evaluate(int*& program, const LevelObject* object, bool flag);
};

class Behavior {
public:
    class Child {
    public:
        Child();
        ~Child();
        void applyTransition(LevelObject* object) const;

        int behaviorId;         // +0x00
        int scriptId;           // +0x04
        Behavior* behavior;     // +0x08
        int* predicate;         // +0x0c
        Script* transition;     // +0x10
    };

    virtual bool canEnter(const LevelObject* object) const;
    virtual bool canExit(const LevelObject* object) const;
    virtual void enter(LevelObject* object) const;
    virtual void update(LevelObject* object, int elapsed) const;
    virtual void exit(LevelObject* object) const;
    virtual ~Behavior();

    const Child* resolveChild(const LevelObject* object, int list) const;
    void resolveScripts();
    void resolveChildren();

private:
    int* enterPredicate;        // +0x04
    int* exitPredicate;         // +0x08
    int childCount[2];          // +0x0c
    Child** children[2];        // +0x14
    Script* enterScript;        // +0x1c
    Script* updateScript;       // +0x20
    Script* exitScript;         // +0x24
    int parentId;               // +0x28
    Behavior* parent;           // +0x2c
    int enterScriptId;          // +0x30
    int updateScriptId;         // +0x34
    int exitScriptId;           // +0x38
};

Behavior::Child::Child()
{
    behaviorId = -1;
    scriptId = -1;
    behavior = 0;
    predicate = 0;
    transition = 0;
}

const Behavior::Child* Behavior::resolveChild(const LevelObject* object, int list) const
{
    for (int i = 0; i < childCount[list]; ++i) {
        int* program = children[list][i]->predicate;
        if ((!program || Predicate::evaluate(program, object, false)) &&
            children[list][i]->behavior->canEnter(object))
            return children[list][i];
    }
    return parent ? parent->resolveChild(object, list) : 0;
}

bool Behavior::canExit(const LevelObject* object) const
{
    int* program = exitPredicate;
    if (program && !Predicate::evaluate(program, object, false))
        return false;
    if (parent)
        return parent->canExit(object);
    return true;
}

bool Behavior::canEnter(const LevelObject* object) const
{
    int* program = enterPredicate;
    if (program && !Predicate::evaluate(program, object, false))
        return false;
    if (parent)
        return parent->canEnter(object);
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
    if (parent)
        parent->exit(object);
}

void Behavior::update(LevelObject* object, int elapsed) const
{
    if (updateScript) {
        updateScript->reset(Script::STATE_2);
        updateScript->owner = object;
        updateScript->update(elapsed);
        updateScript->reset(Script::STATE_0);
    }
    if (parent)
        parent->update(object, elapsed);
}

void Behavior::enter(LevelObject* object) const
{
    if (enterScript) {
        enterScript->reset(Script::STATE_2);
        enterScript->owner = object;
        enterScript->update(0);
        enterScript->reset(Script::STATE_0);
    }
    if (parent)
        parent->enter(object);
}

void Behavior::Child::applyTransition(LevelObject* object) const
{
    if (transition) {
        transition->reset(Script::STATE_2);
        transition->owner = object;
        transition->update(0);
        transition->reset(Script::STATE_0);
    }
}

void Behavior::resolveScripts()
{
    ScriptManager* manager = ScriptManager::getInstance();
    if (enterScriptId != -1)
        enterScript = manager->getScript(enterScriptId, Script::TYPE_1);
    if (updateScriptId != -1)
        updateScript = manager->getScript(updateScriptId, Script::TYPE_1);
    if (exitScriptId != -1)
        exitScript = manager->getScript(exitScriptId, Script::TYPE_1);
    for (int list = 0; list < 2; ++list) {
        for (int i = 0; i < childCount[list]; ++i) {
            Child* child = children[list][i];
            if (child->scriptId != -1)
                child->transition = manager->getScript(child->scriptId, Script::TYPE_1);
        }
    }
}

void Behavior::resolveChildren()
{
    BehaviorManager* manager = BehaviorManager::getInstance();
    for (int list = 0; list < 2; ++list) {
        for (int i = 0; i < childCount[list]; ++i) {
            Child* child = children[list][i];
            child->behavior = manager->getBehavior(child->behaviorId);
        }
    }
    if (parentId != -1)
        parent = manager->getBehavior(parentId);
}

Behavior::Child::~Child()
{
    if (predicate)
        delete[] predicate;
    predicate = 0;
}

Behavior::~Behavior()
{
    for (int list = 0; list < 2; list++) {
        for (int i = 0; i < childCount[list]; i++) {
            Child*& child = children[list][i];
            delete child;
            child = 0;
        }
        delete[] children[list];
        children[list] = 0;
    }
    delete[] enterPredicate;
    enterPredicate = 0;
    delete[] exitPredicate;
    exitPredicate = 0;
}
