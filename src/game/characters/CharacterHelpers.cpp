// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}

    T X, Y, Z;
};
}
namespace scene {
class ITimelineController;

struct ISceneNodeAnimatorDispatch {
    void* unknown0[17];
    ITimelineController* (*getTimelineController)(void*); // +68
};
struct ISceneNodeAnimator {
    const ISceneNodeAnimatorDispatch* dispatch;
};

struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* prev;
    ISceneNodeAnimator* value;
};
struct AnimatorList {
    AnimatorListNode* first;
};

class ISceneNode {
public:
    const AnimatorList& getAnimators() const;
    ISceneNode* getSceneNodeFromUID(const char* uid);
};
}
}

void particlesFXCallback(glitch::scene::ITimelineController* controller, void* userData);

class Character;
class Vehicle;

struct BoundingDispatch {
    void* unknown0[13];
    const void* (*getBoundingBox)(void*); // +52
};
struct BoundingSource {
    const BoundingDispatch* dispatch;
};

struct VehicleDispatch {
    void* unknown0[35];
    float (*getSpeed)(Vehicle*); // +140
    void* unknown144[32];
    void (*turn)(Vehicle*, bool, float); // +272
};
class Vehicle {
public:
    const VehicleDispatch* dispatch;
    unsigned char unknown4[0x1c - 0x4];
    int unknown28;            // +28
    unsigned char unknown32[0x114 - 0x20];
    Character* tagger;        // +276
};

struct PropHolderDispatch {
    void* unknown0[23];
    void (*detach)(void*, glitch::scene::ISceneNode*); // +92
};
struct PropHolder {
    const PropHolderDispatch* dispatch;
};
struct AttachedProp {
    PropHolder* holder;   // +0
    int unknown4;
    const char* nodeUID;  // +8
};

class Weapon {
public:
    void stopShootSound();
};

struct CharacterDispatch {
    void* unknown0[11];
    void (*attachTo)(Character*, Vehicle*); // +44
    void* unknown48[26];
    BoundingSource* (*getBoundingSource)(Character*); // +152
    void* unknown156[14];
    void (*setState)(Character*, int); // +212
    void* unknown216[3];
    void (*stopFor)(Character*, float); // +228
    void* unknown232[9];
    Vehicle* (*getVehicle)(const Character*); // +268
    void* unknown272[11];
    Weapon* (*getWeapon)(Character*); // +316
    void* unknown320[17];
    void (*setAnimation)(Character*, int animation, float speed, bool, int, int, bool); // +388
};

struct TimerDispatch {
    void* unknown0[4];
    unsigned int (*getTime)(void*); // +16
};
struct MiamiTimer {
    const TimerDispatch* dispatch;
};
struct MiamiDevice {
    unsigned char unknown0[0x20];
    MiamiTimer* timer; // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    MiamiDevice* device; // +0x179bc
};

class Character {
public:
    bool isCovered() const;
    void stopForObject();
    const void* getBoundingBox();
    void setNextAnimation(int animation, int, bool, int);
    static void stopParticlesFX(glitch::scene::ISceneNode* node);
    void initDriving(Vehicle* value);
    void turn(bool left, float amount);
    void removeMainAnimation(int blend);
    void removeSubAnimation(int blend);
    void setTaggedVehicle(Vehicle* value);
    void detachProp();
    glitch::core::vector3d<float> getCoverFacing() const;
    bool hasAttacked(unsigned int within);
    void stopShooting();
    float getSpeed() const;

    bool isInAVehicle() const;

private:
    static unsigned int currentTime()
    {
        MiamiTimer* timer = Application::GetInstance()->device->timer;
        return timer->dispatch->getTime(timer);
    }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x10 - 0x4];
    glitch::scene::ISceneNode* sceneNode;         // +16
    unsigned char unknown20[0x3f4 - 0x14];
    glitch::core::vector3d<float> coverNormal;    // +1012
    unsigned char unknown1024[0x444 - 0x400];
    bool shootingStopped;                         // +1092
    unsigned char unknown1093[0x44c - 0x445];
    float filteredSpeed;                          // +1100
    unsigned char unknown1104[0x470 - 0x450];
    float turnAmount;                             // +1136
    bool turnLeft;                                // +1140
    unsigned char unknown1141[0x484 - 0x475];
    int coverState;                               // +1156
    unsigned char unknown1160[0x4e0 - 0x488];
    Vehicle* lastVehicle;                         // +1248
    Vehicle* taggedVehicle;                       // +1252
    unsigned char unknown1256[0x558 - 0x4e8];
    Vehicle* vehicle;                             // +1368
    unsigned char unknown1372[0x584 - 0x55c];
    unsigned int movementFlags;                   // +1412
    unsigned char unknown1416[0x5d0 - 0x588];
    AttachedProp* prop;                           // +1488
    unsigned char unknown1492[0x688 - 0x5d4];
    unsigned int lastAttackTime;                  // +1672
    unsigned char unknown1676[0x6e0 - 0x68c];
    int nextAnimation;                            // +1760
};

bool Character::isCovered() const
{
    return coverState == 2;
}

void Character::stopForObject()
{
    dispatch->stopFor(this, 1.0f);
}

const void* Character::getBoundingBox()
{
    BoundingSource* source = dispatch->getBoundingSource(this);
    return source->dispatch->getBoundingBox(source);
}

void Character::setNextAnimation(int animation, int, bool, int)
{
    if (!(movementFlags & 0x800))
        nextAnimation = animation;
}

void Character::stopParticlesFX(glitch::scene::ISceneNode* node)
{
    if (node) {
        glitch::scene::ISceneNodeAnimator* animator = node->getAnimators().first->value;
        particlesFXCallback(animator->dispatch->getTimelineController(animator), node);
    }
}

void Character::initDriving(Vehicle* value)
{
    if (value->unknown28)
        lastVehicle = value;
    dispatch->attachTo(this, value);
    dispatch->setState(this, 2);
}

void Character::turn(bool left, float amount)
{
    turnLeft = left;
    turnAmount = amount;
    if (vehicle)
        vehicle->dispatch->turn(vehicle, left, amount);
}

void Character::setTaggedVehicle(Vehicle* value)
{
    if (taggedVehicle)
        taggedVehicle->tagger = 0;
    taggedVehicle = value;
    if (value)
        value->tagger = this;
}

void Character::detachProp()
{
    if (prop) {
        glitch::scene::ISceneNode* node = sceneNode->getSceneNodeFromUID(prop->nodeUID);
        prop->holder->dispatch->detach(prop->holder, node);
        prop = 0;
    }
}

glitch::core::vector3d<float> Character::getCoverFacing() const
{
    glitch::core::vector3d<float> facing;
    facing.X = -coverNormal.X;
    facing.Y = -coverNormal.Y;
    facing.Z = coverNormal.Z;
    return facing;
}

bool Character::hasAttacked(unsigned int within)
{
    return currentTime() - lastAttackTime <= within;
}

void Character::stopShooting()
{
    if (dispatch->getWeapon(this))
        dispatch->getWeapon(this)->stopShootSound();
    shootingStopped = true;
}

float Character::getSpeed() const
{
    if (isInAVehicle()) {
        Vehicle* current = dispatch->getVehicle(this);
        return current->dispatch->getSpeed(current);
    }
    return filteredSpeed;
}
