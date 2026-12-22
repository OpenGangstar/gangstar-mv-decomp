// Player::showWeaponSelector.
// Reconstructed from Miami retail assembly. Player's virtuals are declared in
// retail _ZTV6Player primary order (see PlayerCharacterThunks.cpp).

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
    virtual void setVehicle(Vehicle*);
    bool isInAVehicle() const;
    bool isCurrentPlayer() const;
    void changeWeapon(int);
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
    void showWeaponSelector(WeaponInfos&);
    bool isWeaponUsableFromVehicle(Character&, Weapon*);
    static WeaponManager* s_weaponManager;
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


    void showWeaponSelector();

private:
    unsigned char unknown8[0x7b8 - 0x8];
};

void Player::showWeaponSelector()
{
    if (isInAVehicle())
        WeaponManager::s_weaponManager->isWeaponUsableFromVehicle(*this, getWeapon());
    else
        WeaponManager::s_weaponManager->showWeaponSelector(*getWeaponInfos());
}
