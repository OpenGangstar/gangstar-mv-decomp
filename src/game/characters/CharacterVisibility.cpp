// Character::show, Character::hide and Player::setCollisionMask.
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

struct b2FilterData {
    unsigned short categoryBits;
    unsigned short maskBits;
    unsigned short groupIndex;
};

struct b2Shape {
    unsigned char unknown0[8];
    b2Shape* m_next;                // +0x8
    unsigned char unknownc[0x22 - 0xc];
    b2FilterData m_filter;          // +0x22
};

struct b2Body {
    unsigned char unknown0[0x64];
    b2Shape* m_shapeList;           // +0x64
};

class b2World {
public:
    void Refilter(b2Shape* shape);
};

class PhysicAttributes {
public:
    static b2World* s_world;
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

class Player {
public:
    void setCollisionMask(int mask);

private:
    unsigned char unknown0[0x4f8];
    b2FilterData collisionFilter;     // +0x4f8
    unsigned char unknown4fe[0x554 - 0x4fe];
    b2Body* body;                     // +0x554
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

void Player::setCollisionMask(int mask)
{
    if (!body)
        return;
    for (b2Shape* shape = body->m_shapeList; shape; shape = shape->m_next) {
        if (shape->m_filter.maskBits != mask) {
            b2FilterData filter = collisionFilter;
            filter.maskBits = mask;
            shape->m_filter = filter;
            PhysicAttributes::s_world->Refilter(shape);
        }
    }
}
