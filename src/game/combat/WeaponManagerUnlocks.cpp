// Reconstructed from Miami retail assembly (no WCH counterpart for these
// WeaponInfos-based helpers). WeaponInfos layout matches WeaponManagerInfos.cpp.

class Character {
public:
    bool isInAVehicle() const;
};

class Weapon {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual ~Weapon();

    int getWeaponType() const;
    bool isLocked() const;
    bool isGun() const;
    void lock();
    void unlock();
};

struct WeaponInfos {
    Weapon* weapons[16];        // +0x00
    int ammunition[11];         // +0x40
    int current;                // +0x6c
    bool showSelector;          // +0x70
    bool unlimited;             // +0x71
};

class WeaponManager {
public:
    static Weapon* createWeapon(int type);

    int getBestUnlockedWeapon(WeaponInfos& infos);
    bool isBetterThan(int a, int b);
    bool hasUnlockedGun(WeaponInfos& infos);
    void releaseWeaponInfos(WeaponInfos* infos) const;
    bool isWeaponUsable(Character& character, Weapon* weapon);
    bool isWeaponUsableFromVehicle(Character& character, Weapon* weapon);
    void initWeapons(WeaponInfos& infos);
    void unlockAllWeapons(WeaponInfos& infos);
    void lockWeapon(int index, WeaponInfos& infos);
    void lockAllWeapons(WeaponInfos& infos);
};

int WeaponManager::getBestUnlockedWeapon(WeaponInfos& infos)
{
    int best = 1;
    for (int i = 15; i > 0; --i) {
        if (infos.weapons[i]->isLocked())
            continue;
        if (i == 15)
            continue;
        if (isBetterThan(i, best))
            best = i;
    }
    return best;
}

bool WeaponManager::hasUnlockedGun(WeaponInfos& infos)
{
    for (int i = 1; i < 16; ++i) {
        if (infos.weapons[i]->isGun() && !infos.weapons[i]->isLocked())
            return true;
    }
    return false;
}

void WeaponManager::releaseWeaponInfos(WeaponInfos* infos) const
{
    if (infos) {
        for (int i = 0; i < 16; ++i) {
            delete infos->weapons[i];
            infos->weapons[i] = 0;
        }
        delete infos;
    }
}

bool WeaponManager::isWeaponUsable(Character& character, Weapon* weapon)
{
    if (!character.isInAVehicle())
        return true;
    return isWeaponUsableFromVehicle(character, weapon);
}

void WeaponManager::initWeapons(WeaponInfos& infos)
{
    for (int i = 0; i < 16; ++i)
        infos.weapons[i] = createWeapon(i);
    infos.weapons[1]->unlock();
    for (int i = 0; i < 11; ++i)
        infos.ammunition[i] = 0;
    infos.current = 1;
    infos.showSelector = false;
}

void WeaponManager::unlockAllWeapons(WeaponInfos& infos)
{
    for (int i = 1; i < 16; ++i) {
        if (infos.weapons[i]->getWeaponType() != 4 && infos.weapons[i]->isLocked()) {
            infos.weapons[i]->unlock();
            infos.showSelector = true;
        }
    }
}

void WeaponManager::lockWeapon(int index, WeaponInfos& infos)
{
    infos.weapons[index]->lock();
    infos.showSelector = false;
    for (int i = 1; i < 16; ++i) {
        if (infos.weapons[i]->getWeaponType() != 1 && !infos.weapons[i]->isLocked()) {
            infos.showSelector = true;
            return;
        }
    }
}

void WeaponManager::lockAllWeapons(WeaponInfos& infos)
{
    for (int i = 1; i < 16; ++i) {
        if (i != 1 && infos.weapons[i])
            infos.weapons[i]->lock();
    }
    for (int i = 0; i < 11; ++i)
        infos.ammunition[i] = 0;
    infos.showSelector = false;
}
