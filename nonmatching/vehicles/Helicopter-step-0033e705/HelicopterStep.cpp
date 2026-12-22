// Helicopter::step(), Miami reconstruction from retail assembly.
// Copies the Box2D body velocity and angle into the vehicle, lifts the scene node 3 units above
// the stored height, and tilts it from the ground normal before applying the yaw. Wheel
// contact values and the per-step driving inputs are then cleared.
// The rotor-plane normal built from the wheel dummies is computed and normalised but unused,
// as in retail.
// Partial ABI views only: virtual slots and fields without a known name are placeholders named
// by slot index or offset.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d<T> operator-(const vector3d<T>& other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    T dotProduct(const vector3d<T>& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    vector3d<T> crossProduct(const vector3d<T>& other) const
    {
        return vector3d<T>(-other.Y * Z + other.Z * Y,
                           -other.Z * X + Z * other.X,
                           Y * -other.X + other.Y * X);
    }
    vector3d<T>& normalize();
};

class quaternion {
public:
    float X, Y, Z, W;
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion operator*(const quaternion& other) const;
    quaternion& fromAngleAxis(float angle, const vector3d<float>& axis);
    quaternion& rotationFromTo(const vector3d<float>& from, const vector3d<float>& to);
};

const float PI = 3.14159265359f;
const float DEGTORAD = PI / 180.0f;
const float RADTODEG = 180.0f / PI;
}

namespace scene {
class ISceneNode {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void setRotation(const core::quaternion& rotation); // slot 39 (+156)
    virtual void slot40();
    virtual void setPosition(const core::vector3d<float>& position); // slot 41 (+164)
};
}
}

typedef glitch::core::vector3d<float> Vector3;

struct b2Vec2 {
    float x, y;
};

struct b2Body {
    unsigned char unobserved0[56];
    float angle;                               // +56
    unsigned char unobserved60[4];
    b2Vec2 linearVelocity;                     // +64
};

struct PhysicInfo {
    unsigned char unobserved0[40];
    Vector3 groundNormal;                      // +40
};

struct PhysicAttributes {
    unsigned char unobserved0[48];
    PhysicInfo* info;                          // +48
};

struct VehicleWheel {
    unsigned char unobserved0[12];
    Vector3 position;                          // +12
    unsigned char unobserved24[12];
    float contact;                             // +36
    unsigned char unobserved40[32];
};

class LevelObject {
public:
    bool isEnabled() const;
};

class Vehicle : public LevelObject {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual glitch::core::vector3d<float> GetPosition() const; // slot 23 (+92)

    void _setYaw(float yaw);

    unsigned char unobserved4[0x18 - 4];
    PhysicAttributes* physic;                  // 0x18
    unsigned char unobserved1c[0x78 - 0x1c];
    float yaw;                                 // 0x78
    unsigned char unobserved7c[0x84 - 0x7c];
    int wheelCount;                            // 0x84
    VehicleWheel* wheels;                      // 0x88
    unsigned char unobserved8c[0x128 - 0x8c];
    Vector3 previousVelocity;                  // 0x128
    Vector3 velocity;                          // 0x134
    unsigned char unobserved140[0x178 - 0x140];
    int input178;                              // 0x178
    unsigned char unobserved17c[0x180 - 0x17c];
    unsigned int controlFlags;                 // 0x180
    unsigned char unobserved184[0x18c - 0x184];
    int input18c;                              // 0x18c
    int input190;                              // 0x190
    unsigned char unobserved194[0x250 - 0x194];
    b2Body* collisionBody;                     // 0x250
    unsigned char unobserved254[0x26c - 0x254];
    float height;                              // 0x26c
    glitch::scene::ISceneNode* sceneNode;      // 0x270
    unsigned char unobserved274[0x434 - 0x274];
    int input434;                              // 0x434
    int input438;                              // 0x438
};

class Helicopter : public Vehicle {
public:
    void step();
};

void Helicopter::step()
{
    if (isEnabled()) {
        controlFlags &= ~15u;
        previousVelocity = velocity;
        b2Body* body = collisionBody;
        const b2Vec2 linearVelocity = body->linearVelocity;
        velocity.X = linearVelocity.x;
        velocity.Y = linearVelocity.y;
        yaw = body->angle * -glitch::core::RADTODEG;
        _setYaw(yaw * glitch::core::DEGTORAD);

        Vector3 side = wheels[1].position - wheels[3].position;
        Vector3 front = wheels[1].position - wheels[0].position;
        side.normalize();
        front.normalize();
        Vector3 up = front.crossProduct(side);
        up.normalize();

        const Vector3 position = GetPosition();
        sceneNode->setPosition(Vector3(position.X, position.Y, height + 3.0f));

        const Vector3 groundNormal = physic->info->groundNormal;
        glitch::core::quaternion tilt;
        glitch::core::quaternion rotation;
        if (groundNormal.dotProduct(Vector3(0.0f, 0.0f, 1.0f)) <= -1.0f)
            tilt.fromAngleAxis(glitch::core::PI, Vector3(0.0f, 0.0f, 1.0f));
        else
            tilt.rotationFromTo(physic->info->groundNormal, Vector3(0.0f, 0.0f, 1.0f));
        rotation.fromAngleAxis(yaw * glitch::core::DEGTORAD, Vector3(0.0f, 0.0f, 1.0f));
        sceneNode->setRotation(tilt * rotation);

        for (int i = 0; i < wheelCount; ++i)
            wheels[i].contact = 0.0f;
        input178 = 0;
        input434 = 0;
        input438 = 0;
        input18c = 0;
        input190 = 0;
    }
}
