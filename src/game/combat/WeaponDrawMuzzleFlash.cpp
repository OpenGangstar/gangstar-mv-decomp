// Weapon::drawMuzzleFlash.
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional. ISceneNode's
// virtual slots before setVisible, addChild and setScale are placeholders, and
// none of its virtuals is defined here, so no vtable is emitted.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}

class IReferenceCounted {
public:
    void grab() const { ++ReferenceCounter; }
    bool drop() const;

private:
    void* debugName;
    mutable int ReferenceCounter;   // +4
};

namespace video { class IVideoDriver; }

namespace scene {
class ITimelineController;
typedef void (*AnimCallback)(ITimelineController* controller, void* userData);

class ITimelineController {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void setCurrentTime(int time);                   // +12
    virtual void slot4(); virtual void slot5(); virtual void slot6();
    virtual void slot7(); virtual void slot8(); virtual void slot9();
    virtual void slot10(); virtual void slot11(); virtual void slot12();
    virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void setLoop(bool loop);                         // +64

    void setAnimCallback(AnimCallback cb, void* data) { callback = cb; userData = data; }

    int unknown4;
    AnimCallback callback;          // +8
    void* userData;                 // +12
    int startTime;                  // +16
};

class ISceneNodeAnimator {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16();
    virtual ITimelineController* getTimelineController();   // +68
};

// Minimal STLport list view: the walk in size() survives as an empty loop.
struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* prev;
    ISceneNodeAnimator* data;
};

struct AnimatorList {
    AnimatorListNode* next;
    AnimatorListNode* prev;

    struct const_iterator {
        const AnimatorListNode* node;
        bool operator==(const const_iterator& other) const { return node == other.node; }
        bool operator!=(const const_iterator& other) const { return !(*this == other); }
        const_iterator& operator++() { node = node->next; return *this; }
    };
    const_iterator begin() const { const_iterator it = { next }; return it; }
    const_iterator end() const { const_iterator it = { (const AnimatorListNode*)this }; return it; }

    unsigned int size() const
    {
        int count = 0;
        const_iterator last = end();
        for (const_iterator first = begin(); first != last; ++first)
            ++count;
        return count;
    }
    bool empty() const { return next == (const AnimatorListNode*)this; }
    ISceneNodeAnimator* front() const { return next->data; }
};

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16(); virtual void slot17();
    virtual void setVisible(bool visible);                  // +72
    virtual void slot19(); virtual void slot20(); virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child);               // +92
    virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void slot27(); virtual void slot28(); virtual void slot29();
    virtual void slot30(); virtual void slot31(); virtual void slot32();
    virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36();
    virtual void setScale(const core::vector3d<float>& scale); // +148

    ISceneNode* getSceneNodeFromUID(const char* uid);
    const AnimatorList& getAnimators() const;
};
}

namespace collada {
class CColladaFactory;
class CColladaDatabase {
public:
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* file,
        bool shared, CColladaFactory* factory);
    static CColladaFactory DefaultFactory;
};
}
}

struct DeviceContext {
    unsigned char unknown0[0x10];
    glitch::video::IVideoDriver* driver; // +16
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    DeviceContext* device;          // +0x179bc
};

using glitch::scene::ISceneNode;
using glitch::scene::ITimelineController;

class Weapon;

class LevelObject {
public:
    unsigned char unknown0[0x10];
    ISceneNode* sceneNode;          // +16
};

class Player;
struct PlayerDispatch {
    void* unknown0[17];
    LevelObject* (*getWeapon)(Player*);        // +68
};
class Player {
public:
    const PlayerDispatch* dispatch;
    static Player* s_player;
};

void WepaonAnimCallback(ITimelineController* controller, void* userData);
void WeaponFlameAnimCallback(ITimelineController* controller, void* userData);

static const char kFlashDummy[] = "flash_dummy_gun-node";
static const char kMuzzleFlash[] = "./sfx_muzzle_flash.bdae";

class Weapon {
public:
    static bool s_loadGatlingFlash;

    int getWeaponType() const;
    void drawMuzzleFlash(ISceneNode* node, ITimelineController* controller);

private:
    unsigned char unknown0[0x38];
    int weaponType;                 // +56
    unsigned char unknown60[0x8c - 0x3c];
    ISceneNode* gatlingFlash;       // +140
    ITimelineController* gatlingController; // +144
};

void Weapon::drawMuzzleFlash(ISceneNode* node, ITimelineController* controller)
{
    if (s_loadGatlingFlash && weaponType == 4) {
        s_loadGatlingFlash = false;
    } else if (node) {
        node->setVisible(true);
        if (controller) {
            controller->setLoop(false);
            if (getWeaponType() != 10)
                controller->setCurrentTime(controller->startTime);
            if (getWeaponType() == 10)
                controller->setAnimCallback(WeaponFlameAnimCallback, this);
            else
                controller->setAnimCallback(WepaonAnimCallback, node);
        }
        return;
    }

    if (weaponType != 4)
        return;
    gatlingFlash = glitch::collada::CColladaDatabase::constructScene(
        Application::GetInstance()->device->driver, kMuzzleFlash, true,
        &glitch::collada::CColladaDatabase::DefaultFactory);
    if (!gatlingFlash)
        return;
    Player::s_player->dispatch->getWeapon(Player::s_player)->sceneNode->setVisible(true);
    ISceneNode* bone = Player::s_player->dispatch->getWeapon(Player::s_player)
        ->sceneNode->getSceneNodeFromUID(kFlashDummy);
    if (bone) {
        bone->addChild(gatlingFlash);
        gatlingFlash->drop();
        gatlingFlash->setVisible(false);
    }
    const glitch::scene::AnimatorList& animators = gatlingFlash->getAnimators();
    if (!animators.empty()) {
        animators.size();
        gatlingController = animators.front()->getTimelineController();
    }
}
