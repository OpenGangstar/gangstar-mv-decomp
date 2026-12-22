// Reconstructed from Miami retail assembly. The flying camera only moves
// when the target's position or direction changed since the last update; it
// then rebuilds the look and position offsets and restarts its progress.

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

    unsigned char unobserved4[12];
    void* physics;  // +16
    unsigned char unobserved20[928];
    int sideDistance;   // +948
    int sideDepth;      // +952
    int lookHeight;     // +956
    int lookDistance;   // +960
};

class Camera {
public:
    void setPosition(const vector3df& position);
    void setLookAt(const vector3df& target);

protected:
    void* vtable;
    LevelObject* target;  // +4
};

class FlyingCamera : public Camera {
public:
    void update(float elapsed);

private:
    unsigned char unobserved8[36];
    vector3df cameraPosition;  // +44
    float distance;            // +56
    float elapsedTime;         // +60
    vector3df lookOffset;      // +64
    vector3df positionOffset;  // +76
    float height;              // +88
    vector3df objectPosition;  // +92
    vector3df objectDirection; // +104
    float progress;            // +116
};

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
