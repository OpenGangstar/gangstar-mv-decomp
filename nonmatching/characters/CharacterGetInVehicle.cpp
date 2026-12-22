// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI views only; slot and field names are provisional.

namespace Data {
struct AnimationSet {
};
}

class AnimationManager {
public:
    static AnimationManager* getInstance();
    void switchAnimation(Data::AnimationSet& set, int from, const Data::AnimationSet& other,
        int to) const;
};

class FactionsManager {
public:
    static FactionsManager* getInstance();
    bool isFriendly(int faction, int other);
};

class Character;
class Vehicle;

struct VehicleDispatch {
    void* unknown0[63];
    int (*getFreeLeftSeat)(Vehicle*);  // +252
    int (*getFreeRightSeat)(Vehicle*); // +256
};

class Vehicle {
public:
    bool isLeftDoor(int door) const;
    void immobilize();

    const VehicleDispatch* dispatch;
    unsigned char unknown4[0x148 - 0x4];
    float enterAnimationSpeed;  // +0x148
    unsigned char unknown332[0x280 - 0x14c];
    Character* driver;          // +0x280
};

struct CharacterDispatch {
    void* unknown0[98];
    bool (*playAnimation)(Character*, int animation, float speed, bool loop, int blendTime,
        int priority, void* callback); // +392
};

class Character {
public:
    void getInVehicle(Vehicle& vehicle);
    void removeCollisions();

private:
    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x2c - 0x4];
    Data::AnimationSet animationSet;    // +44
    unsigned char unknown45[0x453 - 0x2d];
    bool noSeatAvailable;               // +0x453
    unsigned char unknown1108[0x558 - 0x454];
    Vehicle* vehicle;                   // +0x558
    unsigned char unknown1372[0x584 - 0x55c];
    unsigned int movementFlags;         // +0x584
    unsigned char unknown1416[0x598 - 0x588];
    int faction;                        // +0x598
    unsigned char unknown1436[0x670 - 0x59c];
    int door;                           // +0x670
};

void Character::getInVehicle(Vehicle& target)
{
    int targetDoor = door;
    vehicle = &target;
    bool left = target.isLeftDoor(targetDoor);
    if (vehicle && !(movementFlags & 0x10000)) {
        movementFlags |= 0x10000;
        removeCollisions();
        vehicle->immobilize();
        if (left) {
            if (!vehicle->driver
                || FactionsManager::getInstance()->isFriendly(faction, vehicle->driver->faction)) {
                if (vehicle->dispatch->getFreeLeftSeat(vehicle) != -1) {
                    AnimationManager::getInstance()->switchAnimation(animationSet, 148, animationSet, 149);
                    dispatch->playAnimation(this, 148, vehicle->enterAnimationSpeed, false, 0, 125, 0);
                } else {
                    noSeatAvailable = true;
                }
            }
        } else if (vehicle->dispatch->getFreeRightSeat(vehicle) != -1) {
            AnimationManager::getInstance()->switchAnimation(animationSet, 148, animationSet, 150);
            dispatch->playAnimation(this, 148, vehicle->enterAnimationSpeed, false, 0, 125, 0);
        } else {
            noSeatAvailable = true;
        }
    }
}
