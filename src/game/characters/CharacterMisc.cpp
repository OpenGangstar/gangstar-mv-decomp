// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};
class quaternion {
public:
    float X, Y, Z, W;
};
}
namespace scene { class ISceneNode; }
}

class Transformation {
public:
    void SetPosition(const glitch::core::vector3d<float>& position);
    void SetRotation(const glitch::core::quaternion& rotation);
};

class Path {
public:
    bool getWaypoint(int index, glitch::core::vector3d<float>& position) const;

    unsigned char unknown0[0x68];
    struct Waypoint { float x, y, z; };
    Waypoint* waypointsBegin; // +104
    Waypoint* waypointsEnd;   // +108

    int waypointCount() const { return waypointsEnd - waypointsBegin; }
};

class LevelObject;
struct LevelObjectDispatch {
    void* unknown0[67];
    LevelObject* (*getVehicle)(LevelObject*); // +268
};
class LevelObject {
public:
    const LevelObjectDispatch* dispatch;
};

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
};

class Weapon {
public:
    int getRange() const;
};

class Character;
struct CharacterDispatch {
    void* unknown0[79];
    Weapon* (*getWeapon)(Character*); // +316
};

class AnimatorTreeSelector {
public:
    void setBlend2Weights(int blender, float first, float second);
};

struct AnimationDescriptor {
    int unknown0;
    int blender; // +4
};

namespace Data { class AnimationSet; }

class AnimationManager {
public:
    static AnimationManager* getInstance();
    static AnimationDescriptor* getAnimationDescriptor(int animation);
    int getAnimation(const Data::AnimationSet& set, int animation) const;
};

class Character {
public:
    void setGuardZone(glitch::core::vector3d<float> position, glitch::core::quaternion rotation);
    bool lastWaypoint(glitch::core::vector3d<float>& position);
    void aiSetVehicle(LevelObject* vehicle);
    float getMinSweetSpotWeaponRange();
    float getMaxSweetSpotWeaponRange();
    void lean(int animation, float first, float second);

private:
    Weapon* getWeapon() { return dispatch->getWeapon(this); }
    const Data::AnimationSet& animationSet() const
    {
        return *reinterpret_cast<const Data::AnimationSet*>(unknown44);
    }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x2c - 0x4];
    unsigned char unknown44[0x300 - 0x2c];  // +44: animation set
    AnimatorTreeSelector* treeSelector;     // +768
    unsigned char unknown772[0x4dc - 0x304];
    LevelObject* aiVehicle;                 // +1244
    unsigned char unknown1248[0x5e0 - 0x4e0];
    const Path* followPath;                 // +1504
    unsigned char unknown1508[0x5f0 - 0x5e4];
    Transformation guardZone;               // +1520
    unsigned char unknown1521[0x6d0 - 0x5f1];
    float minSweetSpot;                     // +1744
    float maxSweetSpot;                     // +1748
};

void Character::setGuardZone(glitch::core::vector3d<float> position, glitch::core::quaternion rotation)
{
    guardZone.SetPosition(position);
    guardZone.SetRotation(rotation);
}

bool Character::lastWaypoint(glitch::core::vector3d<float>& position)
{
    if (followPath)
        return followPath->getWaypoint(followPath->waypointCount() - 1, position);
    return false;
}

void Character::aiSetVehicle(LevelObject* vehicle)
{
    if (vehicle && GameObjectManager::isCharacter(vehicle))
        aiVehicle = vehicle->dispatch->getVehicle(vehicle);
    else
        aiVehicle = vehicle;
}

float Character::getMinSweetSpotWeaponRange()
{
    if (getWeapon())
        return getWeapon()->getRange() * minSweetSpot;
    return 0.0f;
}

float Character::getMaxSweetSpotWeaponRange()
{
    if (getWeapon())
        return getWeapon()->getRange() * maxSweetSpot;
    return 0.0f;
}

void Character::lean(int animation, float first, float second)
{
    int id = AnimationManager::getInstance()->getAnimation(animationSet(), animation);
    treeSelector->setBlend2Weights(
        AnimationManager::getInstance()->getAnimationDescriptor(id)->blender, first, second);
}

struct PlaneGround {
    unsigned char unknown0[0xa4];
    float normalX;  // +164
    float normalY;  // +168
    float normalZ;  // +172
    unsigned char unknown176[0xd0 - 0xb0];
};

class PhysicAttributes {
public:
    void ClearBroadPhasePairs();

private:
    unsigned char unknown0[0x30];
    PlaneGround* planes;   // +48
    int planeCount;        // +52
};

void PhysicAttributes::ClearBroadPhasePairs()
{
    for (int i = 0; i < planeCount; ++i) {
        PlaneGround& plane = planes[i];
        plane.normalX = 0.0f;
        plane.normalY = 0.0f;
        plane.normalZ = 0.0f;
    }
}

struct ControlDispatch {
    void* unknown0[4];
    void (*apply)(void*, glitch::scene::ISceneNode*, int); // +16
};
struct Control {
    const ControlDispatch* dispatch;
};
struct TreeNodeDispatch {
    void* unknown0[2];
    Control* (*getControl)(void*); // +8
};
struct TreeNode {
    const TreeNodeDispatch* dispatch;
};
struct AnimatorTree {
    const void* vtable;
    TreeNode* nodes[6]; // +4
    int current;        // +28
};

class CharacterAnimator {
public:
    void animate(glitch::scene::ISceneNode* node);

private:
    unsigned char unknown0[0x2d4];
    AnimatorTree* tree;   // +724
    unsigned char unknown728[0x378 - 0x2d8];
    int motionTime;       // +888
};

void CharacterAnimator::animate(glitch::scene::ISceneNode* node)
{
    TreeNode* current = tree->nodes[tree->current];
    Control* control = current->dispatch->getControl(current);
    control->dispatch->apply(control, node, motionTime);
}
