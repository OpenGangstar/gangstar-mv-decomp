// Translation unit Game/Gangstar/Checkpoint.cpp (Checkpoint.cpp#12250), in
// retail address order.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/Checkpoint.cpp:90. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views only; LevelObject's 52 virtual slots follow its
// retail vtable. Miami Load passes the CLightFactory instance and copies
// different record offsets, and its enable() only forwards to LevelObject.
// The constructors, destructors, show and hide are reconstructed from Miami
// retail assembly.
//
// Checkpoint's first declared virtual, grabSceneNode, is not matched yet and
// is not defined here, so this file does not emit _ZTV10Checkpoint. The
// retail-WEAK isDead, which only that vtable references, is kept_weak
// (emitted with the used attribute); it has no WCH counterpart and is
// reconstructed from the Miami retail assembly at 0x31dbbc.
// grabSceneNode is kept under nonmatching/missions/.

namespace glitch {
namespace core {

template<class T> class vector3d {
public:
    T X, Y, Z;

    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T getDistanceFromSQ(const vector3d& other) const
    {
        const vector3d delta(X - other.X, Y - other.Y, Z - other.Z);
        return delta.X * delta.X + delta.Y * delta.Y + delta.Z * delta.Z;
    }
};

class quaternion;

} // namespace core

namespace collada { class CColladaFactory {}; }
namespace video { class IVideoDriver; }

namespace scene {
class ITimelineController;
class ISceneNodeAnimator;
class ISceneNode;

struct TimelineDispatch {
    void* unknown0[16];
    void (*setLoop)(ITimelineController*, bool); // +64
};

class ITimelineController {
public:
    void setLoop(bool loop) { dispatch->setLoop(this, loop); }

    const TimelineDispatch* dispatch;
};

struct AnimatorDispatch {
    void* unknown0[12];
    void (*setAnimationClip)(ISceneNodeAnimator*, int); // +48
    void* unknown52[4];
    ITimelineController* (*getTimelineCtrl)(ISceneNodeAnimator*); // +68
};

class ISceneNodeAnimator {
public:
    void setAnimationClip(int clip) { dispatch->setAnimationClip(this, clip); }
    ITimelineController* getTimelineCtrl() { return dispatch->getTimelineCtrl(this); }

    const AnimatorDispatch* dispatch;
};

// Intrusive list whose header is its own sentinel node.
struct AnimatorNode {
    AnimatorNode* next;
    AnimatorNode* prev;
    ISceneNodeAnimator* value; // +8
};

template <class It> inline void countRange(It first, It last, int& count)
{
    while (first != last) {
        ++first;
        ++count;
    }
}

struct AnimatorList {
    AnimatorNode* next;
    AnimatorNode* prev;

    struct const_iterator {
        const_iterator() {}   // user-written, as in STLport: grabSceneNode's registers depend on it

        const AnimatorNode* node;
        ISceneNodeAnimator* operator*() const { return node->value; }
        bool operator==(const const_iterator& other) const { return node == other.node; }
        bool operator!=(const const_iterator& other) const { return node != other.node; }
        const_iterator& operator++()
        {
            node = node->next;
            return *this;
        }
    };

    const_iterator begin() const
    {
        const_iterator it;
        it.node = next;
        return it;
    }

    bool empty() const { return next == reinterpret_cast<const AnimatorNode*>(this); }

    const_iterator end() const
    {
        const_iterator it;
        it.node = reinterpret_cast<const AnimatorNode*>(this);
        return it;
    }

    unsigned int size() const
    {
        int count = 0;
        countRange(begin(), end(), count);
        return count;
    }
};

struct SceneNodeDispatch {
    void* unknown0[40];
    const core::vector3d<float>& (*getPosition)(ISceneNode*); // +160
    void (*setPosition)(ISceneNode*, const core::vector3d<float>&); // +164
    void* unknown168[4];
    void (*updateAbsolutePosition)(ISceneNode*, bool); // +184
};

class ISceneNode {
public:
    const AnimatorList& getAnimators() const;

    const SceneNodeDispatch* dispatch;
};
} // namespace scene
} // namespace glitch

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    static CLightFactory* getInstance();
};

class CameraManager {
public:
    static CameraManager* getInstance();

    glitch::scene::ISceneNode* camera; // +0
};

namespace Structs {
struct Marker {
    unsigned char unknown[0x48];
};

struct Checkpoint : Marker {
    int unknown72;
    int unknown76;
    int unknown80;
    bool unknown84;
};
}

typedef glitch::core::vector3d<float> Vec3;
typedef void (*SceneNodeCleanup)(void*, glitch::scene::ISceneNode*, int, char*);

class LevelObject;

class SceneNode {
public:
    virtual void unobservedSlot0();
    virtual void unobservedSlot1();
    virtual void unobservedSlot2();
    virtual bool removeObject(LevelObject* object); // +12
};

class GameObjectManager {
public:
    void Add(LevelObject* object, int layer);

    static GameObjectManager* s_gom;
};

