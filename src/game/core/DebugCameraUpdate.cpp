// Reconstructed from Miami retail assembly. The free-look debug camera sits
// 100 units behind its target and looks 300 units ahead along the target's
// direction rotated by the camera angle (+44, degrees) about the target's up
// vector.

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }

    T X, Y, Z;
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion& fromAngleAxis(float angle, const vector3d<float>& axis);
    quaternion& normalize();
    vector3d<float> operator*(const vector3d<float>& v) const;

    float X, Y, Z, W;
};
}  // namespace core

namespace scene {
class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;
};
}  // namespace scene
}  // namespace glitch

typedef glitch::core::vector3d<float> vector3df;

class Updatable {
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
    virtual void refresh();  // slot 14 (+56)
};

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
    virtual void unknownSlot23();
    virtual void unknownSlot24();
    virtual vector3df getUp() const;         // slot 25 (+100)
    virtual vector3df getDirection() const;  // slot 26 (+104)

    unsigned char unobserved4[12];
    Updatable* physics;  // +16
    unsigned char unobserved20[736];
    glitch::scene::ISceneNode* sceneNode;  // +756
};

class Camera {
public:
    void setPosition(const vector3df& position);
    void setLookAt(const vector3df& target);

protected:
    void* vtable;
    LevelObject* target;  // +4
};

class DebugCamera : public Camera {
public:
    void update(float elapsed);
    void updateTouchInputs();

private:
    unsigned char unobserved8[24];
    bool active;    // +32
    unsigned char unobserved33[11];
    float angle;    // +44
};

void DebugCamera::update(float)
{
    if (!active)
        return;
    updateTouchInputs();
    if (!target)
        return;
    vector3df position = target->sceneNode->getAbsolutePosition() - target->getDirection() * 100.0f;
    target->physics->refresh();
    vector3df up = target->getUp();
    vector3df direction = target->getDirection();
    setPosition(position);
    glitch::core::quaternion rotation;
    rotation.fromAngleAxis(angle * 0.017453292f, up);
    rotation.normalize();
    setLookAt(rotation * direction * 300.0f + position);
}
