// Reconstructed from Miami retail assembly: the FlyingCamera.cpp translation unit
// (file symbol 14572). Names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984; see src/game/world/WCH-LICENSE.txt.
//
// Merged from the per-function units flying-camera-init, flying-camera-go-to-side,
// flying-camera-update, flying-camera-update-angles, and the FlyingCamera halves of
// camera-enters and camera-facing. The constructor, destructor, debug and
// updatePosition come from the misc-2 pool worker.
//
// The flying camera follows its target from behind (or beside it, see goToSide).
// Its fields start at +44, after the Camera base; the target's camera offsets are
// at +948..+960. debug is defined in the class (retail WEAK, emitted with the
// vtable).

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    bool operator==(const vector3d& other) const { return X == other.X && Y == other.Y && Z == other.Z; }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }

    T X, Y, Z;
};
}  // namespace core
namespace video {
class IVideoDriver;
}  // namespace video
}  // namespace glitch

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

typedef glitch::core::vector3d<float> vector3df;

class LevelObject {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual void unknownSlot17();
    virtual void unknownSlot18();
    virtual void unknownSlot19();
    virtual void unknownSlot20();
    virtual void unknownSlot21();
    virtual void unknownSlot22();
    virtual vector3df getPosition() const;   // slot 23 (+92)
    virtual void unknownSlot24();
    virtual vector3df getUp() const;         // slot 25 (+100)
    virtual vector3df getDirection() const;  // slot 26 (+104), also the facing

    unsigned char unobserved4[12];
    void* physics;  // +16
    unsigned char unobserved20[928];
    int sideDistance;   // +948
    int sideDepth;      // +952
    int lookHeight;     // +956
    int lookDistance;   // +960
};

class Vehicle : public LevelObject {
public:
    void onCameraEnter();
};

// Touch drags are converted to a percentage of the current render target
// (width +12, height +16).
struct RenderTarget {
    unsigned char unobserved0[12];
    int width;   // +12
    int height;  // +16
};

struct VideoDriver {
    unsigned char unobserved0[200];
    RenderTarget** targetsBegin;  // +200
    RenderTarget** targetsEnd;    // +204

    RenderTarget* currentTarget() const { return targetsEnd[-1]; }
};

struct Device {
    unsigned char unobserved0[16];
    VideoDriver* driver;  // +16
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179bc];
    Device* device;  // +0x179bc
};

// No virtual destructor: the vtable (no RTTI) starts with isOnWater.
class Camera {
public:
    Camera();
    ~Camera();

    virtual bool isOnWater() const;
    virtual void init(LevelObject* object, int mode) = 0;
    virtual void update(float elapsed) = 0;
    virtual void enter();
    virtual void exit();
    virtual vector3df getFacing() const;
    virtual void updateAngles(int x, int y);
    virtual void updatePosition(float, const vector3df&, float, vector3df&, vector3df&, float, float);
    virtual void debug(glitch::video::IVideoDriver* driver) = 0;
    virtual void zoom(float amount);
    virtual void goToSide(bool side);

    void setPosition(const vector3df& position);
    void setLookAt(const vector3df& target);

protected:
    LevelObject* target;  // +4
    unsigned char unobserved8[36];
};

class FlyingCamera : public Camera {
public:
    FlyingCamera(LevelObject* object);
    ~FlyingCamera();

    virtual void init(LevelObject* object, int mode);
    virtual void update(float elapsed);
    virtual void enter();
    virtual vector3df getFacing() const;
    virtual void updateAngles(int x, int y);
    virtual void updatePosition(float, const vector3df&, float, vector3df&, vector3df&, float, float);
    virtual void debug(glitch::video::IVideoDriver*) {}
    virtual void goToSide(bool side);

private:
    vector3df cameraPosition;   // +44
    float distance;             // +56
    float elapsedTime;          // +60
    vector3df lookOffset;       // +64
    vector3df positionOffset;   // +76
    float height;               // +88
    vector3df objectPosition;   // +92
    vector3df objectDirection;  // +104
    float progress;             // +116
    float yawSpeed;             // +120
    float pitchSpeed;           // +124
    bool entered;               // +128
};

