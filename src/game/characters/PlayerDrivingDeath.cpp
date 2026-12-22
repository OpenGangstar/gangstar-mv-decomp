// Player::startDriving with its _ZThn4_ non-virtual thunk.
// Reconstructed from Miami retail assembly.
//
// Player's own virtuals are declared in retail _ZTV6Player primary order
// (isInSnipingHUD at +20, leaveCombat at +24, Stop at +32, getWeaponInfos at
// +144). getMarkerType is declared first and is not defined here, so no vtable
// is emitted.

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
    virtual void startDriving();
    virtual void die(bool, bool);
    virtual WeaponInfos* getWeaponInfos() const;

    bool isCurrentPlayer() const;

protected:
    unsigned char unknown4[0x558 - 0x4];
    Vehicle* vehicle;               // Character +0x558
};

struct VehicleDispatch {
    void* unknown0[60];
    void (*onDriverEntered)(Vehicle*);        // +240
    void* unknown244[39];
    int (*computeDriveState)(Vehicle*);       // +400
};

class Vehicle {
public:
    const VehicleDispatch* dispatch;
    unsigned char unknown4[0x180 - 0x4];
    unsigned int flags;                       // +0x180
    unsigned char unknown388[0x29c - 0x184];
    int driveState;                           // +0x29c
};

class WeaponManager {
public:
    void lockWeapon(int weapon, WeaponInfos& infos);
    static WeaponManager* s_weaponManager;
};

class CHudManager {
public:
    void hide();
    void activateScreen();
    static CHudManager* s_hudManager;
};

class EnvZoneMgr {
public:
    static EnvZoneMgr* Get();
    void StopAmbientSounds();
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void playerDrives(Vehicle* vehicle);
};

class CControlManager {
public:
    void exitSniping(bool, bool);
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179e4];
    CControlManager* controlManager; // +0x179e4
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

    static Player* s_player;

private:
    unsigned char unknown560[0x674 - 0x560];
    int drivingState;               // +0x674
};

void Player::startDriving()
{
    Character::startDriving();
    vehicle->dispatch->onDriverEntered(vehicle);
    vehicle->flags &= ~0x20000000;
    Vehicle* car = vehicle;
    int state = car->dispatch->computeDriveState(car);
    if (!(car->flags & 0x20000000))
        car->driveState = state;
    drivingState = 1;
    if (isCurrentPlayer()) {
        EnvZoneMgr::Get()->StopAmbientSounds();
        CHudManager::s_hudManager->activateScreen();
        ScriptManager::getInstance()->playerDrives(vehicle);
    }
}
