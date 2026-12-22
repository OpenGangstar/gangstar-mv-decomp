// Reconstructed from Miami retail assembly. The chase camera keeps its height
// offset over the vehicle, widens or narrows its distance (+44) with the
// vehicle's acceleration while it looks along the vehicle's up axis, swings
// around the vehicle when reversing or driving forward, and then places the
// look target and camera from the vehicle's current transform.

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
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    vector3d& normalize();
    void rotateXYBy(double degrees, const vector3d& center);

    T X, Y, Z;
};
}  // namespace core
}  // namespace glitch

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
    virtual vector3df getDirection() const;  // slot 26 (+104)
    virtual void unknownSlot27();
    virtual void unknownSlot28();
    virtual void unknownSlot29();
    virtual void unknownSlot30();
    virtual void unknownSlot31();
    virtual void unknownSlot32();
    virtual void unknownSlot33();
    virtual void unknownSlot34();
    virtual float getSpeed();                // slot 35 (+140)

    unsigned char unobserved4[12];
    void* physics;  // +16
    unsigned char unobserved20[924];
    int minDistance;   // +944
    int maxDistance;   // +948
    int sideDepth;     // +952
    int lookHeight;    // +956
    int lookDistance;  // +960
};

class Vehicle : public LevelObject {
public:
    int getVelDirec();
};

class Camera {
public:
    virtual ~Camera();
    virtual void unknownCameraSlot2();
    virtual void unknownCameraSlot3();
    virtual void unknownCameraSlot4();
    virtual vector3df getViewDirection() const;  // slot 5 (+20)

    void setPosition(const vector3df& position);
    void setLookAt(const vector3df& target);

protected:
    LevelObject* target;  // +4
    vector3df position;   // +8
};

class VehicleCamera : public Camera {
public:
    void update(float elapsed);

private:
    unsigned char unobserved20[24];
    float distance;            // +44
    float lastSpeed;           // +48
    vector3df lookOffset;      // +52
    vector3df positionOffset;  // +64
    float height;              // +76
};

enum {
    VELOCITY_FORWARD = 1,
    VELOCITY_BACKWARD = 3
};

void VehicleCamera::update(float elapsed)
{
    if (!target || !target->physics)
        return;
    float heightOffset = position.Z - height;
    position.Z = target->getPosition().Z;
    int velocityDirection = static_cast<Vehicle*>(target)->getVelDirec();
    float speed = target->getSpeed();
    float acceleration = speed - lastSpeed;
    float upDot = getViewDirection().dotProduct(target->getUp());
    float frontDot = getViewDirection().dotProduct(target->getDirection());
    vector3df toCamera = (position - target->getPosition()).normalize();
    if (upDot < -0.9 && upDot > -1.0f)
        distance += target->maxDistance * (acceleration / 1000.0f) * elapsed;
    else if (upDot > 0.9 && upDot < 1.0f)
        distance += target->minDistance * (acceleration / -1000.0f) * elapsed;
    lastSpeed = speed;
    if (distance < target->minDistance)
        distance = target->minDistance;
    if (target->maxDistance < distance)
        distance = target->maxDistance;
    if (velocityDirection == VELOCITY_BACKWARD) {
        if (upDot < -0.5f) {
            float step = speed * 1.5f * elapsed;
            toCamera.rotateXYBy(-(step * (frontDot > 0.0f ? 1.0f : -1.0f)), vector3df(0.0f, 0.0f, 0.0f));
        }
    } else if (velocityDirection == VELOCITY_FORWARD) {
        if (upDot > 0.5f) {
            float step = speed * 1.5f * elapsed;
            toCamera.rotateXYBy(step * (frontDot > 0.0f ? 1.0f : -1.0f), vector3df(0.0f, 0.0f, 0.0f));
        }
    }
    lookOffset = target->getDirection() * static_cast<float>(target->lookDistance);
    lookOffset.Z = static_cast<float>(target->lookHeight);
    setLookAt(target->getPosition() + lookOffset);
    height = target->getPosition().Z;
    positionOffset = toCamera * distance;
    positionOffset.Z = static_cast<float>(target->sideDepth);
    setPosition(target->getPosition() + positionOffset);
    position.Z = height + heightOffset;
}
