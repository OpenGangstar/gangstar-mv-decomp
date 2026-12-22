// Weapon lock/unlock/hasAmmo and WeaponManager helpers.
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional. Player's
// virtuals are modelled as a dispatch struct, so no vtable is emitted.

extern "C" void* memset(void* dest, int value, unsigned int size);

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

class Weapon;

namespace glitch {
namespace scene {
class ISceneNode;
struct ISceneNodeDispatch {
    void* unknown0[18];
    void (*setVisible)(ISceneNode*, bool);         // +72
    void* unknown76[4];
    void (*addChild)(ISceneNode*, ISceneNode*);    // +92
    void* unknown96;
    void (*removeAll)(ISceneNode*);                // +100
};
class ISceneNode {
public:
    ISceneNode* getSceneNodeFromUID(const char* uid);

    const ISceneNodeDispatch* dispatch;
};
}
}

class Application {
public:
    static Application* GetInstance();
};

class Character {
public:
    unsigned char unknown0[0x10];
    glitch::scene::ISceneNode* sceneNode; // +16
};

struct WeaponInfos {
    Weapon* weapons[16];
};

class AchievementManager {
public:
    void recordWeapon(int weapon, bool locked);
    static AchievementManager* s_achievementManager;
};

class Player;
struct PlayerDispatch {
    void* unknown0[36];
    WeaponInfos* (*getWeaponInfos)(Player*); // +144
};
class Player {
public:
    const PlayerDispatch* dispatch;
    unsigned char unknown4[0x580 - 0x4];
    int armor;                      // +1408 (provisional name)
    static Player* s_player;
};

struct WeaponShopData {
    int price;                      // +0
    int id;                         // +4: low half item type, high half weapon index
    unsigned char unknown8[0x14 - 0x8];
};

class MenuManager {
public:
    static WeaponShopData s_WeaponShopData[];
    static int s_WeaponShopDataCount;
};

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();

    static bool isMeleeWeapon(int type);
    bool isBareHanded();
    WeaponInfos* getWeaponInfos();
    void initWeapons(WeaponInfos& infos);
    bool areAmmoUnlimited(WeaponInfos& infos) const;
    int getAmmo(int type, WeaponInfos& infos);
    static WeaponManager* setup();
    glitch::scene::ISceneNode* setWeapon(Character& character, Weapon* weapon, bool secondary);
    int getKeepWeaponsWhenBustedCost(WeaponInfos& infos);

    static WeaponManager* s_weaponManager;
};

class Weapon {
public:
    void unlock();
    void lock();
    bool hasAmmo(WeaponInfos* infos) const;
    int getWeaponType() const;
    int getAmmoType() const;
    bool isLocked() const;
    bool isDouble() const;

    unsigned char unknown0[0x10];
    glitch::scene::ISceneNode* sceneNode;       // +16
    unsigned char unknown20[0x94 - 0x14];
    glitch::scene::ISceneNode* secondaryNode;   // +148
    unsigned char unknown152[0xa1 - 0x98];
    bool locked;                    // +161
};

void Weapon::unlock()
{
    AchievementManager::s_achievementManager->recordWeapon(getWeaponType(), false);
    locked = false;
}

void Weapon::lock()
{
    AchievementManager::s_achievementManager->recordWeapon(getWeaponType(), true);
    locked = true;
}

WeaponInfos* WeaponManager::getWeaponInfos()
{
    WeaponInfos* infos = (WeaponInfos*)CustomAlloc(116,
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Weapon\\WeaponManager.cpp", 493, 1);
    memset(infos, 0, 114);
    initWeapons(*infos);
    return infos;
}

bool Weapon::hasAmmo(WeaponInfos* infos) const
{
    if (!infos)
        return true;
    WeaponManager* manager = WeaponManager::s_weaponManager;
    if (manager->areAmmoUnlimited(*infos))
        return true;
    return manager->getAmmo(getAmmoType(), *infos) > 0;
}

bool WeaponManager::isBareHanded()
{
    WeaponInfos* infos = Player::s_player->dispatch->getWeaponInfos(Player::s_player);
    if (!infos)
        return true;
    for (int i = 1; i < 16; i++) {
        if (infos->weapons[i]->getWeaponType() != 1 && !infos->weapons[i]->isLocked())
            return false;
    }
    return true;
}

glitch::scene::ISceneNode* WeaponManager::setWeapon(Character& character, Weapon* weapon,
    bool secondary)
{
    glitch::scene::ISceneNode* node;
    const char* boneName;
    if (secondary) {
        if (weapon->isDouble())
            node = weapon->secondaryNode;
        else
            node = 0;
        boneName = "l_h_weapon-node";
    } else {
        node = weapon->sceneNode;
        boneName = "r_h_weapon-node";
    }
    Application::GetInstance();
    glitch::scene::ISceneNode* bone = character.sceneNode->getSceneNodeFromUID(boneName);
    if (bone) {
        glitch::scene::ISceneNode* weaponNode = weapon->sceneNode;
        if (weaponNode || weapon->getWeaponType() == 1) {
            bone->dispatch->removeAll(bone);
            if (weapon->getWeaponType() != 1) {
                bone->dispatch->addChild(bone, node);
                bone->dispatch->setVisible(bone, true);
                weaponNode->dispatch->setVisible(weaponNode, true);
            }
        }
    }
    return node;
}
