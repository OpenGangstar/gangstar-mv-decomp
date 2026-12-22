// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: Player's primary base is at +0 and the Character
// base at +4; field names are provisional.

class Vehicle;

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
    bool areBlockingCommandsSkipped() const;
};

// Both bases are really polymorphic so GCC emits the ARM this-adjusting
// thunks; each class declares a bodiless virtual first, so this TU emits no
// vtables.
class Character {
public:
    virtual void characterKey();
    virtual void pollForCover();
    virtual Vehicle* getVehicle() const;

    bool isCurrentPlayer() const;
};

class PlayerPrimary {
public:
    virtual void primaryKey();
};

class Player : public PlayerPrimary, public Character {
public:
    virtual void primaryKey();
    virtual void pollForCover();
    virtual Vehicle* getVehicle() const;

private:
    unsigned char unknown8[0x488 - 0x8];
    int coverObject;              // +0x488
    unsigned char unknown1164[0x55c - 0x48c];
    Vehicle* vehicle;             // +0x55c
    unsigned char unknown1376[0x68c - 0x560];
    int coverRequest;             // +0x68c
    unsigned char unknown1680[0x714 - 0x690];
    bool cinematicVehicle;        // +0x714
    unsigned char unknown1813[0x798 - 0x715];
    int coverControl;             // +0x798
};

void Player::pollForCover()
{
    if (!isCurrentPlayer() || coverControl || coverRequest) {
        Character::pollForCover();
        return;
    }
    if (!coverObject)
        return;
    Character::pollForCover();
}

Vehicle* Player::getVehicle() const
{
    if (ScriptManager::getInstance()->isInCinematic() && !cinematicVehicle
        && !ScriptManager::getInstance()->areBlockingCommandsSkipped())
        return 0;
    return vehicle;
}
