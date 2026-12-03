// Miami reconstruction based on the matched WCH Character.cpp:820 at
// 69988911f45f44aa0abe5305ed57be7161e1d984.
// Reference notice: src/game/world/WCH-LICENSE.txt.
// These partial views describe the consumed ARM ABI and storage prefixes.

namespace glitch { namespace scene { class ISceneNode; } }
namespace Data {
struct AnimationSet {
    const void* dispatch;
    int animationIds[171];
};
}

class AnimationManager {
public:
    class Clip;

    static AnimationManager* getInstance();
    void switchAnimation(Data::AnimationSet& destination, int destinationId,
                         const Data::AnimationSet& source, int sourceId) const;
};

class Character;
class Vehicle;
typedef bool (*DoorAnimationCallback)(Character*, AnimationManager::Clip);

struct VehicleDoorDispatch {
    unsigned int unobservedSlots[95];
    bool (*isDoorOpened)(const Vehicle*, bool); // byte 380
};

struct CharacterDoorDispatch {
    unsigned int unobservedSlots[98];
    // The native result is ignored here. Its source type is provisional.
    unsigned int (*setAnimation2)(Character*, int, float, bool, int, int, DoorAnimationCallback);
};

class Vehicle {
public:
    int getLeftCloseDoorFromInsideAnimation();
    int getRightCloseDoorFromInsideAnimation();
    void closeDoor(bool left);

    const VehicleDoorDispatch* dispatch;
    unsigned char unobserved4[340];
    glitch::scene::ISceneNode* doorParentNode; // byte 344
};

class Character {
public:
    void closeVehicleDoorFromInside(bool left);

private:
    void reparentNodeAndInheritOrientation(glitch::scene::ISceneNode* parent,
                                          glitch::scene::ISceneNode* child);

    const CharacterDoorDispatch* dispatch;
    unsigned char unobserved4[12];
    glitch::scene::ISceneNode* sceneNode; // byte 16
    unsigned char unobserved20[24];
    Data::AnimationSet animationSet; // byte 44, at the start of CharacterAnimator
    unsigned char unobserved732[636];
    Vehicle* vehicle; // byte 1368
    unsigned char unobserved1372[276];
    int doorIndex; // byte 1648, passed to Vehicle::isLeftDoor(int) by the script caller
};

void Character::closeVehicleDoorFromInside(bool left)
{
    if (!vehicle)
        return;

    glitch::scene::ISceneNode* parent = vehicle->doorParentNode;
    if (parent)
        reparentNodeAndInheritOrientation(parent, sceneNode);

    int sourceAnimation;
    if (left) {
        doorIndex = 1;
        sourceAnimation = vehicle->getLeftCloseDoorFromInsideAnimation();
    } else {
        doorIndex = 2;
        sourceAnimation = vehicle->getRightCloseDoorFromInsideAnimation();
    }

    if (!vehicle->dispatch->isDoorOpened(vehicle, left))
        return;

    const int closeDoorAnimation = 142;
    AnimationManager::getInstance()->switchAnimation(animationSet, closeDoorAnimation,
                                                      animationSet, sourceAnimation);
    dispatch->setAnimation2(this, closeDoorAnimation, 1.0f, false, 0, 0, 0);
    vehicle->closeDoor(left);
}
