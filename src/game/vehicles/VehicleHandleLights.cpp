// Vehicle::HandleLights(float), Miami reconstruction from retail assembly.
// Headlights follow the night hours and the front morph weight while someone drives; brake and
// reverse lights follow the gear when the rear is intact; the siren/beacon node animation is
// started or stopped with vehicle flag 0x08000000.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

namespace glitch {
namespace core {
template<class T> struct list_node {
    list_node* next;
    list_node* prev;
    T value;
};

template<class T> class list {
public:
    const list_node<T>* begin() const { return head.next; }
    const list_node<T>* end() const { return &head; }
    int size() const
    {
        int count = 0;
        const list_node<T>* node = begin();
        const list_node<T>* last = end();
        while (node != last) {
            node = node->next;
            ++count;
        }
        return count;
    }
    T front() const { return head.next->value; }

private:
    struct sentinel {
        list_node<T>* next;
        list_node<T>* prev;
    };
    list_node<T> head;
};
}

namespace scene {
class ITimelineController {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void setCurrentTime(float time);  // slot 3 (+12)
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
    virtual void setLoop(bool loop);           // slot 16 (+64)
    virtual void slot17();
    virtual void setSpeed(float speed);       // slot 18 (+72)

    unsigned char unobserved4[12];
    float startTime;                           // +16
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
    virtual ITimelineController* getTimelineController(); // slot 17 (+68)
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
    virtual void setVisible(bool visible);    // slot 18 (+72)

    const core::list<ISceneNodeAnimator*>& getAnimators() const;

    unsigned char unobserved4[284 - 4];
    unsigned int nodeFlags;                    // +284
};
}
}

class DayTime {
public:
    static DayTime s_dayTime;
    int getHour() const;
};

class CCarMorphingMesh {
public:
    float getFrontWeight();
    float getBackWeight();
};

class Character;

class Vehicle {
public:
    struct LightNodeInfo {
        bool HasDummies();
        void SetVisible(bool visible);
        void SetVisible(bool visible, bool force);
        void UpdateVisible(int elapsed, float weight);
        void StartAnim(bool loop);
        void ResetAnim();

        unsigned char unobserved0[36];
    };

    void HandleLights(float dt);

    unsigned char unobserved0[100];
    int gear;                                  // 0x64
    unsigned char unobserved68[0x180 - 0x68];
    unsigned int flags;                        // 0x180
    unsigned char unobserved184[0x27c - 0x184];
    glitch::scene::ISceneNode* beaconNode;     // 0x27c
    Character* driver;                         // 0x280
    unsigned char unobserved284[0x2cc - 0x284];
    LightNodeInfo brakeLights;                 // 0x2cc
    LightNodeInfo headLights;                  // 0x2f0
    LightNodeInfo reverseLights;               // 0x314
    unsigned char unobserved338[0x38c - 0x338];
    CCarMorphingMesh* morphingMesh;            // 0x38c
};

void Vehicle::HandleLights(float dt)
{
    LightNodeInfo* brake = &brakeLights;
    LightNodeInfo* reverse = &reverseLights;
    LightNodeInfo* head = &headLights;
    const bool night = DayTime::s_dayTime.getHour() > 17 || DayTime::s_dayTime.getHour() <= 4;
    Character* currentDriver = driver;
    if (morphingMesh && night && currentDriver)
        head->UpdateVisible((int)(dt * 1000.0f), morphingMesh->getFrontWeight());
    else
        head->SetVisible(false, false);

    if ((flags & 2) && brake->HasDummies() && morphingMesh->getBackWeight() < 0.35) {
        if (gear == 3) {
            brake->SetVisible(false);
            reverse->SetVisible(true);
            reverse->StartAnim(false);
        } else if (gear == 1) {
            brake->SetVisible(true);
            reverse->SetVisible(false);
            brake->StartAnim(false);
        }
    }
    if (!(flags & 2) && brake->HasDummies()) {
        brake->SetVisible(false);
        reverse->SetVisible(false);
        brake->ResetAnim();
        reverse->ResetAnim();
    }

    if (beaconNode && (flags & 0x08000000) && !(beaconNode->nodeFlags & 1)) {
        beaconNode->setVisible(true);
        if (beaconNode->getAnimators().size() > 0) {
            glitch::scene::ITimelineController* controller =
                beaconNode->getAnimators().front()->getTimelineController();
            if (controller) {
                controller->setLoop(true);
                controller->setCurrentTime(controller->startTime);
                controller->setSpeed(1.0f);
            }
        }
    }
    if (beaconNode && !(flags & 0x08000000)) {
        beaconNode->setVisible(false);
        if (beaconNode->getAnimators().size() > 0) {
            glitch::scene::ITimelineController* controller =
                beaconNode->getAnimators().front()->getTimelineController();
            if (controller) {
                controller->setLoop(false);
                controller->setCurrentTime(controller->startTime);
                controller->setSpeed(0.0f);
            }
        }
    }
}
