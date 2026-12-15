// Reconstructed from Miami retail assembly (Vehicle::LightNodeInfo).
// Layout agrees with the 36-byte view in VehicleDropSceneNode.cpp: pool id,
// two light scene nodes and two dummy nodes. Field names past +0x14 and the
// timeline dispatch names are inferred; VehicleSetAnim.cpp establishes the
// timeline setScale slot at +0x48.

namespace glitch { namespace scene {
class ITimelineController {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void setTime(int time); // +0x0c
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
    virtual void setLoop(bool loop); // +0x40
    virtual void slot17();
    virtual void setScale(float scale); // +0x48

    unsigned char unknown4[0x10 - 4];
    int startTime; // +0x10
};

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
    virtual void slot16();
    virtual ITimelineController* getTimelineCtrl(); // +0x44
};

// Circular list; the list object is its own end sentinel.
struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* prev;
    ISceneNodeAnimator* animator;
};

struct AnimatorList {
    AnimatorListNode* first;
    AnimatorListNode* last;

    int size() const
    {
        const AnimatorListNode* node = first;
        int count = 0;
        if (node != reinterpret_cast<const AnimatorListNode*>(this)) {
            const AnimatorListNode* end = reinterpret_cast<const AnimatorListNode*>(this);
            do {
                node = node->next;
                ++count;
            } while (end != node);
        }
        return count;
    }
    ISceneNodeAnimator* front() const { return first->animator; }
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

    const AnimatorList& getAnimators() const;

    unsigned char unknown4[0x11c - 4];
    unsigned int flags; // +0x11c, bit 0 visible
};
} }

class Vehicle {
public:
    class LightNodeInfo {
    public:
        LightNodeInfo();
        bool HasDummies();
        void SetVisible(bool visible);
        void SetVisible(bool first, bool second);
        bool IsVisible() const;
        void ResetAnim();
        void StartAnim(bool loop);

        int pool;                                 // +0x00
        glitch::scene::ISceneNode* firstNode;     // +0x04
        glitch::scene::ISceneNode* secondNode;    // +0x08
        glitch::scene::ISceneNode* firstDummy;    // +0x0c
        glitch::scene::ISceneNode* secondDummy;   // +0x10
        // +0x14: animation state, constructed before the body runs.
        struct AnimState {
            AnimState() : unknown14(false), unknown15(true), unknown18(0), unknown1c(-1), unknown20(4)
            {
            }
            bool unknown14;                       // +0x14
            bool unknown15;                       // +0x15
            int unknown18;                        // +0x18
            int unknown1c;                        // +0x1c
            int unknown20;                        // +0x20
        } state;
    };
};

Vehicle::LightNodeInfo::LightNodeInfo()
{
    secondNode = 0;
    firstNode = 0;
    secondDummy = 0;
    firstDummy = 0;
    pool = -1;
}

bool Vehicle::LightNodeInfo::HasDummies()
{
    return firstDummy != 0 || secondDummy != 0;
}

void Vehicle::LightNodeInfo::SetVisible(bool visible)
{
    if (firstNode)
        firstNode->setVisible(visible);
    if (secondNode)
        secondNode->setVisible(visible);
}

void Vehicle::LightNodeInfo::SetVisible(bool first, bool second)
{
    if (firstNode)
        firstNode->setVisible(first);
    if (secondNode)
        secondNode->setVisible(second);
}

bool Vehicle::LightNodeInfo::IsVisible() const
{
    if (firstNode)
        return firstNode->flags & 1;
    if (secondNode)
        return secondNode->flags & 1;
    return false;
}

void Vehicle::LightNodeInfo::ResetAnim()
{
    glitch::scene::ISceneNode* nodes[2] = { firstNode, secondNode };
    for (int i = 0; i < 2; ++i) {
        glitch::scene::ISceneNode* node = nodes[i];
        if (node && node->getAnimators().size() > 0) {
            glitch::scene::ITimelineController* timeline =
                node->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setLoop(false);
                timeline->setTime(timeline->startTime);
                timeline->setScale(0.0f);
            }
        }
    }
}

void Vehicle::LightNodeInfo::StartAnim(bool loop)
{
    glitch::scene::ISceneNode* nodes[2] = { firstNode, secondNode };
    for (int i = 0; i < 2; ++i) {
        glitch::scene::ISceneNode* node = nodes[i];
        if (node && node->getAnimators().size() > 0) {
            glitch::scene::ITimelineController* timeline =
                node->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setLoop(loop);
                timeline->setTime(timeline->startTime);
                timeline->setScale(1.0f);
            }
        }
    }
}
