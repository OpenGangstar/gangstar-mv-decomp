// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: field offsets are relative to Player; names are
// provisional.

class LevelObject;
class Vehicle;

class Player {
public:
    bool isTargetable();
    int getMarkerType();
    LevelObject* _GetTarget();
    void initMoveTo(const Vehicle* vehicle);
    void richAsCroesus(bool rich);
    bool isRichAsCroesus() const;

private:
    unsigned char unknown0[0x650];
    LevelObject* target;            // +1616
    unsigned char unknown1620[0x710 - 0x654];
    const Vehicle* moveToVehicle;   // +1808
    unsigned char unknown1812[0x748 - 0x714];
    bool rich;                      // +1864
};

bool Player::isTargetable()
{
    return true;
}

int Player::getMarkerType()
{
    return -1;
}

LevelObject* Player::_GetTarget()
{
    return target;
}

void Player::initMoveTo(const Vehicle* vehicle)
{
    moveToVehicle = vehicle;
}

void Player::richAsCroesus(bool value)
{
    rich = value;
}

bool Player::isRichAsCroesus() const
{
    return rich;
}
