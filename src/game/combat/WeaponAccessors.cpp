// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/Weapon.cpp:61. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Field offsets come from the Miami retail accessors;
// names follow WCH. Miami's shootFromCar is an empty body (WCH has logic).

namespace glitch { namespace core {
template <typename T>
struct vector3d {
    T X;
    T Y;
    T Z;
};
} }

class Weapon {
public:
    int getAmmoType() const;
    int getClipSize() const;
    int getClip() const;
    int getRange() const;
    int getCone() const;
    int getDamage() const;
    int getShootfrequency() const;
    int getDryShootfrequency() const;
    bool isLocked() const;
    void setClipSize(int value);
    void setClip(int value);
    bool isTwoHanded() const;
    void shootFromCar(bool flag, const glitch::core::vector3d<float>& start,
                      const glitch::core::vector3d<float>& direction,
                      glitch::core::vector3d<float>& result);

private:
    // The prefix includes inherited LevelObject storage.
    unsigned char beforeClipSize[0x3c];
    int clipSize;               // +0x3c
    unsigned char unknown40[0x44 - 0x40];
    int clip;                   // +0x44
    int range;                  // +0x48
    int cone;                   // +0x4c
    unsigned char unknown50[0x54 - 0x50];
    int damage;                 // +0x54
    int shootFrequency;         // +0x58
    int dryShootFrequency;      // +0x5c
    int ammoType;               // +0x60
    unsigned int flags;         // +0x64
    unsigned char unknown68[0xa1 - 0x68];
    bool locked;                // +0xa1
};

void Weapon::shootFromCar(bool, const glitch::core::vector3d<float>&,
                          const glitch::core::vector3d<float>&,
                          glitch::core::vector3d<float>&)
{
}

int Weapon::getAmmoType() const { return ammoType; }
int Weapon::getClipSize() const { return clipSize; }
int Weapon::getClip() const { return clip; }
int Weapon::getRange() const { return range; }
int Weapon::getCone() const { return cone; }
int Weapon::getDamage() const { return damage; }
int Weapon::getShootfrequency() const { return shootFrequency; }
int Weapon::getDryShootfrequency() const { return dryShootFrequency; }
bool Weapon::isLocked() const { return locked; }
void Weapon::setClipSize(int value) { clipSize = value; }
void Weapon::setClip(int value) { clip = value; }
bool Weapon::isTwoHanded() const { return (flags & 4) != 0; }
