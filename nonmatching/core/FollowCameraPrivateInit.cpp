// Reconstructed from Miami retail assembly.
// FollowCamera::_init is the body behind FollowCamera::init. It looks at the
// target and records the ground height under it. Then it places the camera
// 450 units back from the target along a direction picked by mode:
// - modes 0 and 1: the target's slot-26 direction, or its negation;
// - modes 2 and 3: the negated slot-25 direction, or the direction itself;
// - mode 4: the negated vector at +0x3f4;
// - mode 5: that negation plus a side component (the sign comes from the
//   byte at +0x3d6), normalized.
// The camera sits 250 units above the target. The target gets the facing
// cross the up axis as its camera offset, and slot 37's result replaces the
// recorded height. LevelObject slot and field names are inferred from use.

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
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
    vector3d operator+(const vector3d& other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d operator*(T value) const { return vector3d(X * value, Y * value, Z * value); }
    vector3d& normalize();
};
}
namespace video {
class IVideoDriver;
}
}

typedef glitch::core::vector3d<float> CameraVector;

class LevelObject {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual CameraVector GetPosition() const;    // slot 23
    virtual void slot24();
    virtual CameraVector getDirection25() const; // slot 25
    virtual CameraVector GetFront() const;       // slot 26
    virtual void slot27(); virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual void slot31(); virtual void slot32(); virtual void slot33(); virtual void slot34();
    virtual void slot35(); virtual void slot36();
    virtual float getGroundHeight();             // slot 37
    virtual void slot38(); virtual void slot39(); virtual void slot40(); virtual void slot41();
    virtual void slot42(); virtual void slot43(); virtual void slot44(); virtual void slot45();
    virtual void slot46(); virtual void slot47(); virtual void slot48(); virtual void slot49();
    virtual void slot50(); virtual void slot51(); virtual void slot52(); virtual void slot53();
    virtual void slot54(); virtual void slot55(); virtual void slot56(); virtual void slot57();
    virtual void slot58(); virtual void slot59(); virtual void slot60(); virtual void slot61();
    virtual void slot62(); virtual void slot63(); virtual void slot64(); virtual void slot65();
    virtual void slot66(); virtual void slot67(); virtual void slot68(); virtual void slot69();
    virtual void slot70(); virtual void slot71(); virtual void slot72(); virtual void slot73();
    virtual void setCameraOffset(const CameraVector& offset);   // slot 74

    unsigned char unknown4[0x3d6 - 4];
    bool sideFlag;                 // +0x3d6
    unsigned char unknown3d7[0x3f4 - 0x3d7];
    CameraVector heading;          // +0x3f4
};

class Camera {
public:
    virtual bool isOnWater() const;
    virtual void init(LevelObject*, int) = 0;
    virtual void update(float) = 0;
    virtual void enter();
    virtual void exit();
    virtual CameraVector getFacing() const;   // slot 5
    void setPosition(const CameraVector& position);
    void setLookAt(const CameraVector& lookAt);
    float getHeight(CameraVector position) const;
protected:
    LevelObject* target;        // +4
    CameraVector position;      // +8
    CameraVector lookAt;        // +20
    unsigned char unknown32[44 - 32];
};

class FollowCamera : public Camera {
public:
    virtual void update(float);
    virtual void init(LevelObject*, int);
    void _init(LevelObject* object, int mode);
private:
    unsigned char unknownState44;
    float height;               // +48
};

static inline __attribute__((always_inline))
CameraVector followCameraOffset(const CameraVector& facing)
{
    const CameraVector up(0.0f, 0.0f, 1.0f);
    return CameraVector(
        -facing.Y * up.Z + facing.Z * up.Y,
        -facing.Z * up.X + facing.X * up.Z,
        -facing.X * up.Y + facing.Y * up.X);
}

void FollowCamera::_init(LevelObject* object, int mode)
{
    Camera::init(object, 0);
    if (!target)
        return;
    setLookAt(target->GetPosition());
    height = getHeight(target->GetPosition());
    lookAt.Z = lookAt.Z + 180.0f;

    CameraVector direction;
    switch (mode) {
    case 0:
        direction = target->GetFront();
        break;
    case 1:
        direction = -target->GetFront();
        break;
    case 2:
        direction = -target->getDirection25();
        break;
    case 3:
        direction = target->getDirection25();
        break;
    case 4:
        direction = -target->heading;
        break;
    case 5: {
        const CameraVector& heading = target->heading;
        const float sign = target->sideFlag ? -1.0f : 1.0f;
        const CameraVector side = CameraVector(heading.Y, -heading.X, 0.0f) * sign;
        direction = -heading + side;
        direction.normalize();
        break;
    }
    }
    setPosition(target->GetPosition() - direction * 450.0f);
    position.Z = target->GetPosition().Z + 250.0f;
    target->setCameraOffset(followCameraOffset(getFacing()));
    height = target->getGroundHeight();
}
