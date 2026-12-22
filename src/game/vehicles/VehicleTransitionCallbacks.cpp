// Reconstructed from Miami retail assembly (Vehicle timeline transition
// callback hookup and VehicleCallBack). No WCH counterpart exists for these bodies.
// Partial Miami ABI view; offsets follow the retail loads and stores.

static const char closedIdleAnimation[] = "car_closed_idle";

namespace glitch { namespace scene {
class ISceneNode;

class ITimelineController {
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
    virtual void setLoop(bool loop); // +0x40

    unsigned char unknown4[0x8 - 0x4];
    void (*callback)(ITimelineController*, void*); // +0x8
    void* callbackData;                              // +0xc
};
} }

void aTransitionCallback(glitch::scene::ITimelineController* timeline, void* data);

class Vehicle {
public:
    void setTransitionCallback(glitch::scene::ISceneNode* node);
    glitch::scene::ITimelineController* getTimeline(glitch::scene::ISceneNode* node);
    void setAnim(const char* name, bool loop, float speed);
    void playCurAnimFromStart();

    unsigned char unknown0[0x3d0];
    int animationHold; // +0x3d0
};

void Vehicle::setTransitionCallback(glitch::scene::ISceneNode* node)
{
    glitch::scene::ITimelineController* timeline = getTimeline(node);
    if (timeline) {
        timeline->setLoop(false);
        timeline->callbackData = this;
        timeline->callback = aTransitionCallback;
    }
}

void VehicleCallBack(glitch::scene::ITimelineController*, void* data)
{
    Vehicle* vehicle = (Vehicle*)data;
    vehicle->animationHold = 99999;
    vehicle->setAnim(closedIdleAnimation, false, 1.0f);
    vehicle->playCurAnimFromStart();
}
