// Reconstructed from Miami retail assembly (Moto::grabSceneNode). No WCH
// counterpart exists for this body.
// Partial Miami ABI view; offsets follow the retail loads and stores.

namespace glitch {
namespace core {
template<class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X;
    T Y;
    T Z;
};
}
namespace scene {
class ISceneNodeAnimator {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16(int); // +0x40
    virtual ISceneNodeAnimator* slot17(); // +0x44
};

struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* prev;
    ISceneNodeAnimator* element;
};

struct AnimatorList {
    AnimatorListNode* first;
};

class ISceneNode {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void setVisible(bool visible); // +0x48
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child); // +0x5c
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void setPosition(const core::vector3d<float>& position); // +0xa4
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46(int); // +0xb8
    const AnimatorList& getAnimators() const;
    core::vector3d<float> getAbsolutePosition() const;
};
}
}

class LevelObject;

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    glitch::scene::ISceneNode* grab(int pool, LevelObject* owner, int, void*** data);
};

struct VehicleWheel {
    glitch::scene::ISceneNode* parent; // +0x0
    glitch::scene::ISceneNode* node;   // +0x4
    unsigned char unknown8[0x48 - 0x8];
};

class Vehicle {
public:
    virtual void slot0();
    int grabSceneNode(int type, void*** data);
    void enableBackfaceCulling(bool enabled);
    void CreateBody();

    unsigned short objectFlags;      // +0x4, bit 0 = has physics body
    unsigned char unknown6[0x84 - 0x6];
    int wheelCount;                  // +0x84
    VehicleWheel* wheels;            // +0x88
    unsigned char unknown8c[0xfc - 0x8c];
    unsigned int wheelSpacing;       // +0xfc
};

class Moto : public Vehicle {
public:
    // Declared first so this file does not own Moto's vtable.
    virtual ~Moto();
    int grabSceneNode(int type, void*** data);

private:
    unsigned char unknown100[0x424 - 0x100];
    void* unknown424;                // +0x424
    unsigned char unknown428[0x454 - 0x428];
    int wheelPool;                   // +0x454
};

int Moto::grabSceneNode(int type, void***)
{
    void** info;
    const int result = Vehicle::grabSceneNode(type ? type : 21, &info);
    wheels[0].parent = (glitch::scene::ISceneNode*)info[17];
    wheels[1].parent = (glitch::scene::ISceneNode*)info[18];
    unknown424 = info[19];
    wheelPool = (int)info[20];
    for (int i = 0; i < wheelCount; ++i) {
        wheels[i].node = SceneNodeManager::getInstance()->grab(wheelPool, 0, 0, 0);
        wheels[i].node->setVisible(false);
        glitch::scene::ISceneNodeAnimator* animator = wheels[i].node->getAnimators().first->element->slot17();
        if (animator)
            animator->slot16(0);
        wheels[i].parent->addChild(wheels[i].node);
        wheels[i].node->setPosition(glitch::core::vector3d<float>(0.0f, 0.0f, -(float)(wheelSpacing >> 1)));
        wheels[i].node->slot46(0);
        const glitch::core::vector3d<float> position = wheels[i].node->getAbsolutePosition();
    }
    enableBackfaceCulling(true);
    if (objectFlags & 1)
        CreateBody();
    return result;
}
