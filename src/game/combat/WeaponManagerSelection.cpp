// Reconstructed from Miami retail assembly. Miami's WeaponManager keeps the
// hand nodes in the manager (+0x00 right, +0x04 left) and per-player state in
// WeaponInfos; WCH's setLHWeapon/setRHWeapon shape (WeaponManager.cpp:97) is
// kept with the extra Character argument.

class Character;
class Weapon {
public:
    bool isLocked() const;
};
namespace glitch { namespace scene { class ISceneNode; } }

struct WeaponInfos {
    Weapon* weapons[16];        // +0x00
    int ammunition[11];         // +0x40
    int current;                // +0x6c
};

class WeaponManager {
public:
    glitch::scene::ISceneNode* setWeapon(Character& character, Weapon* weapon, bool leftHand);
    void setLHWeapon(Character& character, Weapon* weapon);
    void setRHWeapon(Character& character, Weapon* weapon);
    void swapWeapon(Character& character, WeaponInfos& infos);
    void swapWeapon(Character& character, int index, WeaponInfos& infos);
    int getBestUnlockedMeleeWeapon(WeaponInfos& infos);

private:
    glitch::scene::ISceneNode* rightNode; // +0x00
    glitch::scene::ISceneNode* leftNode;  // +0x04
};

int WeaponManager::getBestUnlockedMeleeWeapon(WeaponInfos& infos)
{
    return infos.weapons[2]->isLocked() ? 2 : 1;
}

void WeaponManager::setLHWeapon(Character& character, Weapon* weapon)
{
    leftNode = setWeapon(character, weapon, true);
}

void WeaponManager::setRHWeapon(Character& character, Weapon* weapon)
{
    rightNode = setWeapon(character, weapon, false);
}

void WeaponManager::swapWeapon(Character& character, int index, WeaponInfos& infos)
{
    infos.current = index;
    swapWeapon(character, infos);
}
