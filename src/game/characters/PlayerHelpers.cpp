// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: Player's primary base is at +0 and the Character
// base at +4; slot and field names are provisional.

class Vehicle;
class LevelObject;
typedef LevelObject* LevelObjectPtr;

class Weapon {
public:
    void hide();
};

class Player;
struct PlayerDispatch {
    void* unknown0[18];
    Weapon* (*getWeapon)(Player*); // +72
};

class PlayerPrimary {
protected:
    const PlayerDispatch* dispatch;
};

class Character {
public:
    void leaveCombat();

protected:
    const void* characterDispatch;
};

class Player : public PlayerPrimary, public Character {
public:
    bool inCoverRange() const;
    void leaveCombat();
    void cleanDriving();
    void toggleCoverControl();
    void clearPhotoTargets();
    void setCash(int value);
    void addCurrentDriftDistance(float distance);
    void addCurrentJumpDistance(float distance);
    void onTargetReached();

    void delockTarget();
    void justStoleCar(Vehicle* vehicle);

private:
    unsigned char unknown8[0x457 - 0x8];
    bool drivingFlag;              // +0x457
    unsigned char unknown1112[0x64d - 0x458];
    bool drivingInput;             // +0x64d
    unsigned char unknown1614[0x710 - 0x64e];
    Vehicle* targetVehicle;        // +0x710
    unsigned char unknown1812[0x748 - 0x714];
    bool cashLimited;              // +0x748
    unsigned char unknown1865[0x74c - 0x749];
    int cash;                      // +0x74c
    unsigned char unknown1872[0x798 - 0x750];
    int coverControl;              // +0x798
    int coverRange;                // +0x79c
    unsigned char unknown1952[0x7b0 - 0x7a0];
    int driftDistance;             // +0x7b0
    int jumpDistance;              // +0x7b4
    unsigned char unknown1976[0x7dc - 0x7b8];
    LevelObjectPtr* photoTargetsBegin; // +0x7dc
    LevelObjectPtr* photoTargetsEnd;   // +0x7e0
};

bool Player::inCoverRange() const
{
    return coverRange != 4;
}

void Player::leaveCombat()
{
    delockTarget();
    Character::leaveCombat();
}

void Player::cleanDriving()
{
    drivingInput = false;
    drivingFlag = false;
}

void Player::toggleCoverControl()
{
    if (coverControl == 1)
        coverControl = 0;
    else
        coverControl = 1;
}

void Player::clearPhotoTargets()
{
    if (photoTargetsBegin != photoTargetsEnd)
        photoTargetsEnd = photoTargetsBegin;
}

void Player::setCash(int value)
{
    if (!cashLimited || cash < value)
        cash = value;
}

void Player::addCurrentDriftDistance(float distance)
{
    driftDistance = static_cast<int>(driftDistance + distance);
}

void Player::addCurrentJumpDistance(float distance)
{
    jumpDistance = static_cast<int>(jumpDistance + distance);
}

void Player::onTargetReached()
{
    dispatch->getWeapon(this)->hide();
    justStoleCar(targetVehicle);
    targetVehicle = 0;
}
