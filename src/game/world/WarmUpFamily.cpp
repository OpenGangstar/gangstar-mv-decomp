// Adapted from WCH Item.cpp, NPC.cpp and Vehicle.cpp at
// 69988911f45f44aa0abe5305ed57be7161e1d984.
// Copyright (c) 2026 the Gangstar: West Coast Hustle decompilation contributors.
// The reference notice is retained in src/game/world/WCH-LICENSE.txt.

// Partial ABI view for the qualified base call and unsigned byte at +36.
// Additional bases, virtual slots and the rest of the object layout are unresolved.
class LevelObject {
protected:
    // Retail dispatch is virtual. This declaration serves the qualified native call.
    void WarmUp();

    static unsigned char s_nodePoolID[256];

    unsigned char unobservedPrefix[36];
    unsigned char objectType;
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    // The ignored return type follows the WCH declaration.
    bool manage(int poolID, LevelObject* owner, int category);
};

class Item : public LevelObject {
public:
    void WarmUp();
};

class NPC : public LevelObject {
public:
    void WarmUp();
};

class Vehicle : public LevelObject {
public:
    void WarmUp();
};

void Item::WarmUp()
{
    LevelObject::WarmUp();
    if (s_nodePoolID[objectType] != 0xff) {
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        manager->manage(s_nodePoolID[objectType], this, 2);
    }
}

void NPC::WarmUp()
{
    LevelObject::WarmUp();
    if (s_nodePoolID[objectType] != 0xff) {
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        manager->manage(s_nodePoolID[objectType], this, 9);
    }
}

void Vehicle::WarmUp()
{
    LevelObject::WarmUp();
    if (s_nodePoolID[objectType] != 0xff) {
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        manager->manage(s_nodePoolID[objectType], this, 17);
    }
}

