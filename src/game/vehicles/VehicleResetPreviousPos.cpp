// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp (Vehicle::resetPreviousPos).
// See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Miami stores the full transformed body offset and
// averages a per-wheel height over the wheel count instead of four fixed
// wheel positions.

namespace glitch { namespace core {
class matrix4 {
public:
    const float& operator[](unsigned int index) const { return M[index]; }
    float M[16];
};
} }

namespace glitch { namespace scene {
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
    virtual const core::matrix4& getAbsoluteTransformation() const; // +0x38
};
} }

struct b2Vec2 {
    float x;
    float y;
};

class b2Body {
public:
    unsigned char unknown[4];
    b2Vec2 position;  // +0x04
};

// 72-byte wheel record; only the height at +0x14 is observed here.
struct VehicleWheel {
    unsigned char unknown[0x14];
    float height;     // +0x14
    unsigned char unknown18[72 - 0x18];
};

struct Vec3 {
    Vec3() {}
    Vec3(float x, float y, float z) : X(x), Y(y), Z(z) {}
    Vec3& operator=(const Vec3& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    float X;
    float Y;
    float Z;
};

class Vehicle {
public:
    void resetPreviousPos();

private:
    unsigned char unknown0[0x10];
    glitch::scene::ISceneNode* sceneNode; // +0x10
    unsigned char unknown14[0x84 - 0x14];
    int wheelCount;                      // +0x84
    VehicleWheel* wheels;                // +0x88
    unsigned char unknown8c[0x210 - 0x8c];
    Vec3 previousPosition;               // +0x210
    unsigned char unknown21c[0x238 - 0x21c];
    Vec3 bodyOffset;                     // +0x238
    Vec3 transformedOffset;              // +0x244
    b2Body* collisionBody;               // +0x250
};

void Vehicle::resetPreviousPos()
{
    const glitch::core::matrix4& transform = sceneNode->getAbsoluteTransformation();
    transformedOffset.X = bodyOffset.X * transform[0] + bodyOffset.Y * transform[4] +
        bodyOffset.Z * transform[8];
    transformedOffset.Y = bodyOffset.X * transform[1] + bodyOffset.Y * transform[5] +
        bodyOffset.Z * transform[9];
    transformedOffset.Z = bodyOffset.X * transform[2] + bodyOffset.Y * transform[6] +
        bodyOffset.Z * transform[10];

    const int count = wheelCount;
    float height = 0.0f;
    for (int i = 0; i < count; i++)
        height += wheels[i].height;

    b2Body* body = collisionBody;
    previousPosition = Vec3(body->position.x * 100.0f, body->position.y * 100.0f,
                            height / count - transformedOffset.Z);
}
