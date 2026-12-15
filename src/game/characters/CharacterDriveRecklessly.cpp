// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; field names are provisional.

class Vehicle {
public:
    void clearChase();

    void driveRecklessly()
    {
        const int speed = recklessSpeed;
        const unsigned int currentFlags = flags;
        if (!(currentFlags & 0x20000000))
            targetSpeed = speed;
        flags = currentFlags | 0x1000;
    }

    unsigned char unknown0[0x180];
    unsigned int flags;        // +384
    unsigned char unknown388[0x29c - 0x184];
    int targetSpeed;           // +668
    int recklessSpeed;         // +672
};

class Character {
public:
    void setDriveRecklessly(bool reckless);

private:
    const void* dispatch;
    unsigned char unknown4[0x558 - 0x4];
    Vehicle* vehicle;              // +1368
    unsigned char unknown1372[0x584 - 0x55c];
    unsigned int movementFlags;    // +1412
};

void Character::setDriveRecklessly(bool reckless)
{
    if (reckless) {
        if (vehicle)
            vehicle->driveRecklessly();
        movementFlags |= 4;
    } else {
        if (vehicle)
            vehicle->clearChase();
        movementFlags &= ~4u;
    }
}
