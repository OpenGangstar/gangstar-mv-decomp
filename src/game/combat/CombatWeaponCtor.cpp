// Weapon constructor.
// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; field names are provisional. Weapon declares an
// undefined virtual first, so no vtable is emitted (retail reaches it through
// the GOT).

class LevelObject {
public:
    LevelObject();
    virtual void keyFunction();

protected:
    unsigned char unknown4[0x68 - 0x4];
};

class Weapon : public LevelObject {
public:
    Weapon();
    virtual void weaponKeyFunction();

private:
    int value104;                   // +104
    int value108;                   // +108
    int value112;                   // +112
    int value116;                   // +116
    int value120;                   // +120
    int value124;                   // +124
    int value128;                   // +128
    int value132;                   // +132
    int ammoType;                   // +136
    int value140;                   // +140
    unsigned char unknown144[0x94 - 0x90];
    int value148;                   // +148
    int value152;                   // +152
    unsigned char unknown156[0xa1 - 0x9c];
    bool locked;                    // +161
    unsigned char unknown162;
    bool visible;                   // +163
};

Weapon::Weapon()
{
    value128 = 0;
    value132 = 0;
    ammoType = -2;
    value140 = 0;
    value148 = 0;
    value152 = 0;
    locked = true;
    value104 = 0;
    value108 = 0;
    value112 = 0;
    value116 = 0;
    value120 = 0;
    value124 = 0;
    visible = false;
}
