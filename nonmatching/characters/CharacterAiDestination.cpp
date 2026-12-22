// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI views only; slot and field names are provisional.

class Character;
class LevelObject;

struct LevelObjectDispatch {
    void* unknown0[59];
    int (*getFreeSeat)(LevelObject*, Character*); // +236
    void* unknown240[7];
    LevelObject* (*getVehicle)(LevelObject*); // +268
};

class LevelObject {
public:
    const LevelObjectDispatch* dispatch;
    unsigned char unknown4[0x10 - 0x4];
    void* sceneNode; // +16
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
    static bool isCharacter(const LevelObject* object);
    static bool isMoto(LevelObject* object);
    static bool isBoat(LevelObject* object);
};

class Character : public LevelObject {
public:
    void aiSetDestination(LevelObject* destination);
    bool isDriving() const;

private:
    unsigned char unknown20[0x450 - 0x14];
    bool hasDestination;            // +0x450
    unsigned char unknown1105[0x4d4 - 0x451];
    LevelObject* destination;       // +0x4d4
    unsigned char unknown1240[0x53c - 0x4d8];
    int destinationRadiusSq;        // +0x53c
    unsigned char unknown1344[0x584 - 0x540];
    unsigned int movementFlags;     // +0x584
    unsigned char unknown1416[0x648 - 0x588];
    bool destinationReached;        // +0x648
    unsigned char unknown1609[0x670 - 0x649];
    int seat;                       // +0x670
};

void Character::aiSetDestination(LevelObject* target)
{
    destination = target;
    if (target
        && ((!GameObjectManager::isVehicle(target) && !GameObjectManager::isCharacter(target))
            || target->sceneNode)) {
        hasDestination = true;
        if (GameObjectManager::isCharacter(destination)) {
            Character* character = (Character*)destination;
            if (!(character->movementFlags & 0x400) || !character->dispatch->getVehicle(character)) {
                destinationRadiusSq = 7225;
            } else {
                if (!seat) {
                    LevelObject* vehicle = destination->dispatch->getVehicle(destination);
                    if (GameObjectManager::isMoto(vehicle) || GameObjectManager::isBoat(vehicle))
                        seat = vehicle->dispatch->getFreeSeat(vehicle, this);
                    else
                        seat = 1;
                }
                destination = destination->dispatch->getVehicle(destination);
                destinationRadiusSq = 900;
            }
        } else if (GameObjectManager::isVehicle(destination)) {
            destinationRadiusSq = 900;
        } else if (!isDriving()) {
            destinationRadiusSq = 225;
        } else {
            destinationRadiusSq = 62500;
        }
    } else {
        hasDestination = false;
    }
    destinationReached = false;
}
