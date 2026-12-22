// Player best-weapon selection, jump and drift completion, and disable.
// Reconstructed from Miami retail assembly. Player's virtuals are declared in
// retail _ZTV6Player primary order (see PlayerCharacterThunks.cpp). The jump
// and drift counters are divided by 100 before they reach AchievementManager;
// their units are not yet recovered.

class Vehicle;
class LevelObject {
public:
    bool isEnabled() const;
};
class Weapon;
class WeaponInfos;
class IEvent;
class EventManager;
namespace Structs { struct Player; }
namespace glitch {
namespace collada { class CColladaFactory; }
namespace video { class IVideoDriver; }
}

class MarkerInterface {
public:
    virtual int getMarkerType() = 0;
};

// Character virtuals that Player overrides here; slot order within Character
// is not relied on.
class Character : public LevelObject {
public:
    virtual void enable();
    virtual void disable();
    virtual bool isInSnipingHUD();
    virtual void leaveCombat();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Weapon* getWeapon() const;
    virtual void damageArmor(int);
    virtual bool isCovered() const;
    virtual WeaponInfos* getWeaponInfos() const;
    virtual bool isTargetable();
    virtual bool hasFinishedEnteringVehicle() const;
    virtual bool hasGun() const;
};

class WeaponManager {
public:
    int getBestUnlockedMeleeWeapon(WeaponInfos&);
    int getBestUnlockedWeapon(WeaponInfos&);
    static WeaponManager* s_weaponManager;
};

class AchievementManager {
public:
    void recordJump(int);
    void recordDrift(int);
    static AchievementManager* s_achievementManager;
};

class Player : public MarkerInterface, public Character {
public:
    virtual int getMarkerType();
    virtual ~Player();
    virtual void Load(const Structs::Player&, glitch::collada::CColladaFactory*);
    virtual void enable();
    virtual bool isInSnipingHUD();
    virtual void leaveCombat();
    virtual void Update(int);
    virtual void Stop();
    virtual void setVehicle(Vehicle*);
    virtual void move(float, float);
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual void show(bool);
    virtual void hide();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void startDriving();
    virtual Vehicle* getVehicle() const;
    virtual Weapon* getWeapon() const;
    virtual void disable();
    virtual void teleportTo(const LevelObject*);
    virtual void finishedStopDriving();
    virtual void drive();
    virtual void stopDrive();
    virtual void moveOutOfVehicle(bool);
    virtual void moveTo(LevelObject*);
    virtual void die(bool, bool);
    virtual void damageArmor(int);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void setWeapon(int);
    virtual void pollForCover();
    virtual void toggleInCover();
    virtual void takeCover();
    virtual void leaveCover();
    virtual bool isCovered() const;
    virtual bool inCoverRange() const;
    virtual WeaponInfos* getWeaponInfos() const;
    virtual bool isTargetable();
    virtual bool canDetect(Character*);
    virtual float getThreatFactor(Character*);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual bool hasGun() const;


    void equipBestMeleeWeapon();
    void equipBestWeapon();
    void jumpFinished();
    void driftFinished();

    static Player* s_player;

private:
    unsigned char unknown8[0x7b0 - 0x8];
    int driftDistance;              // +0x7b0
    int jumpDistance;               // +0x7b4
};

void Player::equipBestMeleeWeapon()
{
    setWeapon(WeaponManager::s_weaponManager->getBestUnlockedMeleeWeapon(*getWeaponInfos()));
}

void Player::equipBestWeapon()
{
    setWeapon(WeaponManager::s_weaponManager->getBestUnlockedWeapon(*getWeaponInfos()));
}

void Player::jumpFinished()
{
    int jump = jumpDistance / 100;
    if (jump > 0)
        AchievementManager::s_achievementManager->recordJump(jump);
    jumpDistance = 0;
}

void Player::driftFinished()
{
    if (driftDistance >= 100)
        AchievementManager::s_achievementManager->recordDrift(driftDistance / 100);
    driftDistance = 0;
}

void Player::disable()
{
    if (!isEnabled() || this == s_player)
        return;
    if (getVehicle())
        moveOutOfVehicle(false);
    hide();
    Character::disable();
    setWeapon(1);
}
