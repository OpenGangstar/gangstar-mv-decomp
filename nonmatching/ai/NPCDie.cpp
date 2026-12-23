// Reconstructed from Miami retail assembly (NPC.cpp).
// After Character::die the NPC clears a pending kill tag and re-arms
// non-critters. When drops are allowed and the NPC is not protected, it
// drops its weapon (if flagged droppable) and its cash, which becomes a
// different item when the body is under a vehicle.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
class quaternion;
}
namespace scene {
class ISceneNode;
}
}

typedef glitch::core::vector3d<float> DieVector;

// LevelObject virtual prefix through GetPosition (slots 0-23), from
// src/game/core/FollowCameraUpdate.cpp.
class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual DieVector getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual DieVector GetPosition() const;

    int GetMetatype();

    unsigned short flags;       // +0x04
};

class Character : public LevelObject {
public:
    void die(bool instant, bool drop);
    bool isUnderVehicle() const;
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    static bool isCritter(LevelObject* object);

    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void RemoveAndDestroy(LevelObject* object);    // +0x0c
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void taggedKilled();
};

class StoryManager {
public:
    static StoryManager* getInstance();
    bool isProtected(LevelObject* object);
};

class Item {
public:
    static void drop(int type, DieVector position, int amount, bool animate);
};

class NPC : public Character {
public:
    void die(bool instant, bool drop);
    void tagForKill(bool tagged);
    void equipWeapon();

    unsigned char unobserved6[0x6b0 - 6];
    LevelObject* weapon;        // +0x6b0
    unsigned char unobserved6b4[0x6fc - 0x6b4];
    unsigned int state;         // +0x6fc
    int cash;                   // +0x700
};

void NPC::die(bool instant, bool drop)
{
    Character::die(instant, drop);
    if (state & 0x200000) {
        tagForKill(false);
        ScriptManager::getInstance()->taggedKilled();
    }
    if (!GameObjectManager::isCritter(this))
        equipWeapon();
    if (!drop)
        return;
    if (StoryManager::getInstance()->isProtected(this))
        return;
    if (weapon && __builtin_expect(weapon->flags & 8, 1)) {
        Item::drop(weapon->GetMetatype(), GetPosition(), 0, true);
        GameObjectManager::s_gom->RemoveAndDestroy(weapon);
        weapon = 0;
    }
    if (cash > 0) {
        if (isUnderVehicle())
            Item::drop(33, GetPosition(), cash, true);
        else
            Item::drop(32, GetPosition(), cash, true);
    }
}
