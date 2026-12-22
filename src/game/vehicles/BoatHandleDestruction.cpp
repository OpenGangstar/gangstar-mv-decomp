// Reconstructed from Miami retail assembly. No WCH counterpart exists.
// Boat::_handleDestruction drives the burning-boat effects. A destroyed boat
// with a fire node burns for six seconds before it explodes. The fire and
// smoke effects and the looping fire sound run while it burns. A damaged boat
// below 30% health smokes. Otherwise the effects and the sound are stopped.
// Below 30% health the hull material switches once to the damaged texture.

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X;
    T Y;
    T Z;
};
}
namespace video {
class CMaterial;
class ITexture;
}
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            ++*reinterpret_cast<int*>(px);
    }
    ~intrusive_ptr();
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

namespace GS3DStuff {
void ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial>& material,
                           boost::intrusive_ptr<glitch::video::ITexture>& texture);
}

class EffectTimeline {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void setCurrentTime(int time);  // +12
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
    virtual void setSpeed(float speed);     // +72

    int unobserved4[3];
    int startTime;  // +16
    int endTime;    // +20
};

class EffectAnimator {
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
    virtual EffectTimeline* getTimeline();  // +68
};

struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* prev;
    EffectAnimator* element;
};

struct AnimatorList {
    AnimatorListNode* first;
};

namespace glitch {
namespace scene {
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
    virtual void setVisible(bool visible);  // +72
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
    virtual boost::intrusive_ptr<glitch::video::CMaterial> getMaterial(unsigned int index);  // +132

    const AnimatorList& getAnimators() const;
};
}
}

typedef glitch::scene::ISceneNode SceneNode;

class SoundManager {
public:
    static SoundManager* getInstance();
    void setSourcePos(int id, int handle, const glitch::core::vector3d<float>& position);
    void stop(int id, int handle, float fade);
    int playEx(int id, const glitch::core::vector3d<float>* position, bool loop, float volume, int priority,
               bool attached, float pitch, void (*callback)());

    unsigned char unobserved0[636];
    bool forcePlay;  // +636
};

class LevelObject;

class Lock {
public:
    static Lock* getInstance();
    void setTarget(LevelObject* target);

    void* unobserved0;
    LevelObject* target;  // +4
};

class LevelObject {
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
    virtual glitch::core::vector3d<float> GetPosition() const;  // +92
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
    virtual bool isDead() const;  // +136
};

class Vehicle : public LevelObject {
public:
    void explode(bool force, bool silent);

    unsigned char unobserved4[444];
    boost::intrusive_ptr<glitch::video::ITexture> damagedTexture;  // +448
    SceneNode* hullNode;          // +452
    bool hullDamaged;             // +456
    bool fireSoundDisabled;       // +457
    unsigned char unobserved458[174];
    SceneNode* bodyNode;          // +632
    unsigned char unobserved636[52];
    int fireSound;                // +688
    bool fireSoundPlaying;        // +692
    unsigned char unobserved693[7];
    SceneNode* smokeNode;         // +700
    unsigned char unobserved704[8];
    SceneNode* fireNode;          // +712
    unsigned char unobserved716[204];
    int maxHealth;                // +920
    int health;                   // +924
    unsigned char unobserved928[4];
    int burnTime;                 // +932
};

class Boat : public Vehicle {
public:
    void _handleDestruction(int dt);
};

static inline void startEffect(SceneNode*& node)
{
    node->setVisible(true);
    EffectTimeline* timeline = node->getAnimators().first->element->getTimeline();
    if (timeline) {
        timeline->setCurrentTime((int)((float)(timeline->startTime + timeline->endTime) * 0.5f));
        timeline->setSpeed(1.0f);
    }
}

static inline void stopEffect(SceneNode*& node)
{
    EffectTimeline* timeline = node->getAnimators().first->element->getTimeline();
    if (timeline) {
        timeline->setCurrentTime(timeline->startTime);
        timeline->setSpeed(0.0f);
    }
}

void Boat::_handleDestruction(int dt)
{
    if (fireNode && isDead()) {
        burnTime += dt;
        if (burnTime > 5999) {
            burnTime = 0;
            if (Lock::getInstance()->target == this)
                Lock::getInstance()->setTarget(0);
            explode(true, true);
        }
        startEffect(fireNode);
        if (!fireSoundPlaying && !fireSoundDisabled) {
            SoundManager* sound = SoundManager::getInstance();
            const glitch::core::vector3d<float>& position = GetPosition();
            sound->forcePlay = true;
            const int handle = sound->playEx(288, &position, true, 1.0f, 0, true, 1.0f, 0);
            sound->forcePlay = false;
            fireSound = handle;
            if (handle != -1)
                fireSoundPlaying = true;
        } else if (fireSoundPlaying) {
            SoundManager::getInstance()->setSourcePos(288, fireSound, GetPosition());
        }
        startEffect(smokeNode);
    } else {
        float ratio;
        if (smokeNode && (ratio = (float)health / (float)maxHealth) < 0.3 && ratio > 0.0f) {
            startEffect(smokeNode);
        } else {
            stopEffect(smokeNode);
            stopEffect(fireNode);
            if (fireSoundPlaying) {
                SoundManager::getInstance()->stop(288, fireSound, 0.0f);
                fireSound = -1;
                fireSoundPlaying = false;
            }
        }
    }

    if (!hullDamaged && (float)health / (float)maxHealth < 0.3) {
        boost::intrusive_ptr<glitch::video::CMaterial> material;
        if (hullNode)
            material = hullNode->getMaterial(0).get();
        else
            material = bodyNode->getMaterial(0).get();
        GS3DStuff::ChangeMaterialTexture(material, damagedTexture);
        hullDamaged = true;
    }
}
