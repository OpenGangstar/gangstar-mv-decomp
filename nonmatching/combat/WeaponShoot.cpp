// Weapon::shoot: fire the weapon for a character, per weapon type.
// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI view only; slot and field names are provisional.

namespace glitch {
namespace core {
template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d& normalize();

    T X;
    T Y;
    T Z;
};

template <typename T>
class position2d {
public:
    position2d() : X(0), Y(0) {}
    position2d(const position2d& other) : X(other.X), Y(other.Y) {}

    T X;
    T Y;
};

template <typename T>
class line3d {
public:
    vector3d<T> start;
    vector3d<T> end;
};
}
}

typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::position2d<int> position2di;

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();

class ICameraSceneNode;

class ISceneCollisionManager {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3) UNOBSERVED_SLOT(4)
    virtual glitch::core::line3d<float> getRayFromScreenCoordinates(position2di position,
        ICameraSceneNode* camera);  // +20
};

class ITimer {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    virtual unsigned int getRealTime() const;  // +16
};

class LevelObject {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3) UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5)
    UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7) UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15) UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17)
    UNOBSERVED_SLOT(18) UNOBSERVED_SLOT(19) UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21) UNOBSERVED_SLOT(22)
    virtual vector3df GetPosition() const;     // +92
    UNOBSERVED_SLOT(24) UNOBSERVED_SLOT(25)
    virtual vector3df GetFront() const;        // +104
};

class Character : public LevelObject {
public:
    UNOBSERVED_SLOT(27) UNOBSERVED_SLOT(28) UNOBSERVED_SLOT(29) UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31) UNOBSERVED_SLOT(32) UNOBSERVED_SLOT(33) UNOBSERVED_SLOT(34) UNOBSERVED_SLOT(35) UNOBSERVED_SLOT(36) UNOBSERVED_SLOT(37) UNOBSERVED_SLOT(38) UNOBSERVED_SLOT(39) UNOBSERVED_SLOT(40) UNOBSERVED_SLOT(41) UNOBSERVED_SLOT(42) UNOBSERVED_SLOT(43) UNOBSERVED_SLOT(44) UNOBSERVED_SLOT(45) UNOBSERVED_SLOT(46) UNOBSERVED_SLOT(47) UNOBSERVED_SLOT(48) UNOBSERVED_SLOT(49) UNOBSERVED_SLOT(50) UNOBSERVED_SLOT(51) UNOBSERVED_SLOT(52) UNOBSERVED_SLOT(53) UNOBSERVED_SLOT(54) UNOBSERVED_SLOT(55) UNOBSERVED_SLOT(56) UNOBSERVED_SLOT(57) UNOBSERVED_SLOT(58) UNOBSERVED_SLOT(59) UNOBSERVED_SLOT(60) UNOBSERVED_SLOT(61) UNOBSERVED_SLOT(62) UNOBSERVED_SLOT(63) UNOBSERVED_SLOT(64) UNOBSERVED_SLOT(65) UNOBSERVED_SLOT(66) UNOBSERVED_SLOT(67) UNOBSERVED_SLOT(68) UNOBSERVED_SLOT(69) UNOBSERVED_SLOT(70) UNOBSERVED_SLOT(71) UNOBSERVED_SLOT(72) UNOBSERVED_SLOT(73) UNOBSERVED_SLOT(74) UNOBSERVED_SLOT(75) UNOBSERVED_SLOT(76) UNOBSERVED_SLOT(77) UNOBSERVED_SLOT(78) UNOBSERVED_SLOT(79) UNOBSERVED_SLOT(80) UNOBSERVED_SLOT(81) UNOBSERVED_SLOT(82) UNOBSERVED_SLOT(83) UNOBSERVED_SLOT(84) UNOBSERVED_SLOT(85) UNOBSERVED_SLOT(86) UNOBSERVED_SLOT(87) UNOBSERVED_SLOT(88) UNOBSERVED_SLOT(89) UNOBSERVED_SLOT(90) UNOBSERVED_SLOT(91) UNOBSERVED_SLOT(92)
    virtual bool isInSnipingHUD();             // +372

    bool isPlayer() const;
    bool isCurrentPlayer() const;

    unsigned char unknown4[0x6c4 - 4];
    float reactionTime;                 // +0x6c4
};

#undef UNOBSERVED_SLOT

namespace glitch {
namespace scene {
class ISceneNode;
class ITimelineController;
}
}

