// Reconstructed from Miami retail assembly. LevelObject, Character, Script and
// FactionsManager are minimal partial views. LevelObject uses real virtual
// dispatch; slots that are not observed here are placeholders.

class LevelObject {
public:
#define LEVEL_OBJECT_SLOT(n) virtual void unobservedSlot##n();
    LEVEL_OBJECT_SLOT(0) LEVEL_OBJECT_SLOT(1) LEVEL_OBJECT_SLOT(2) LEVEL_OBJECT_SLOT(3)
    LEVEL_OBJECT_SLOT(4) LEVEL_OBJECT_SLOT(5) LEVEL_OBJECT_SLOT(6) LEVEL_OBJECT_SLOT(7)
    LEVEL_OBJECT_SLOT(8)
    virtual void setTarget(LevelObject* target);           // +36
    LEVEL_OBJECT_SLOT(10) LEVEL_OBJECT_SLOT(11) LEVEL_OBJECT_SLOT(12) LEVEL_OBJECT_SLOT(13)
    virtual void setAnimationFlag(int flag, bool enabled); // +56
#undef LEVEL_OBJECT_SLOT

    unsigned char unobserved004[0x598 - 0x4];
    int faction; // +0x598
};

class Character : public LevelObject {
public:
    bool isPlayer() const;

    unsigned char unobserved59c[0x64c - 0x59c];
    LevelObject* attackTarget; // +0x64c
    unsigned char unobserved650[0x6d8 - 0x650];
    int attackMode;            // +0x6d8
};

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
};

class FactionsManager {
public:
    static FactionsManager* getInstance();
    int getReputationLevel(int faction, int otherFaction);
    void setReputationLevel(int faction, int otherFaction, int level);
    void lowerReputation(int faction, int otherFaction);
};

class Script {
public:
    LevelObject* findObject(const char* name) const;
};

namespace ScriptCommands {

class ActorAttack {
public:
    void revert();
    void setup();

private:
    const void* dispatch;
    Script* script;          // +4
    unsigned char unobserved08[0x10 - 0x8];
    int attackMode;          // +0x10
    unsigned char unobserved14[0x18 - 0x14];
    const char* actorName;   // +0x18
    unsigned char unobserved1c[0x20 - 0x1c];
    const char* targetName;  // +0x20
    int savedReputation;     // +0x24
};

void ActorAttack::revert()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    LevelObject* target = script->findObject(targetName);
    actor->setTarget(0);
    if (target && !actor->isPlayer()) {
        if (GameObjectManager::isCharacter(target))
            FactionsManager::getInstance()->setReputationLevel(actor->faction, target->faction, savedReputation);
        actor->attackTarget = 0;
        actor->setAnimationFlag(111, false);
        actor->attackMode = 0;
    }
}

void ActorAttack::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    LevelObject* target = script->findObject(targetName);
    if (target) {
        actor->setTarget(target);
        if (!actor->isPlayer()) {
            if (GameObjectManager::isCharacter(target)) {
                savedReputation = FactionsManager::getInstance()->getReputationLevel(actor->faction, target->faction);
                FactionsManager::getInstance()->lowerReputation(actor->faction, target->faction);
            }
            actor->attackMode = attackMode;
        }
        actor->attackTarget = target;
        actor->setAnimationFlag(111, true);
    } else {
        actor->setTarget(0);
        actor->attackTarget = target;
        actor->setAnimationFlag(111, false);
    }
}

} // namespace ScriptCommands
