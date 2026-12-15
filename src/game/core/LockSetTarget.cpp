// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/core/Lock.cpp:91. See src/game/world/WCH-LICENSE.txt.
// Miami attaches the lock billboard to the vehicle scene node or to the
// character's own attachment node, then restarts the blink timer. Clearing
// the target detaches the billboard from its parent.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
class IReferenceCounted {
public:
    void grab() const { ++referenceCounter; }
    bool drop() const;

    void* vtable;
    mutable int referenceCounter;   // +0x04
};
}
typedef glitch::core::vector3d<float> vector3df;

class SceneNode;

class SceneNode : public virtual glitch::IReferenceCounted {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17();
    virtual void setVisible(bool visible);              // +0x48
    virtual void v19(); virtual void v20(); virtual void v21(); virtual void v22();
    virtual void addChild(SceneNode* child);            // +0x5c
    virtual void v24(); virtual void v25();
    virtual void remove();                              // +0x68
    virtual void v27(); virtual void v28(); virtual void v29(); virtual void v30();
    virtual void v31(); virtual void v32(); virtual void v33(); virtual void v34();
    virtual void v35(); virtual void v36();
    virtual void setScale(const vector3df& scale);      // +0x94
    virtual void v38(); virtual void v39(); virtual void v40();
    virtual void setPosition(const vector3df& position); // +0xa4

    unsigned char unknown4[0x11c - 0x04];
    unsigned int flags;                                 // +0x11c, bit 0: attached
};

class LevelObject {
public:
    unsigned char unknown0[0x10];
    SceneNode* sceneNode;           // +0x10
    unsigned char unknown14[0x2e8 - 0x14];
    SceneNode* attachNode;          // +0x2e8 (characters only)
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
    static bool isCharacter(const LevelObject* object);
};

class ITimer {
public:
    virtual void v0(); virtual void v1(); virtual void v2();
    virtual unsigned int getRealTime();                 // +0x0c
};

class Device {
public:
    unsigned char unknown0[0x20];
    ITimer* timer;                  // +0x20
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    Device* device;                 // +0x179bc
};

class Lock {
public:
    void setTarget(LevelObject* object);
    void setColor(bool highlighted);

    unsigned int blinkStart;        // +0x00
    LevelObject* target;            // +0x04
    SceneNode* billboard;           // +0x08
};

void Lock::setTarget(LevelObject* object)
{
    target = object;
    if (object) {
        if (GameObjectManager::isVehicle(target)) {
            billboard->setScale(vector3df(2.0f, 2.0f, 2.0f));
            target->sceneNode->addChild(billboard);
            billboard->setPosition(vector3df(0.0f, 0.0f, 100.0f));
        } else if (GameObjectManager::isCharacter(target)) {
            billboard->setScale(vector3df(1.0f, 1.0f, 1.0f));
            object->attachNode->addChild(billboard);
            billboard->setPosition(vector3df(0.0f, 0.0f, 0.0f));
        }
        blinkStart = Application::GetInstance()->device->timer->getRealTime();
        setColor(false);
    } else if (billboard->flags & 1) {
        billboard->setVisible(false);
        billboard->grab();
        billboard->remove();
        billboard->drop();
    }
}
