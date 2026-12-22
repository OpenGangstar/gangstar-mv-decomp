// Character::stopFire. Reconstructed from Miami retail assembly: releases the
// fire objects only when fire effects are enabled and some are loaded.

class Character {
public:
    void stopFire();
    void freeFireObjects();

    static bool b_isFireOn;

private:
    unsigned char unobserved0[0x4c4];
    void* fireObjects;                  // +0x4c4
};

void Character::stopFire()
{
    if (b_isFireOn && fireObjects)
        freeFireObjects();
}
