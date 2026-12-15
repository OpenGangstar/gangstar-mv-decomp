// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/PhysicAttributes.cpp:134. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view: 208-byte per-slot records at +48.

class PhysicAttributes {
public:
    struct Info {
        unsigned char unknown0[0x8c];
        bool onGround;    // +140
        bool wasOnGround; // +141
        unsigned char unknown142[0xd0 - 0x8e];
    };

    void SetIsOnGround(int slot, bool value);

private:
    unsigned char unknown0[0x30];
    Info* info; // +48
};

void PhysicAttributes::SetIsOnGround(int slot, bool value)
{
    info[slot].wasOnGround = info[slot].onGround;
    info[slot].onGround = value;
}
