// Algorithm lead: WCH Character.cpp:779, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984.
// Reference notice: src/game/world/WCH-LICENSE.txt.
// Isolated consumed ABI views; no complete class, original TU or ODR claim.
class Character;
class AnimationManager { public: class Clip; };
// Only null is passed. Callback execution ABI and ignored scalar returns
// remain provisional; the table declarations do not instantiate a vtable.
typedef bool (*OpenDoorAnimationCallback)(Character*, AnimationManager::Clip);

struct CharacterOpenDoorDispatch {
    unsigned int unobserved0[62];
    void (*setWeapon)(Character*, int); // slot248; result ignored
    unsigned int unobserved252[35];
    unsigned int (*setAnimation2)(Character*, int, float, bool, int, int,
                                  OpenDoorAnimationCallback); // slot392
};

class Vehicle {
public:
    void immobilize();
    bool isDoorClosed(bool left) const;
    void openDoor(bool left);
};

class Character {
public:
    void openVehicleDoor(bool left);
    bool isPlayer() const;
    void changeWeapon(int weapon);

private:
    // Offsets are relative to the incoming Character subobject. Player's
    // Character subobject is at Player+4, with its own measured address point.
    const CharacterOpenDoorDispatch* dispatch;
    unsigned char unobserved4[1364];
    Vehicle* vehicle; //1368; loaded again after observable calls
};

void Character::openVehicleDoor(bool left)
{
    if (!vehicle)
        return;

    // Miami's actual player/nonplayer weapon calls precede immobilization.
    // WCH's driver/control-manager locking and positioning are not transferred.
    if (isPlayer())
        dispatch->setWeapon(this, 1);
    else
        changeWeapon(1);

    vehicle->immobilize();
    if (left) {
        if (vehicle->isDoorClosed(true)) {
            // Numeric animation IDs and options are observed, not recovered enums.
            dispatch->setAnimation2(this, 31, 1.0f, false, 6, 125, 0);
            vehicle->openDoor(true);
        }
    } else if (vehicle->isDoorClosed(false)) {
        dispatch->setAnimation2(this, 32, 1.0f, false, 6, 125, 0);
        vehicle->openDoor(false);
    }
}
