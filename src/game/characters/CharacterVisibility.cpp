// Character::show and Character::hide. (Player::setCollisionMask is in Player.cpp.)
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only: vtables are modelled as dispatch structs, so no
// vtable is emitted; slot and field names are provisional.

class LevelObject;
class Character;

struct SceneNode;
struct SceneNodeDispatch {
    void* unknown0[18];
    void (*setVisible)(SceneNode*, bool); // +72
};
struct SceneNode {
    const SceneNodeDispatch* dispatch;
};

struct ObjectRegistry;
struct ObjectRegistryDispatch {
    void* unknown0[3];
    void (*remove)(ObjectRegistry*, Character*); // +12
};
struct ObjectRegistry {
    const ObjectRegistryDispatch* dispatch;
};

class GameObjectManager {
public:
    void Add(LevelObject* object, int list);
    static GameObjectManager* s_gom;
};

class Lock {
public:
    static Lock* getInstance();
    void setTarget(LevelObject* target);

    const void* vtable;
    Character* target; // +4
};

class Character {
public:
    void show(bool visible);
    void hide();
    bool isPlayer() const;
    bool isInAVehicle() const;

private:
    LevelObject* asLevelObject() { return (LevelObject*)this; }

    const void* vtable;
    unsigned short flags;           // +4
    unsigned char unknown6[0x10 - 0x6];
    SceneNode* sceneNode;           // +16
    unsigned char unknown20[0x20 - 0x14];
    ObjectRegistry* registry;       // +32
    unsigned char unknown36[0x2f0 - 0x24];
    SceneNode* shadowNode;          // +0x2f0
    unsigned char unknown756[0x4ac - 0x2f4];
    bool hidden;                    // +0x4ac
};

void Character::show(bool visible)
{
    if (visible) {
        hidden = false;
        flags |= 2;
        if (sceneNode) {
            sceneNode->dispatch->setVisible(sceneNode, true);
            shadowNode->dispatch->setVisible(shadowNode, true);
        }
        if (!isPlayer()) {
            registry->dispatch->remove(registry, this);
            GameObjectManager::s_gom->Add(asLevelObject(), 0);
        }
    } else {
        hidden = true;
    }
}

void Character::hide()
{
    if (!isInAVehicle())
        flags &= ~2;
    if (sceneNode)
        sceneNode->dispatch->setVisible(sceneNode, false);
    if (isPlayer())
        return;
    if (Lock::getInstance()->target == this)
        Lock::getInstance()->setTarget(0);
    if (!isInAVehicle()) {
        registry->dispatch->remove(registry, this);
        GameObjectManager::s_gom->Add(asLevelObject(), 2);
    }
}
