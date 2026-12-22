// Weapon reloadRocket, reloadGrenade and reloadMolotov.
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

void Weapon::reloadRocket(WeaponInfos* infos)
{
    if (rocket)
        return;
    if (getClip() <= 0 && infos && !WeaponManager::s_weaponManager->areAmmoUnlimited(*infos))
        return;
    rocket = GameObjectManager::s_gom->CreateGameObjectFromMetatype(185);
    ISceneNode* bone = sceneNode->getSceneNodeFromUID("rocket_dummy_gun-node");
    if (bone) {
        bone->addChild(rocket->sceneNode);
        rocket->sceneNode->grab();
        rocket->sceneNode->setVisible(true);
    }
    rocket->owner = this;
    GameObjectManager::s_gom->AddGameObjectOfType(LevelObject::s_type[rocket->type]);
}

void Weapon::reloadMolotov(WeaponInfos* infos)
{
    if (molotov)
        return;
    if (getClip() <= 0 && infos && !WeaponManager::s_weaponManager->areAmmoUnlimited(*infos))
        return;
    flags |= 2;
    show();
    molotov = GameObjectManager::s_gom->CreateGameObjectFromMetatype(158);
    ISceneNode* bone = sceneNode->getSceneNodeFromUID("flash_dummy_gun-node");
    if (bone) {
        bone->addChild(molotov->sceneNode);
        molotov->sceneNode->grab();
        molotov->sceneNode->setVisible(true);
        molotov->sceneNode->setScale(glitch::core::vector3d<float>(0.01f, 0.01f, 0.01f));
    }
    molotov->owner = this;
    GameObjectManager::s_gom->AddGameObjectOfType(LevelObject::s_type[molotov->type]);
}

void Weapon::reloadGrenade(WeaponInfos* infos)
{
    if (grenade)
        return;
    if (getClip() <= 0 && infos && !WeaponManager::s_weaponManager->areAmmoUnlimited(*infos))
        return;
    flags |= 2;
    show();
    grenade = GameObjectManager::s_gom->CreateGameObjectFromMetatype(123);
    ISceneNode* bone = sceneNode->getSceneNodeFromUID("flash_dummy_gun-node");
    if (bone) {
        bone->addChild(grenade->sceneNode);
        grenade->sceneNode->grab();
        grenade->sceneNode->setVisible(true);
        grenade->sceneNode->setScale(glitch::core::vector3d<float>(0.01f, 0.01f, 0.01f));
    }
    grenade->owner = this;
    GameObjectManager::s_gom->AddGameObjectOfType(LevelObject::s_type[grenade->type]);
}
