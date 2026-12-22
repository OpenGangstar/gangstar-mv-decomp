// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};
}
}

class Character;
class Path;

class LevelObject;
struct LevelObjectDispatch {
    void* unknown0[23];
    glitch::core::vector3d<float> (*GetPosition)(const LevelObject*); // +92
};
class LevelObject {
public:
    const LevelObjectDispatch* dispatch;
};

class Transformation {
public:
    glitch::core::vector3d<float> GetPosition() const;
};

class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;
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

struct CharacterDispatch {
    void* unknown0[23];
    glitch::core::vector3d<float> (*GetPosition)(const Character*); // +92
    void* unknown96[43];
    LevelObject* (*getVehicle)(const Character*); // +268
    void* unknown272[30];
    void (*setAnimation)(Character*, int animation, float speed, bool, int, int, bool); // +392
};

class Character {
public:
    bool wantToMeleeHit() const;
    void startBurst();
    bool isThrowingDriver() const;
    bool isGoingBehindCover() const;
    bool isDown() const;
    void fall();
    void land();
    bool isDriving() const;
    void setFollowPath(const Path* path, bool loop, int waypoint);
    glitch::core::vector3d<float> getGuardZoneCenter() const;

private:
    static unsigned int currentTime()
    {
        MiamiTimer* timer = Application::GetInstance()->device->timer;
        return timer->dispatch->getTime(timer);
    }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x2c - 0x4];
    CharacterAnimator animator;                   // +44
    unsigned char unknown45[0x434 - 0x2d];
    int meleeTarget;                              // +1076
    int meleeAnimation;                           // +1080
    unsigned char unknown1084[0x584 - 0x43c];
    unsigned int movementFlags;                   // +1412
    unsigned char unknown1416[0x5e0 - 0x588];
    union {
        const Path* followPath;                   // +1504
        LevelObject* guardObject;
    };
    bool followLoop;                              // +1508
    unsigned char unknown1509[3];
    int followWaypoint;                           // +1512
    int followDirection;                          // +1516
    Transformation guardZone;                     // +1520
    unsigned char unknown1521[0x690 - 0x5f1];
    unsigned int burstStartTime;                  // +1680
};

bool Character::wantToMeleeHit() const
{
    if (meleeAnimation != -1)
        return true;
    return meleeTarget > 0;
}

void Character::startBurst()
{
    burstStartTime = currentTime();
}

bool Character::isThrowingDriver() const
{
    return animator.isCurrentMainAnimation(160) || animator.isCurrentMainAnimation(161);
}

bool Character::isGoingBehindCover() const
{
    return animator.isCurrentMainAnimation(128) || animator.isCurrentMainAnimation(129);
}

bool Character::isDown() const
{
    return animator.isCurrentMainAnimation(-1) || animator.isCurrentMainAnimation(73);
}

void Character::fall()
{
    dispatch->setAnimation(this, 77, 1.0f, false, 6, 125, false);
}

void Character::land()
{
    dispatch->setAnimation(this, 94, 1.0f, false, 6, 125, false);
}

bool Character::isDriving() const
{
    return (movementFlags & 0x400) && dispatch->getVehicle(this);
}

void Character::setFollowPath(const Path* path, bool loop, int waypoint)
{
    followPath = path;
    followLoop = loop;
    followWaypoint = waypoint;
    followDirection = -1;
}

glitch::core::vector3d<float> Character::getGuardZoneCenter() const
{
    if (guardObject)
        return dispatch->GetPosition(this);
    return guardZone.GetPosition();
}