class Weapon : public LevelObject {
public:
    bool shoot(Character* shooter, bool aimed);
    bool shoot(Character* shooter, vector3df position, vector3df direction, bool aimed);
    bool isReady(float reaction);
    int getClip() const;
    void playDrySound(Character* shooter);
    void photo(Character* shooter);
    void drawMuzzleFlash(glitch::scene::ISceneNode* muzzle, glitch::scene::ITimelineController* timeline);
    vector3df getSecondWeaponPosition() const;
    vector3df getSecondWeaponFront() const;

private:
    unsigned char unknown4[56 - 4];
    int weaponType;                     // +56
    unsigned char unknown60[100 - 60];
    unsigned int flags;                 // +100
    unsigned int lastDryShot;           // +104
    unsigned char unknown108[116 - 108];
    unsigned int shootDelay;            // +116
    unsigned int lastShot;              // +120
    unsigned char unknown124[140 - 124];
    glitch::scene::ISceneNode* muzzle;  // +140
    glitch::scene::ITimelineController* timeline;  // +144
    unsigned char unknown148[4];
    glitch::scene::ISceneNode* secondMuzzle;       // +152
    glitch::scene::ITimelineController* secondTimeline;  // +156
    unsigned char unknown160[3];
    bool dryPending;                    // +163
};

struct DeviceSceneManager {
    unsigned char unknown0[44];
    ISceneCollisionManager* collisionManager;  // +44
};

struct DeviceContext {
    unsigned char unknown0[28];
    DeviceSceneManager* sceneManager;   // +28
    ITimer* timer;                      // +32
};

class Application {
public:
    static Application* GetInstance();
    void getScreenCenter(position2di& center) const;

    unsigned char unknown0[0x179bc];
    DeviceContext* device;              // +0x179bc
};

class CameraManager {
public:
    static ICameraSceneNode* getInstance();
};

struct PhotoState {
    unsigned char unknown0[88];
    bool shotTaken;                     // +88
};

class CHudManager {
public:
    unsigned char unknown0[132];
    PhotoState* photo;                  // +132

    static CHudManager* s_hudManager;
};

#define REAL_TIME() (Application::GetInstance()->device->timer->getRealTime())

bool Weapon::shoot(Character* shooter, bool aimed)
{
    if (!isReady(shooter->reactionTime))
        return false;

    if (getClip() <= 0 && shooter->isPlayer()) {
        lastDryShot = REAL_TIME();
        goto dry;
    }

    if (weaponType == 5 && (flags & 2)) {
        drawMuzzleFlash(secondMuzzle, secondTimeline);
        flags &= ~2u;
        shoot(shooter, getSecondWeaponPosition(), getSecondWeaponFront(), false);
    } else if (weaponType == 8) {
        drawMuzzleFlash(muzzle, timeline);
        shoot(shooter, GetPosition(), GetFront(), false);
        drawMuzzleFlash(secondMuzzle, secondTimeline);
        shoot(shooter, getSecondWeaponPosition(), getSecondWeaponFront(), false);
    } else if (weaponType == 11) {
        drawMuzzleFlash(muzzle, timeline);
        shoot(shooter, GetPosition(), GetFront(), false);
    } else if (weaponType == 12 || weaponType == 13) {
        if (REAL_TIME() - lastShot <= shootDelay)
            goto dry;
        drawMuzzleFlash(muzzle, timeline);
        if (shooter->isCurrentPlayer()) {
            position2di center;
            Application::GetInstance()->getScreenCenter(center);
            glitch::core::line3d<float> ray = Application::GetInstance()->device->sceneManager
                ->collisionManager->getRayFromScreenCoordinates(center, CameraManager::getInstance());
            shoot(shooter, GetPosition(), (ray.end - shooter->GetPosition()).normalize(), aimed);
        } else {
            shoot(shooter, GetPosition(), shooter->GetFront(), aimed);
        }
        lastShot = REAL_TIME();
    } else if (weaponType == 15) {
        CHudManager::s_hudManager->photo->shotTaken = true;
        photo(shooter);
    } else {
        if (!shooter->isInSnipingHUD())
            drawMuzzleFlash(muzzle, timeline);
        flags |= 2;
        shoot(shooter, GetPosition(), GetFront(), false);
    }
    return true;

dry:
    if (dryPending) {
        playDrySound(shooter);
        dryPending = false;
    }
    return false;
}
