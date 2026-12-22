// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: Player's primary base is at +0 and the Character
// base at +4; slot and field names are provisional.

class Shop {
public:
    void trigger(bool enabled);
};

class Vehicle {
public:
    void rent(bool rented);

    unsigned char unknown0[0x180];
    unsigned int flags; // +384
};

// Both bases are really polymorphic so GCC emits the ARM this-adjusting
// thunk; each class declares a bodiless virtual first, so this TU emits no
// vtables.
class PlayerPrimary {
public:
    virtual void primaryKey();
    virtual void primarySlot1(); virtual void primarySlot2(); virtual void primarySlot3(); virtual void primarySlot4(); virtual void primarySlot5(); virtual void primarySlot6(); virtual void primarySlot7(); virtual void primarySlot8(); virtual void primarySlot9(); virtual void primarySlot10(); virtual void primarySlot11(); virtual void primarySlot12();
    virtual void setControlsLocked(bool locked); // +52
};

class Character {
public:
    virtual void characterKey();
    virtual void enable();

    bool isCurrentPlayer() const;
    void resetCollisions();
};

class Player : public PlayerPrimary, public Character {
public:
    virtual void primaryKey();
    virtual void enable();

    void setClosestShop(Shop* shop);
    void setLastUsedVehicle(Vehicle* vehicle);

private:
    unsigned char unknown8[0x708 - 0x8];
    Vehicle* lastUsedVehicle;  // +0x708
    Shop* closestShop;         // +0x70c
};

void Player::setClosestShop(Shop* shop)
{
    if (closestShop && closestShop != shop)
        closestShop->trigger(false);
    closestShop = shop;
}

void Player::enable()
{
    if (!isCurrentPlayer()) {
        resetCollisions();
        Character::enable();
        setControlsLocked(false);
    }
}

void Player::setLastUsedVehicle(Vehicle* vehicle)
{
    if (lastUsedVehicle && (lastUsedVehicle->flags & 0x10000))
        lastUsedVehicle->rent(false);
    lastUsedVehicle = vehicle;
}
