// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: Player's primary base is at +0 and the Character
// base at +4; field names are provisional.

class Character {
public:
    bool isCovered() const;
    void setProperty(int property, int value);
    int getProperty(int property) const;

protected:
    const void* characterDispatch;
};

class PlayerPrimary {
protected:
    const void* dispatch;
};

class Player : public PlayerPrimary, public Character {
public:
    void lockSwitchWeapon();
    void unlockSwitchWeapon();
    bool isCovered() const;
    void setProperty(int property, int value);
    int getProperty(int property) const;
    const void* getWeaponInfos() const;
    bool hasFinishedEnteringVehicle() const;

private:
    unsigned char unknown8[0x588 - 0x8];
    unsigned int movementFlags;    // +0x588
    unsigned char unknown1420[0x7e8 - 0x58c];
    bool switchWeaponLocked;       // +0x7e8
    unsigned char unknown2025[0x7ec - 0x7e9];
    const void* weaponInfos;       // +0x7ec
};

void Player::lockSwitchWeapon()
{
    switchWeaponLocked = true;
}

void Player::unlockSwitchWeapon()
{
    switchWeaponLocked = false;
}

bool Player::isCovered() const
{
    return Character::isCovered();
}

void Player::setProperty(int property, int value)
{
    Character::setProperty(property, value);
}

int Player::getProperty(int property) const
{
    return Character::getProperty(property);
}

const void* Player::getWeaponInfos() const
{
    return weaponInfos;
}

bool Player::hasFinishedEnteringVehicle() const
{
    return (movementFlags & 0x1000) != 0;
}
