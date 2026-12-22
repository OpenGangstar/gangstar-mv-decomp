// Weapon::reload (nonmatching).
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

private:
    void* debugName;
    mutable int ReferenceCounter;   // +4
};

namespace scene {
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
};
}
}

using glitch::scene::ISceneNode;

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
    void* unknown0[36];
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
    void reload(WeaponInfos* infos);
    void reloadRocket(WeaponInfos* infos);
    void reloadGrenade(WeaponInfos* infos);
    void reloadMolotov(WeaponInfos* infos);
    int getClip() const;
    int getAmmoType() const;
    void show();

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

void Weapon::reload(WeaponInfos* infos)
{
    if (!infos) {
        clip = clipSize;
        return;
    }
    WeaponManager* manager = WeaponManager::s_weaponManager;
    int ammo = manager->getAmmo(getAmmoType(), *infos);
    if (weaponType >= 11 && weaponType <= 13) {
        if ((ammo > 0 || manager->areAmmoUnlimited(*infos)) && clip == 0) {
            clip = 1;
            ammo--;
        }
    } else if (manager->areAmmoUnlimited(*infos)) {
        clip = clipSize;
    } else {
        int count = clipSize - clip;
        if (ammo <= count)
            count = ammo;
        clip += count;
        ammo -= count;
    }
    manager->setAmmo(getAmmoType(), ammo, *Player::s_player->dispatch->getWeaponInfos(Player::s_player));
}
