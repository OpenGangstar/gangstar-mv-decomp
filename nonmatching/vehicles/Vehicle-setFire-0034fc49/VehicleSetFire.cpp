// Vehicle::_setFire(int), Miami reconstruction from retail assembly.
// The material swap follows the Miami Vehicle::repair source (src/game/vehicles/VehicleRepair.cpp,
// adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984; see
// src/game/world/WCH-LICENSE.txt).
// Starts the fire node, its looping fire sound and the smoke node; with no fire node, smoke
// shows only while health is between 0% and 30%. Below 30% health the damaged texture is applied once.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

namespace glitch {
namespace video {
class CMaterial;
class ITexture;
}
}

namespace boost {
template<class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            ++*reinterpret_cast<int*>(px);
    }
    ~intrusive_ptr();
    intrusive_ptr& operator=(const intrusive_ptr& rhs);
    intrusive_ptr& operator=(T* rhs)
    {
        intrusive_ptr(rhs).swap(*this);
        return *this;
    }
    T* get() const { return px; }
    void swap(intrusive_ptr& rhs)
    {
        T* tmp = px;
        px = rhs.px;
        rhs.px = tmp;
    }

private:
    T* px;
};
}

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};

template<class T> struct list_node {
    list_node* next;
    list_node* prev;
    T value;
};

template<class T> class list {
public:
    T front() const { return head.next->value; }

private:
    list_node<T> head;
};
}

namespace scene {
class ITimelineController {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void setCurrentTime(int time);    // slot 3 (+12)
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
    virtual void setSpeed(float speed);       // slot 18 (+72)

    unsigned char unobserved4[12];
    int startTime;                             // +16
    int endTime;                               // +20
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
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index); // slot 33 (+132)

    const core::list<ISceneNodeAnimator*>& getAnimators() const;
};
}
}

namespace GS3DStuff {
void ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial>& material,
                           boost::intrusive_ptr<glitch::video::ITexture>& texture);
}

class SoundManager {
public:
    static SoundManager* getInstance();
    int playEx(int sound, const glitch::core::vector3d<float>* position, bool loop, float volume, int priority,
               bool positional, float pitch, void (*callback)());
    void stop(int sound, int handle, float fade);
    void setSourcePos(int sound, int handle, const glitch::core::vector3d<float>& position);

    unsigned char unobserved0[0x27c];
    bool forcePlay;                            // 0x27c
};

struct PhysicContact {
    unsigned short material;                   // +0
    unsigned char unobserved2[206];
};

class PhysicAttributes {
public:
    static const unsigned int MATERIAL_TYPE_WATER;

    unsigned char unobserved0[48];
    PhysicContact* contacts;                   // +48
};

class Vehicle {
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
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual glitch::core::vector3d<float> GetPosition() const; // slot 23 (+92)

    void _setFire(int);

    unsigned char unobserved4[0x18 - 4];
    PhysicAttributes* physic;                  // 0x18
    unsigned char unobserved1c[0x84 - 0x1c];
    int contactCount;                          // 0x84
    unsigned char unobserved88[0x1c0 - 0x88];
    boost::intrusive_ptr<glitch::video::ITexture> fireTexture; // 0x1c0
    glitch::scene::ISceneNode* materialNode;   // 0x1c4
    bool fireMaterialApplied;                  // 0x1c8
    bool exploded;                             // 0x1c9
    unsigned char unobserved1ca[0x278 - 0x1ca];
    glitch::scene::ISceneNode* fallbackMaterialNode; // 0x278
    unsigned char unobserved27c[0x2b0 - 0x27c];
    int fireSoundHandle;                       // 0x2b0
    bool fireSoundPlaying;                     // 0x2b4
    unsigned char unobserved2b5[0x2bc - 0x2b5];
    glitch::scene::ISceneNode* smokeNode;      // 0x2bc
    unsigned char unobserved2c0[0x2c8 - 0x2c0];
    glitch::scene::ISceneNode* fireNode;       // 0x2c8
    unsigned char unobserved2cc[0x398 - 0x2cc];
    int maxHealth;                             // 0x398
    int health;                                // 0x39c
};

static const int kFireSound = 288;

static inline void startNodeAnim(glitch::scene::ISceneNode* node)
{
    glitch::scene::ITimelineController* controller = node->getAnimators().front()->getTimelineController();
    if (controller) {
        controller->setCurrentTime((int)((float)(controller->startTime + controller->endTime) * 0.5f));
        controller->setSpeed(1.0f);
    }
}

static inline void stopNodeAnim(glitch::scene::ISceneNode* node)
{
    glitch::scene::ITimelineController* controller = node->getAnimators().front()->getTimelineController();
    if (controller) {
        controller->setCurrentTime(controller->startTime);
        controller->setSpeed(0.0f);
    }
}

void Vehicle::_setFire(int)
{
    bool inWater = false;
    for (int i = 0; i <= contactCount; ++i) {
        if (physic->contacts[i].material == PhysicAttributes::MATERIAL_TYPE_WATER) {
            inWater = true;
            break;
        }
    }
    (void)inWater;

    if (fireNode) {
        fireNode->setVisible(true);
        startNodeAnim(fireNode);
        if (!fireSoundPlaying) {
            if (!exploded) {
                SoundManager* sound = SoundManager::getInstance();
                const glitch::core::vector3d<float> position = GetPosition();
                sound->forcePlay = true;
                fireSoundHandle = sound->playEx(kFireSound, &position, true, 1.0f, 0, true, 1.0f, 0);
                sound->forcePlay = false;
                if (fireSoundHandle != -1)
                    fireSoundPlaying = true;
            }
        } else {
            SoundManager::getInstance()->setSourcePos(kFireSound, fireSoundHandle, GetPosition());
        }
        smokeNode->setVisible(true);
        startNodeAnim(smokeNode);
    } else {
        float ratio;
        if (smokeNode && (ratio = (float)health / (float)maxHealth) < 0.3 && ratio > 0.0f) {
            smokeNode->setVisible(true);
            startNodeAnim(smokeNode);
        } else {
            stopNodeAnim(smokeNode);
            stopNodeAnim(fireNode);
            if (fireSoundPlaying) {
                SoundManager::getInstance()->stop(kFireSound, fireSoundHandle, 0.0f);
                fireSoundHandle = -1;
                fireSoundPlaying = false;
            }
        }
    }

    if (!fireMaterialApplied && (float)health / (float)maxHealth < 0.3) {
        boost::intrusive_ptr<glitch::video::CMaterial> material;
        if (materialNode)
            material = materialNode->getMaterial(0).get();
        else
            material = fallbackMaterialNode->getMaterial(0);
        GS3DStuff::ChangeMaterialTexture(material, fireTexture);
        fireMaterialApplied = true;
    }
}
