// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/Character.cpp:192. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views only. Miami offsets, the setDestination flag
// stores, disable()'s reparentToWorld call and goToIdle's animator test
// follow the Miami retail assembly.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;

    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
};
} }

class Character;
class LevelObject;

// Miami Character vtable slots used here.
struct CharacterDispatch {
    void* unknown0[45];
    void (*clean)(Character*); // +180
    void* unknown184[52];
    void (*setAnimation)(Character*, int animation, float speed, bool, int, int, bool); // +392
};

class LevelObject {
public:
    bool isEnabled() const;
    void disable();

    const CharacterDispatch* dispatch;
};

class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;
};

class Character : public LevelObject {
public:
    void setCameraOffset(const glitch::core::vector3d<float>& offset);
    void setTurnDirection(glitch::core::vector3d<float> direction);
    void setDestination(const glitch::core::vector3d<float>& point, int limit);
    void turnTowardTarget(float step);
    void turnTowardTarget(LevelObject* target, float step);
    bool isFacingTarget(LevelObject* target) const;
    void disable();
    void goToIdle();
    bool isInAVehicle() const;
    void reparentToWorld();

private:
    unsigned char unknown4[0x2c - 0x4];
    CharacterAnimator animator;                     // +44
    unsigned char unknown45[0x450 - 0x2d];
    bool destinationPending;                        // +1104
    unsigned char unknown1105[0x508 - 0x451];
    glitch::core::vector3d<float> cameraOffset;     // +1288
    glitch::core::vector3d<float> destination;      // +1300
    unsigned char unknown1312[0x53c - 0x520];
    int destinationLimitSquared;                    // +1340
    unsigned char unknown1344[0x648 - 0x540];
    bool destinationReached;                        // +1608
    unsigned char unknown1609[0x64c - 0x649];
    LevelObject* target;                            // +1612
    unsigned char unknown1616[0x654 - 0x650];
    glitch::core::vector3d<float> turnDirection;    // +1620
};

void __attribute__((weak)) Character::setCameraOffset(const glitch::core::vector3d<float>& offset)
{
    cameraOffset = offset;
}

void Character::setTurnDirection(glitch::core::vector3d<float> direction)
{
    turnDirection = direction;
}

void Character::setDestination(const glitch::core::vector3d<float>& point, int limit)
{
    destinationPending = true;
    destination = point;
    destinationLimitSquared = limit * limit;
    destinationReached = false;
}

void Character::turnTowardTarget(float step)
{
    if (!target || isFacingTarget(target))
        return;
    turnTowardTarget(target, step);
}

void Character::disable()
{
    if (isEnabled()) {
        reparentToWorld();
        LevelObject::disable();
        dispatch->clean(this);
    }
}

void Character::goToIdle()
{
    if (isInAVehicle())
        return;
    if (!animator.isCurrentMainAnimation(83))
        dispatch->setAnimation(this, 83, 1.0f, false, 6, 125, false);
}
