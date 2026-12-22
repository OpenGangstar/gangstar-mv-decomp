// Weapon loadWeaponFlash and loadGatlingFlash (nonmatching).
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

struct WeaponInfos {
    Weapon* weapons[16];
};

class LevelObject {
public:
    static signed char s_type[];

    unsigned char unknown0[0x10];
    ISceneNode* sceneNode;          // +16
    unsigned char unknown20[0x24 - 0x14];
    unsigned char type;             // +36
    unsigned char unknown37[0x30 - 0x25];
    Weapon* owner;                  // +48
};

class GameObjectManager {
public:
    LevelObject* CreateGameObjectFromMetatype(int metatype);
    void AddGameObjectOfType(int type);
    static GameObjectManager* s_gom;
};

class Player;
struct PlayerDispatch {
    void* unknown0[17];
    LevelObject* (*getWeapon)(Player*);        // +68
    void* unknown72[18];
    WeaponInfos* (*getWeaponInfos)(Player*); // +144
};
class Player {
public:
    const PlayerDispatch* dispatch;
    static Player* s_player;
};

class WeaponManager {
public:
    bool areAmmoUnlimited(WeaponInfos& infos) const;
    int getAmmo(int type, WeaponInfos& infos);
    void setAmmo(int type, int ammo, WeaponInfos& infos);
    static WeaponManager* s_weaponManager;
};

class Weapon {
public:
    void reloadRocket(WeaponInfos* infos);
    void reloadGrenade(WeaponInfos* infos);
    void reloadMolotov(WeaponInfos* infos);
    int getClip() const;
    int getAmmoType() const;
    void show();
    void loadWeaponFlash(const char* file, ISceneNode* parent, ISceneNode*& flash,
        ITimelineController*& controller);
    void loadGatlingFlash(const char* file, ISceneNode* parent, ISceneNode*& flash,
        ITimelineController*& controller);

private:
    unsigned char unknown0[0x4];
    unsigned short flags;           // +4
    unsigned char unknown6[0x10 - 0x6];
    ISceneNode* sceneNode;          // +16
    unsigned char unknown20[0x38 - 0x14];
    int weaponType;                 // +56
    int clipSize;                   // +60
    unsigned char unknown64[0x44 - 0x40];
    int clip;                       // +68
    unsigned char unknown72[0x7c - 0x48];
    LevelObject* rocket;            // +124
    LevelObject* grenade;           // +128
    LevelObject* molotov;           // +132
};

void Weapon::loadGatlingFlash(const char* file, ISceneNode* parent, ISceneNode*& flash,
    ITimelineController*& controller)
{
    if (*(const signed char*)file == 0)
        return;
    flash = glitch::collada::CColladaDatabase::constructScene(
        Application::GetInstance()->device->driver, file, true,
        &glitch::collada::CColladaDatabase::DefaultFactory);
    if (!flash)
        return;
    Player::s_player->dispatch->getWeapon(Player::s_player)->sceneNode->setVisible(true);
    ISceneNode* bone = Player::s_player->dispatch->getWeapon(Player::s_player)
        ->sceneNode->getSceneNodeFromUID("flash_dummy_gun-node");
    if (bone) {
        bone->addChild(flash);
        flash->drop();
    }
    flash->setVisible(false);
    const glitch::scene::AnimatorList& animators = flash->getAnimators();
    if (!animators.empty()) {
        animators.size();
        controller = animators.front()->getTimelineController();
    }
}

void Weapon::loadWeaponFlash(const char* file, ISceneNode* parent, ISceneNode*& flash,
    ITimelineController*& controller)
{
    if (*(const signed char*)file == 0)
        return;
    flash = glitch::collada::CColladaDatabase::constructScene(
        Application::GetInstance()->device->driver, file, true,
        &glitch::collada::CColladaDatabase::DefaultFactory);
    if (!flash)
        return;
    parent->setVisible(true);
    ISceneNode* bone = parent->getSceneNodeFromUID("flash_dummy_gun-node");
    if (bone) {
        bone->addChild(flash);
        flash->drop();
    }
    flash->setVisible(false);
    const glitch::scene::AnimatorList& animators = flash->getAnimators();
    if (!animators.empty()) {
        animators.size();
        controller = animators.front()->getTimelineController();
    }
}
