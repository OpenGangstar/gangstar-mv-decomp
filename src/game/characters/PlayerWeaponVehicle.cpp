// Player::setVehicle with its _ZThn4_ non-virtual thunk.
// Reconstructed from Miami retail assembly.
//
// Player's own virtuals are declared in retail _ZTV6Player primary order
// (getWeapon at +72, getWeaponInfos at +144). getMarkerType is declared first
// and is not defined here, so no vtable is emitted.

class Vehicle;
class LevelObject;
class Weapon;
class WeaponInfos;
namespace Structs { struct Player; }
namespace glitch {
namespace collada { class CColladaFactory; }
namespace video { class IVideoDriver; }
}

class MarkerInterface {
public:
    virtual int getMarkerType() = 0;
};

class Character {
public:
    virtual void setVehicle(Vehicle*);
    virtual void setWeapon(int);
    virtual Weapon* getWeapon() const;
    virtual WeaponInfos* getWeaponInfos() const;

    bool isCurrentPlayer() const;
    void changeWeapon(int weapon);

protected:
    unsigned char unknown4[0x558 - 0x4];
    Vehicle* vehicle;               // Character +0x558
};

struct VehicleDispatch {
    void* unknown0[19];
    void (*setGameObjectType)(Vehicle*, int); // +76
    int (*getGameObjectType)(Vehicle*);       // +80
};

class Vehicle {
public:
    const VehicleDispatch* dispatch;
};

class GameObjectManager {
public:
    void AddGameObjectOfType(int type);
    void RemoveGameObjectOfType(int type);
    static GameObjectManager* s_gom;
};

class WeaponManager {
public:
    void swapWeapon(Character& character, int weapon, WeaponInfos& infos);
    static WeaponManager* s_weaponManager;
};

class CHudManager {
public:
    void setHUDWeapon(Weapon* weapon);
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

    void setLastUsedVehicle(Vehicle* vehicle);

private:
    unsigned char unknown560[0x708 - 0x560];
    Vehicle* lastUsedVehicle;       // +0x708
};

void Player::setVehicle(Vehicle* target)
{
    Character::setVehicle(target);
    if (target) {
        if (lastUsedVehicle != target) {
            GameObjectManager::s_gom->RemoveGameObjectOfType(
                vehicle->dispatch->getGameObjectType(vehicle));
            GameObjectManager::s_gom->AddGameObjectOfType(17);
            vehicle->dispatch->setGameObjectType(vehicle, 17);
        }
        setLastUsedVehicle(target);
    }
}
