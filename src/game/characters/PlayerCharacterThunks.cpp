// Player overrides of Character virtuals and their _ZThn4_ non-virtual thunks.
// Reconstructed from Miami retail assembly. GCC emits each ARM thunk immediately
// before the Thumb body it adjusts to (this - 4, the Character base at +4).
//
// Player's own virtuals are declared in retail _ZTV6Player primary order, so the
// virtual call to getWeaponInfos uses slot +144 as in retail. getMarkerType is
// declared first and is not defined here, so neither vtable is emitted (both are
// referenced through the GOT).
//
// The thunks of overrides already credited in char-mission units (getWeaponInfos,
// isTargetable, ...) are not selected here: each thunk shares its body's section,
// so selecting the thunk would also select the already-credited body.

class Vehicle;
class LevelObject;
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
class Character {
public:
    virtual void enable();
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
    bool hasUnlockedGun(WeaponInfos& infos);
    Weapon* getCurrentWeapon(WeaponInfos& infos) const;
    static WeaponManager* s_weaponManager;
};

class CHudManager {
public:
    void pokeArmorBar(bool);
    bool isInSniperHud() const;
    bool isInCameraHud() const;
    static CHudManager* s_hudManager;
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


private:
    unsigned char unknown8[0x588 - 0x8];
    unsigned int movementFlags;     // +0x588
    unsigned char unknown58c[0x7ec - 0x58c];
    WeaponInfos* weaponInfos;       // +0x7ec
};

bool Player::isInSnipingHUD()
{
    CHudManager* hud = CHudManager::s_hudManager;
    return hud->isInSniperHud() || hud->isInCameraHud();
}

Weapon* Player::getWeapon() const
{
    return WeaponManager::s_weaponManager->getCurrentWeapon(*getWeaponInfos());
}

void Player::damageArmor(int armor)
{
    CHudManager::s_hudManager->pokeArmorBar(false);
    Character::damageArmor(armor);
}

bool Player::hasGun() const
{
    return WeaponManager::s_weaponManager->hasUnlockedGun(*getWeaponInfos());
}
