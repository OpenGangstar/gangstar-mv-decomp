// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/meta/Item.cpp:96. See src/game/world/WCH-LICENSE.txt.
//
// Miami differences verified from retail assembly: pickup() also calls
// displayCounter(), and dropSceneNode() only releases the billboard node
// (+0x4c, pool id short at +0x62) when present, hiding it first.

namespace glitch {
namespace core {
template <class T> struct vector3d { T X, Y, Z; };
}
namespace scene {
class ISceneNode {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17();
    virtual void setVisible(bool visible);  // 0x48
};
}
}

using glitch::scene::ISceneNode;
typedef glitch::core::vector3d<float> vector3df;

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    void drop(int pool, ISceneNode* node);
};

class LevelObject {
public:
    void SetPosition(const vector3df& value);
};

class Transformation : public LevelObject {
public:
    void SetPosition(const vector3df& value);
    void dropSceneNode();
};

class Item : public Transformation {
public:
    void SetPosition(const vector3df& value);
    void dropSceneNode();
    void pickup();
    bool unlocked() const;
    int isUsable();
    void add();
    void playPickupSound();
    void lock();
    void displayCounter();

    unsigned char unknown0[0x4c];
    ISceneNode* billboard;      // +0x4c
    unsigned char unknown80[0x5c - 0x50];
    ISceneNode* attachedNode;   // +0x5c
    short billboardPool;        // +0x60 ?
    short billboardPoolId;      // +0x62
};

void Item::SetPosition(const vector3df& value)
{
    LevelObject::SetPosition(value);
    Transformation::SetPosition(value);
}

void Item::pickup()
{
    if (unlocked() && isUsable()) {
        add();
        playPickupSound();
        lock();
        displayCounter();
    }
}

void Item::dropSceneNode()
{
    Transformation::dropSceneNode();
    attachedNode = 0;
    if (billboard) {
        SceneNodeManager::getInstance()->drop(billboardPoolId, billboard);
        billboard->setVisible(false);
        billboard = 0;
    }
}