class LevelObject {
public:
    virtual void* grabSceneNode(int, void***);                        // 0
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);                           // 5
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;                         // 10
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vec3 getTargetingOffset() const;                          // 15
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();                                       // 20
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vec3 GetPosition() const;                                 // 23 (+0x5c)
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vec3 GetRight() const;                                    // 25
    virtual Vec3 GetFront() const;
    virtual void SetPosition(const Vec3&);
    virtual void SetRotation(const Vec3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);                                // 30
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;                                 // 32 (+0x80)
    virtual int getHealth() const;                                    // 33 (+0x84)
    virtual bool isDead() const;
    virtual float getSpeed() const;                                   // 35
    virtual Vec3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual glitch::scene::ISceneNode* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);                                         // 40
    virtual void Stop();
    virtual void enable();                                            // 42 (+0xa8)
    virtual void disable();                                           // 43 (+0xac)
    virtual void init();
    virtual void clean();                                             // 45
    virtual int applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);                 // 50
    virtual void playSFX(int);

    static unsigned char s_nodePoolID[];

    enum {
        FLAG_VISIBLE = 2
    };

    unsigned short flags;                 // +4, bit 1: shown
    bool isVisible() const { return (flags & FLAG_VISIBLE) != 0; }
    unsigned char unknown6[0x10 - 0x6];
    glitch::scene::ISceneNode* sceneNode; // +16
    unsigned char unknown14[0x20 - 0x14];
    SceneNode* node;                      // +0x20
    unsigned char typeId;                 // +0x24
    unsigned char unknown25[0x2c - 0x25];
};

class Transformation : public LevelObject {
public:
    Transformation();
    virtual void* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual ~Transformation();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vec3 GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vec3 GetRight() const;
    virtual Vec3 GetFront() const;
    virtual void SetPosition(const Vec3& value);
    virtual void SetRotation(const Vec3&);
    virtual void SetRotation(const glitch::core::quaternion&);

    void Load(const Structs::Marker& data, glitch::collada::CColladaFactory* factory);

private:
    unsigned char unknown2c[0x4c - 0x2c];
};

class Checkpoint : public Transformation {
public:
    virtual void* getBoundingBox();   // key function placeholder, not defined here: this file does not
                                      // emit the vtable, which retail has in this file
    Checkpoint();
    virtual void* grabSceneNode(int id, void*** parameters);
    virtual ~Checkpoint();
    virtual void SetPosition(const Vec3& position);
    // Retail WEAK; only the vtable (not emitted here) references it, so it
    // is kept_weak.
    __attribute__((used)) virtual bool isDead() const { return false; }
    virtual void Update(int elapsed);
    virtual void enable();
    virtual void show();                                              // 52
    virtual void hide();

    void Load(const Structs::Checkpoint& data);

private:
    int unknown4c;   // +0x4c
    int unknown50;   // +0x50
    int radius;      // +0x54
    bool unknown58;  // +0x58
};

// Takes the marker's node from its pool and restarts its first animator, looping.
void* Checkpoint::grabSceneNode(int id, void*** parameters)
{
    glitch::scene::ISceneNode* node =
        static_cast<glitch::scene::ISceneNode*>(Transformation::grabSceneNode(id, parameters));
    const glitch::scene::AnimatorList& animators = node->getAnimators();
    if (!animators.empty() && animators.size() > 0) {
        glitch::scene::ISceneNodeAnimator* animator = *animators.begin();
        animator->setAnimationClip(0);
        animator->getTimelineCtrl()->setLoop(true);
    }
    return node;
}

void Checkpoint::hide()
{
    if (s_nodePoolID[typeId] != 255)
        dropSceneNode();
    flags &= ~FLAG_VISIBLE;
    node->removeObject(this);
    GameObjectManager::s_gom->Add(this, 1);
}

void Checkpoint::show()
{
    if (s_nodePoolID[typeId] != 255)
        grabSceneNode(0, 0);
    flags |= FLAG_VISIBLE;
    node->removeObject(this);
    GameObjectManager::s_gom->Add(this, 0);
}

void Checkpoint::SetPosition(const Vec3& position)
{
    Transformation::SetPosition(position);
    glitch::scene::ISceneNode* node = sceneNode;
    if (node) {
        node->dispatch->setPosition(node, position);
        node->dispatch->updateAbsolutePosition(node, false);
    }
}

void Checkpoint::enable()
{
    LevelObject::enable();
}

void Checkpoint::Update(int elapsed)
{
    // The retail code calls GetPosition twice and uses only the second result.
    const Vec3 unusedPosition = GetPosition();
    const Vec3 position = GetPosition();
    glitch::scene::ISceneNode* camera = CameraManager::getInstance()->camera;
    const float distanceSquared = position.getDistanceFromSQ(camera->dispatch->getPosition(camera));
    if (isVisible() && distanceSquared > 100000000.0f)
        hide();
    else if (!isVisible() && distanceSquared <= 100000000.0f)
        show();
    LevelObject::Update(elapsed);
}

void Checkpoint::Load(const Structs::Checkpoint& data)
{
    Transformation::Load(data, CLightFactory::getInstance());
    unknown4c = data.unknown80;
    unknown50 = data.unknown76;
    radius = data.unknown72;
    unknown58 = data.unknown84;
}

Checkpoint::~Checkpoint()
{
}

Checkpoint::Checkpoint()
    : unknown4c(0), unknown50(-1), radius(-1), unknown58(false)
{
}
