// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: Player's primary base is at +0 and the Character
// base at +4; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    vector3d& normalize();

    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class LevelObject;
struct LevelObjectDispatch {
    void* unknown0[23];
    vector3df (*getPosition)(LevelObject*); // +92
};
class LevelObject {
public:
    const LevelObjectDispatch* dispatch;
};

class Lock {
public:
    static Lock* getInstance();
    void setTarget(LevelObject* target);
};

class CharacterAnimator {
public:
    bool isCurrentSubAnimation(int animation) const;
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
    void* unknown0[23];
    vector3df (*getPosition)(Character*); // +92
    void* unknown96[2];
    vector3df (*getForward)(Character*); // +104
};

class Character {
public:
    bool isCurrentPlayer() const;
    void removeSubAnimation(int blend);
    void drawWeapon();
    vector3df getPosition() { return characterDispatch->getPosition(this); }
    vector3df getForward() { return characterDispatch->getForward(this); }

    const CharacterDispatch* characterDispatch;
    unsigned char unknown4[0x2c - 0x4];
    CharacterAnimator animator; // Character +44
};

class Player;
struct PlayerDispatch {
    void* unknown0[34];
    bool (*isLockedOn)(Player*); // +136
};

class PlayerPrimary {
protected:
    const PlayerDispatch* dispatch;
};

class Player : public PlayerPrimary, public Character {
public:
    bool isFacingTarget();
    void delockTarget();

    LevelObject* _GetTarget();

private:
    unsigned char unknown52[0x650 - 0x34];
    LevelObject* target;            // +0x650
    unsigned char unknown1620[0x678 - 0x654];
    bool canLock;                   // +0x678
    bool locking;                   // +0x679
    bool locked;                    // +0x67a
    unsigned char unknown1659[0x688 - 0x67b];
    unsigned int lockTime;          // +0x688
    unsigned char unknown1676[0x698 - 0x68c];
    unsigned int delockTime;        // +0x698
};

bool Player::isFacingTarget()
{
    LevelObject* object = _GetTarget();
    vector3df direction = object->dispatch->getPosition(object) - getPosition();
    direction.Z = 0.0f;
    direction.normalize();
    vector3df forward = getForward();
    forward.Z = 0.0f;
    forward.normalize();
    return forward.dotProduct(direction) > 0.9f;
}

void Player::delockTarget()
{
    if (locking) {
        MiamiTimer* timer = Application::GetInstance()->device->timer;
        unsigned int now = timer->dispatch->getTime(timer);
        delockTime = now;
        lockTime = now;
        if (dispatch->isLockedOn(this)) {
            lockTime = 0;
        } else {
            if (!animator.isCurrentSubAnimation(121))
                removeSubAnimation(125);
            drawWeapon();
            MiamiTimer* clock = Application::GetInstance()->device->timer;
            lockTime = clock->dispatch->getTime(clock);
        }
    }
    locked = false;
    locking = false;
    if (isCurrentPlayer())
        Lock::getInstance()->setTarget(0);
    target = 0;
    if (!lockTime)
        canLock = true;
}
