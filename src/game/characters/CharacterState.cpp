// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot and field names are provisional.

class Vehicle {
public:
    bool isStopped() const;
};

class Weapon {
public:
    int getWeaponType() const;
};

class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;
};

class AnimatorTreeSelector {
public:
    void setBlend2Weights(int blender, float first, float second);
};

namespace Data { class AnimationSet; }

class AnimationManager {
public:
    static AnimationManager* getInstance();
    int getAnimation(const Data::AnimationSet& set, int animation) const;
};

class PhysicAttributes {
public:
    unsigned char unknown0[8];
    float groundHeight; // +8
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

class Character;
struct CharacterDispatch {
    void* unknown0[67];
    Vehicle* (*getVehicle)(const Character*); // +268
    bool (*isAiming)(const Character*); // +272
    void* unknown276[10];
    Weapon* (*getWeapon)(const Character*); // +316
};

class Character {
public:
    bool isInDeepWater() const;
    bool canClimb();
    bool isStopped() const;
    bool isInAVehicle() const;
    void onAttacked();
    float calculateScale(float height);
    bool isBehindCover() const;
    void lean(float first, float second);
    bool isLocked() const;

    bool isInWater() const;
    bool hasReachedDestination() const;
    int shout(int id);

private:
    static unsigned int currentTime()
    {
        MiamiTimer* timer = Application::GetInstance()->device->timer;
        return timer->dispatch->getTime(timer);
    }
    Vehicle* getVehicle() const { return dispatch->getVehicle(this); }
    const Data::AnimationSet& animationSet() const
    {
        return *reinterpret_cast<const Data::AnimationSet*>(&animator);
    }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x18 - 0x4];
    PhysicAttributes* physics;              // +24
    unsigned char unknown28[0x2c - 0x1c];
    CharacterAnimator animator;             // +44
    unsigned char unknown45[0x300 - 0x2d];
    AnimatorTreeSelector* treeSelector;     // +768
    unsigned char unknown772[0x450 - 0x304];
    bool followingDestination;              // +1104
    unsigned char unknown1105[0x54c - 0x451];
    float waterLevel;                       // +1356
    unsigned char unknown1360[0x584 - 0x550];
    unsigned int movementFlags;             // +1412
    unsigned char unknown1416[0x64c - 0x588];
    int bumpTarget;                         // +1612
    unsigned char unknown1616[0x675 - 0x650];
    bool lockOnWeapon;                      // +1653
    bool lockOn;                            // +1654
    unsigned char unknown1655[0x698 - 0x677];
    unsigned int lastClimbTime;             // +1688
    unsigned char unknown1692[0x6a0 - 0x69c];
    unsigned int lastAttackedTime;          // +1696
};

bool Character::isInDeepWater() const
{
    bool deep = false;
    if (isInWater() && waterLevel < physics->groundHeight - 140.0f)
        deep = true;
    return deep;
}

bool Character::canClimb()
{
    MiamiTimer* timer = Application::GetInstance()->device->timer;
    unsigned int now = timer->dispatch->getTime(timer);
    if (now <= lastClimbTime + 300)
        return now >= lastClimbTime + 150;
    lastClimbTime = now;
    return false;
}

bool Character::isStopped() const
{
    if (followingDestination)
        return hasReachedDestination();
    if (getVehicle())
        return getVehicle()->isStopped();
    return animator.isCurrentMainAnimation(83);
}

bool Character::isInAVehicle() const
{
    if ((movementFlags & 0x400) && getVehicle())
        return true;
    return (movementFlags & 0x2000000) && getVehicle();
}

void Character::onAttacked()
{
    MiamiTimer* timer = Application::GetInstance()->device->timer;
    unsigned int now = timer->dispatch->getTime(timer);
    if (now >= lastAttackedTime + 10000 && shout(6))
        lastAttackedTime = now;
}

float Character::calculateScale(float height)
{
    if (height > 0.5f)
        return height * 0.24999994f + 0.75000006f;
    return height * 2.2f + 0.3f;
}

bool Character::isBehindCover() const
{
    return animator.isCurrentMainAnimation(86) || animator.isCurrentMainAnimation(166)
        || animator.isCurrentMainAnimation(168) || animator.isCurrentMainAnimation(84)
        || animator.isCurrentMainAnimation(121);
}

void Character::lean(float first, float second)
{
    if (animator.isCurrentMainAnimation(2) || bumpTarget)
        return;
    int animation = AnimationManager::getInstance()->getAnimation(animationSet(), 156);
    treeSelector->setBlend2Weights(animation, first, second);
}

bool Character::isLocked() const
{
    if ((lockOnWeapon && dispatch->getWeapon(this)->getWeaponType() != 1) || lockOn)
        return !dispatch->isAiming(this);
    return false;
}
