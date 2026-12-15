// Reconstructed from Miami retail assembly (no WCH counterpart).
// A Behavior has two child lists (counts at +0x0c/+0x10, arrays at
// +0x14/+0x18), script ids at +0x30..+0x38 resolved into +0x1c..+0x24, and a
// parent behavior id/pointer at +0x28/+0x2c. Virtual slot 0 is canEnter.

class LevelObject;
class Behavior;

class Script {
public:
    enum eType { TYPE_0 = 0, TYPE_1 = 1 };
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
    struct Child {
        int behaviorId;         // +0x00
        int scriptId;           // +0x04
        Behavior* behavior;     // +0x08
        int* predicate;         // +0x0c
        Script* transition;     // +0x10
    };

    virtual bool canEnter(const LevelObject* object) const;

    const Child* resolveChild(const LevelObject* object, int list) const;
    void resolveScripts();
    void resolveChildren();

private:
    unsigned char unknown04[0x0c - 0x04];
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
