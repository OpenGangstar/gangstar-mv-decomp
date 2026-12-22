// Reconstructed from Miami retail assembly. Places the flying camera beside
// its target: the look offset (+64) follows the target's direction scaled by
// its look distance with a fixed height, and the position offset (+76)
// follows the target's up vector (negated for the other side) scaled by its
// side distance with a fixed depth.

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

    unsigned char unobserved4[944];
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
    void goToSide(bool side);

private:
    unsigned char unobserved8[56];
    vector3df lookOffset;      // +64
    vector3df positionOffset;  // +76
};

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
