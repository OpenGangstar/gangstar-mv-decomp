// WeaponManager::getKeepWeaponsWhenBustedCost (nonmatching).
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

int WeaponManager::getKeepWeaponsWhenBustedCost(WeaponInfos& infos)
{
    int total = 0;
    Player* player = Player::s_player;
    int itemCount = MenuManager::s_WeaponShopDataCount;
    for (int i = 0; i < itemCount; i++) {
        int id = MenuManager::s_WeaponShopData[i].id;
        int type = id & 0xffff;
        int index = id >> 16;
        if (type == 251 && !infos.weapons[index]->isLocked()) {
            int count;
            if (index == 3)
                count = infos.weapons[8]->isLocked() ? 1 : 2;
            else if (index == 7)
                count = infos.weapons[5]->isLocked() ? 1 : 2;
            else
                count = 1;
            int cost = MenuManager::s_WeaponShopData[i].price * 10;
            total += count * cost / 100;
        } else if (type == 133 && index == 1 && player->armor > 0) {
            int cost = player->armor * MenuManager::s_WeaponShopData[i].price * 10;
            total += cost / 20000;
        }
    }
    return total;
}
