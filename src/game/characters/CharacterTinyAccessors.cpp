// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; field names are provisional.

class LevelObject;
class Path;

class Character {
public:
    void resetProgression();
    void onBumped();
    void onVehicleBumped();
    void aiSetIntention(int intention);
    LevelObject* aiGetDestination() const;
    LevelObject* aiGetVehicle() const;
    LevelObject* getLockTarget() const;
    int getMaxHealth() const;
    void setCanFight(bool value);
    bool canFight() const;
    void setCanFightPlayer(bool value);
    bool canFightPlayer() const;
    bool isSeatedInVehicle() const;
    bool heardGunshot() const;
    void setHeardGunshot(bool value);
    int getPreviousWeapon() const;
    void setPreviousWeapon(int weapon);
    int getNameStrID() const;
    void stopSprinting();
    void clearFollowPath();

    void shout(int id);
    void setMoveAnimation(float speed, bool sprint);
    void setFollowPath(const Path* path, bool loop, int waypoint);

private:
    const void* dispatch;
    unsigned char unknown4[0x453 - 0x4];
    bool seatedInVehicle;          // +1107
    unsigned char unknown1108[0x460 - 0x454];
    int intentions;                // +1120
    unsigned char unknown1124[0x47c - 0x464];
    bool gunshotHeard;             // +1148
    unsigned char unknown1149[0x4b4 - 0x47d];
    int previousWeapon;            // +1204
    unsigned char unknown1208[0x4d4 - 0x4b8];
    LevelObject* aiDestination;    // +1236
    unsigned char unknown1240[4];
    LevelObject* aiVehicle;        // +1244
    unsigned char unknown1248[0x538 - 0x4e0];
    int progression;               // +1336
    unsigned char unknown1340[0x554 - 0x53c];
    LevelObject* lockTarget;       // +1364
    unsigned char unknown1368[0x574 - 0x558];
    int maxHealth;                 // +1396
    unsigned char unknown1400[0x5bc - 0x578];
    int nameStrID;                 // +1468
    unsigned char unknown1472[0x5d4 - 0x5c0];
    bool fightAllowed;             // +1492
    bool fightPlayerAllowed;       // +1493
};

void Character::resetProgression()
{
    progression = 0;
}

void Character::onBumped()
{
    shout(11);
}

void Character::onVehicleBumped()
{
    shout(2);
}

void Character::aiSetIntention(int intention)
{
    intentions |= intention;
}

LevelObject* Character::aiGetDestination() const
{
    return aiDestination;
}

LevelObject* Character::aiGetVehicle() const
{
    return aiVehicle;
}

LevelObject* Character::getLockTarget() const
{
    return lockTarget;
}

int Character::getMaxHealth() const
{
    return maxHealth;
}

void Character::setCanFight(bool value)
{
    fightAllowed = value;
}

bool Character::canFight() const
{
    return fightAllowed;
}

void Character::setCanFightPlayer(bool value)
{
    fightPlayerAllowed = value;
}

bool Character::canFightPlayer() const
{
    return fightPlayerAllowed;
}

bool Character::isSeatedInVehicle() const
{
    return seatedInVehicle;
}

bool Character::heardGunshot() const
{
    return gunshotHeard;
}

void Character::setHeardGunshot(bool value)
{
    gunshotHeard = value;
}

int Character::getPreviousWeapon() const
{
    return previousWeapon;
}

void Character::setPreviousWeapon(int weapon)
{
    previousWeapon = weapon;
}

int Character::getNameStrID() const
{
    return nameStrID;
}

void Character::stopSprinting()
{
    setMoveAnimation(0.0f, false);
}

void Character::clearFollowPath()
{
    setFollowPath(0, false, 0);
}
