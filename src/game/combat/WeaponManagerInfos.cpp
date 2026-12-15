// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/WeaponManager.cpp:65. See src/game/world/WCH-LICENSE.txt.
// Miami moves per-player weapon state into a caller-supplied WeaponInfos;
// its layout below is inferred from the retail accessors.

class Weapon;

struct WeaponInfos {
    Weapon* weapons[16];        // +0x00
    int ammunition[11];         // +0x40
    int current;                // +0x6c
    bool showSelector;          // +0x70
    bool unlimited;             // +0x71
};

class WeaponManager {
public:
    bool showWeaponSelector(WeaponInfos& infos);
    void unlimitedAmmo(WeaponInfos& infos, bool value);
    bool areAmmoUnlimited(WeaponInfos& infos) const;
    int getAmmo(int type, WeaponInfos& infos);
    void setAmmo(int type, int count, WeaponInfos& infos);
    Weapon* getWeaponInList(int index, WeaponInfos& infos);
    Weapon* getCurrentWeapon(WeaponInfos& infos) const;
    bool isBetterThan(int a, int b);
};

bool WeaponManager::showWeaponSelector(WeaponInfos& infos) { return infos.showSelector; }
void WeaponManager::unlimitedAmmo(WeaponInfos& infos, bool value) { infos.unlimited = value; }
bool WeaponManager::areAmmoUnlimited(WeaponInfos& infos) const { return infos.unlimited; }

int WeaponManager::getAmmo(int type, WeaponInfos& infos)
{
    if (infos.ammunition[type] <= 0 && infos.unlimited) return 1;
    return infos.ammunition[type];
}

void WeaponManager::setAmmo(int type, int count, WeaponInfos& infos)
{
    if (type < 0) return;
    if (infos.unlimited && infos.ammunition[type] >= count) return;
    if (type != 9) infos.ammunition[type] = count;
}

Weapon* WeaponManager::getWeaponInList(int index, WeaponInfos& infos)
{
    return infos.weapons[index];
}

Weapon* WeaponManager::getCurrentWeapon(WeaponInfos& infos) const
{
    return infos.weapons[infos.current];
}

bool WeaponManager::isBetterThan(int a, int b)
{
    return a > b || b == 15;
}