FlyingCamera::FlyingCamera(LevelObject* object)
{
    cameraPosition.X = 0.0f;
    cameraPosition.Y = 0.0f;
    cameraPosition.Z = 0.0f;
    lookOffset.X = 0.0f;
    lookOffset.Y = 0.0f;
    lookOffset.Z = 0.0f;
    positionOffset.X = 0.0f;
    positionOffset.Y = 0.0f;
    positionOffset.Z = 0.0f;
    objectPosition.X = 0.0f;
    objectPosition.Y = 0.0f;
    objectPosition.Z = 0.0f;
    objectDirection.X = 0.0f;
    objectDirection.Y = 0.0f;
    objectDirection.Z = 0.0f;
    yawSpeed = 0.0f;
    pitchSpeed = 0.0f;
    entered = false;
    init(object, 0);
}

FlyingCamera::~FlyingCamera()
{
}

// Records the followed object's placement and places the camera behind it.
void FlyingCamera::init(LevelObject* object, int)
{
    Camera::init(object, 0);
    entered = false;
    if (target && target->physics) {
        progress = 0.0f;
        distance = static_cast<float>(target->sideDistance);
        height = target->getPosition().Z;
        lookOffset = target->getDirection() * static_cast<float>(target->lookDistance);
        lookOffset.Z = static_cast<float>(target->lookHeight);
        setLookAt(target->getPosition() + lookOffset);
        objectPosition = object->getPosition();
        objectDirection = object->getDirection();
        positionOffset = -target->getDirection() * static_cast<float>(target->sideDistance);
        positionOffset.Z = static_cast<float>(target->sideDepth);
        setPosition(target->getPosition() + positionOffset);
    }
    elapsedTime = 0.0f;
}

// Places the camera beside its target: the position offset follows the target's
// up vector (negated for the other side) scaled by its side distance.
void FlyingCamera::goToSide(bool side)
{
    LevelObject* object = target;
    if (!object)
        return;
    lookOffset = object->getDirection() * static_cast<float>(object->lookDistance);
    lookOffset.Z = static_cast<float>(object->lookHeight);
    setLookAt(object->getPosition() + lookOffset);
    positionOffset = (side ? object->getUp() : -object->getUp()) * static_cast<float>(object->sideDistance);
    positionOffset.Z = static_cast<float>(-object->sideDepth);
    setPosition(object->getPosition() - positionOffset);
}

// Moves only when the target's position or direction changed since the last
// update; then rebuilds the offsets and restarts the progress.
void FlyingCamera::update(float elapsed)
{
    progress += elapsed;
    if (!target)
        return;
    vector3df direction = target->getDirection();
    vector3df position = target->getPosition();
    if (objectPosition == position && objectDirection == direction)
        return;
    objectDirection = direction;
    objectPosition = position;
    lookOffset = direction * static_cast<float>(target->lookDistance);
    lookOffset.Z = static_cast<float>(target->lookHeight);
    setLookAt(lookOffset + position);
    height = position.Z;
    positionOffset = -target->getDirection() * distance;
    positionOffset.Z = static_cast<float>(target->sideDepth);
    cameraPosition = positionOffset + position;
    setPosition(cameraPosition);
    progress = 0.0f;
}

// The x drag is measured against the height because the view is rotated.
void FlyingCamera::updateAngles(int x, int y)
{
    RenderTarget* rt = Application::GetInstance()->device->driver->currentTarget();
    float relativeY = static_cast<float>(y) / static_cast<float>(rt->width) * 100.0f;
    float relativeX = static_cast<float>(x) / static_cast<float>(rt->height) * 100.0f;
    yawSpeed = relativeX * 1000.0f / 1000.0f;
    pitchSpeed = relativeY * -600.0f / 1000.0f;
}

void FlyingCamera::enter()
{
    if (!entered) {
        static_cast<Vehicle*>(target)->onCameraEnter();
        entered = true;
    }
}

void FlyingCamera::updatePosition(float, const vector3df&, float, vector3df&, vector3df&, float, float)
{
}

vector3df FlyingCamera::getFacing() const
{
    vector3df facing(0.0f, 0.0f, 0.0f);
    if (target)
        facing = target->getDirection();
    return facing;
}
