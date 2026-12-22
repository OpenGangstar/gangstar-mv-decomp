// Reconstructed from Miami retail assembly. Same angle setup as
// DebugCamera::enter; the first-person camera then turns the character
// towards the object it is attached to.

extern "C" float acosf(float value);

namespace glitch {
namespace core {
const float DEGTORAD = 3.1415926535897932384626433832795f / 180.0f;
const float RADTODEG = 180.0f / 3.1415926535897932384626433832795f;

template <class T>
inline const T& min_(const T& a, const T& b)
{
    return a < b ? a : b;
}

template <class T>
inline const T& max_(const T& a, const T& b)
{
    return a < b ? b : a;
}

template <class T>
inline const T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}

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
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    vector3d& normalize();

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
    virtual void unknownSlot35();
    virtual void unknownSlot36();
    virtual void unknownSlot37();
    virtual void unknownSlot38();
    virtual void unknownSlot39();
    virtual void unknownSlot40();
    virtual void unknownSlot41();
    virtual void unknownSlot42();
    virtual void unknownSlot43();
    virtual void unknownSlot44();
    virtual void unknownSlot45();
    virtual void unknownSlot46();
    virtual void unknownSlot47();
    virtual void unknownSlot48();
    virtual void unknownSlot49();
    virtual void unknownSlot50();
    virtual void unknownSlot51();
    virtual void unknownSlot52();
    virtual void unknownSlot53();
    virtual void unknownSlot54();
    virtual void unknownSlot55();
    virtual void unknownSlot56();
    virtual void unknownSlot57();
    virtual void unknownSlot58();
    virtual void unknownSlot59();
    virtual void unknownSlot60();
    virtual void unknownSlot61();
    virtual void unknownSlot62();
    virtual void unknownSlot63();
    virtual void unknownSlot64();
    virtual void unknownSlot65();
    virtual void unknownSlot66();
    virtual void unknownSlot67();
    virtual void unknownSlot68();
    virtual void unknownSlot69();
    virtual void unknownSlot70();
    virtual void unknownSlot71();
    virtual void unknownSlot72();
    virtual void unknownSlot73();
    virtual void unknownSlot74();
    virtual void unknownSlot75();
    virtual void unknownSlot76();
    virtual void unknownSlot77();
    virtual void unknownSlot78();
    virtual LevelObject* getAttachedObject();  // slot 79 (+316)

    unsigned char unobserved4[1608];
    LevelObject* attachment;  // +1612
};

class Character : public LevelObject {
public:
    void turnToward(const vector3df& position, bool immediate);
};

class Camera {
public:
    const vector3df& getLookAt() const;

protected:
    void* vtable;
    Character* target;  // +4
};

class FPSCamera : public Camera {
public:
    void enter();

private:
    unsigned char unobserved8[24];
    bool active;    // +32
    unsigned char unobserved33[11];
    float angle;    // +44
};

void FPSCamera::enter()
{
    Character* character = target;
    angle = 0.0f;
    if (character->attachment) {
        vector3df position = character->getPosition();
        position.Z = character->getAttachedObject()->getPosition().Z;
        vector3df up = character->getUp();
        vector3df direction = character->getDirection();
        glitch::core::quaternion rotation;
        rotation.fromAngleAxis(angle * glitch::core::DEGTORAD, up);
        rotation.normalize();
        vector3df forward = rotation * direction * 300.0f;
        forward.normalize();
        vector3df toLookAt = getLookAt() - position;
        toLookAt.normalize();
        angle = acosf(glitch::core::clamp(forward.dotProduct(toLookAt), -1.0f, 1.0f)) * glitch::core::RADTODEG;
        angle = (toLookAt.Z < 0.0f ? 1.0f : -1.0f) * angle;
        character->turnToward(character->attachment->getPosition(), false);
    }
    active = true;
}
