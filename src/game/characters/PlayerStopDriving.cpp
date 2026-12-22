// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: Player's primary base is at +0 and the Character
// base at +4; slot and field names are provisional.

class LevelObject;

class GameObjectManager {
public:
    static bool isBoat(LevelObject* object);
};

class CControlManager {
public:
    void lock();
};

class EnvZoneMgr {
public:
    static EnvZoneMgr* Get();
    void StartAmbientSound();
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179e4];
    CControlManager* controlManager; // +0x179e4
};

class Vehicle;
struct VehicleDispatch {
    void* unknown0[35];
    float (*getSpeed)(Vehicle*); // +140
    void* unknown144;
    float (*getVerticalSpeed)(Vehicle*); // +148
};
class Vehicle {
public:
    bool isAirborne() const;
    bool isOnWater() const;

    const VehicleDispatch* dispatch;
};

class Character;
struct CharacterDispatch {
    void* unknown0[11];
    void (*setVehicle)(Character*, Vehicle*); // +44
    void* unknown48[41];
    void (*setDrivingState)(Character*, int); // +212
};

class Character {
public:
    bool isCurrentPlayer() const;
    void teleportShapeToVehicle();

    const CharacterDispatch* characterDispatch;
};

class Player;
struct PlayerDispatch {
    void* unknown0[13];
    void (*setControl)(Player*, int); // +52
    void* unknown56[9];
    void (*onStopDriving)(Player*); // +92
};

class PlayerPrimary {
protected:
    const PlayerDispatch* dispatch;
};

class Player : public PlayerPrimary, public Character {
public:
    void stopDriving(bool exitImmediately);

private:
    unsigned char unknown8[0x55c - 0x8];
    Vehicle* vehicle;             // +0x55c
    unsigned char unknown1376[0x674 - 0x560];
    int exitVehicle;              // +0x674
};

void Player::stopDriving(bool exitImmediately)
{
    dispatch->onStopDriving(this);
    characterDispatch->setVehicle(this, vehicle);
    if (vehicle->dispatch->getSpeed(vehicle) > 18.0f
        || (vehicle->isAirborne() && vehicle->dispatch->getVerticalSpeed(vehicle) >= 300.0f)
        || (vehicle->isOnWater() && !GameObjectManager::isBoat(reinterpret_cast<LevelObject*>(vehicle))))
        characterDispatch->setDrivingState(this, 8);
    else
        characterDispatch->setDrivingState(this, 4);
    if (exitImmediately)
        exitVehicle = 1;
    else
        exitVehicle = 2;
    teleportShapeToVehicle();
    Application* application = Application::GetInstance();
    if (isCurrentPlayer())
        application->controlManager->lock();
    dispatch->setControl(this, 0);
    EnvZoneMgr::Get()->StartAmbientSound();
}
