// Adapted from the MIT-licensed WCH Weapon.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984.
class Weapon {
public:
    bool isGun() const;
    bool isDouble() const;
    bool isProjectile() const;
    int getWeaponType() const;

private:
    // Partial Miami layout. The prefix includes inherited LevelObject storage.
    unsigned char beforeWeaponType[0x38];
    int weaponType;
    unsigned char beforeFlags[0x64 - 0x3c];
    unsigned int flags;
};

bool Weapon::isGun() const
{
    const int type = weaponType;
    return type == 3 || type == 5 || type == 8 || type == 7 ||
           type == 9 || type == 6 || type == 11 || type == 10 ||
           type == 13 || type == 12 || type == 14;
}

bool Weapon::isDouble() const
{
    return (flags & 1u) != 0;
}

bool Weapon::isProjectile() const
{
    return static_cast<unsigned int>(weaponType) - 11u < 3u;
}

int Weapon::getWeaponType() const
{
    return weaponType;
}
