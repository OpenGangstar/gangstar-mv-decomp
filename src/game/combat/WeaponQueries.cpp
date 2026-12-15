// Reconstructed from Miami retail assembly; names follow the Miami symbols.
// Partial Miami Weapon layout, consistent with WeaponAccessors.cpp.

class Weapon {
public:
    int getAngle() const;
    int getRangeSQ() const;
    bool isMelee() const;
    bool isGrenade() const;

private:
    unsigned char unknown00[0x38];
    int weaponType;             // +0x38
    unsigned char unknown3c[0x40 - 0x3c];
    int angle;                  // +0x40
    unsigned char unknown44[0x48 - 0x44];
    int range;                  // +0x48
};

int Weapon::getAngle() const { return angle; }
int Weapon::getRangeSQ() const { return range * range; }

bool Weapon::isMelee() const
{
    return static_cast<unsigned int>(weaponType - 1) <= 1u;
}

bool Weapon::isGrenade() const
{
    return static_cast<unsigned int>(weaponType - 12) <= 1u;
}
