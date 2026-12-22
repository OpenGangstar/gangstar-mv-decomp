// Character::startParticlesFX and triggerSmallWaterSplash.
// Reconstructed from Miami retail assembly. The particle node's first
// animator exposes a timeline controller (vtable byte offset 0x44); the
// controller's slots at 0xc and 0x48 and its fields at +0x10/+0x14 are read
// as current time, speed and the two loop ends. Those names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
}

namespace scene {

class ITimelineController {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void setCurrentTime(float time);                    // +0xc
    virtual void slot4(); virtual void slot5(); virtual void slot6();
    virtual void slot7(); virtual void slot8(); virtual void slot9();
    virtual void slot10(); virtual void slot11(); virtual void slot12();
    virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17();
    virtual void setSpeed(float speed);                         // +0x48

    int referenceCount;                                         // +0x4
    void (*callback)(ITimelineController* controller, void* userData);  // +0x8
    void* userData;                                             // +0xc
    float startTime;                                            // +0x10
    float endTime;                                              // +0x14
};

class ISceneNodeAnimator {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16();
    virtual ITimelineController* getTimelineController();       // +0x44
};

struct AnimatorList {
    struct Node {
        Node* next;
        Node* prev;
        ISceneNodeAnimator* element;
    };
    Node* first;
};

class ISceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16(); virtual void slot17();
    virtual void setVisible(bool visible);                      // +0x48
    virtual void slot19(); virtual void slot20(); virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child);                   // +0x5c
    virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void slot27(); virtual void slot28(); virtual void slot29();
    virtual void slot30(); virtual void slot31(); virtual void slot32();
    virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38();
    virtual void slot39();
    virtual const core::vector3d<float>& getPosition() const;   // +0xa0
    virtual void setPosition(const core::vector3d<float>& position);  // +0xa4

    const AnimatorList& getAnimators() const;
};

}  // namespace scene
}  // namespace glitch

typedef glitch::core::vector3d<float> vector3df;

class LevelObject;

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    glitch::scene::ISceneNode* grab(int id, LevelObject* owner, int flags, void*** userData);
};

void particlesFXCallback(glitch::scene::ITimelineController* controller, void* userData);

class Character {
public:
    virtual void keyFunctionPlaceholder();

    static void startParticlesFX(glitch::scene::ISceneNode* node, bool stop, bool reverse);
    void triggerSmallWaterSplash(float height);

    static int s_smallWaterSplash;

private:
    unsigned char unknown4[0x10 - 0x4];
    glitch::scene::ISceneNode* sceneNode;           // +0x10
    unsigned char unknown14[0x4cc - 0x14];
    glitch::scene::ISceneNode* smallWaterSplash;    // +0x4cc
};

void Character::startParticlesFX(glitch::scene::ISceneNode* node, bool stop, bool reverse)
{
    if (!node)
        return;
    glitch::scene::ITimelineController* controller =
        node->getAnimators().first->element->getTimelineController();
    if (!controller)
        return;
    if (!stop) {
        controller->setCurrentTime(!reverse ? controller->startTime : controller->endTime);
        controller->setSpeed(1.0f);
        controller->userData = node;
        controller->callback = particlesFXCallback;
    } else {
        controller->setCurrentTime(!reverse ? controller->endTime : controller->startTime);
        controller->setSpeed(0.0f);
    }
}

void Character::triggerSmallWaterSplash(float height)
{
    if (!smallWaterSplash)
        smallWaterSplash = SceneNodeManager::getInstance()->grab(s_smallWaterSplash, 0, 0, 0);
    smallWaterSplash->setVisible(true);
    sceneNode->addChild(smallWaterSplash);
    vector3df position = smallWaterSplash->getPosition();
    position.Z = height;
    smallWaterSplash->setPosition(position);
    startParticlesFX(smallWaterSplash, true, false);
}
