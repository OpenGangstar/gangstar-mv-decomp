// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/vehicles/Vehicle.cpp:1165. See src/game/world/WCH-LICENSE.txt.
// NONMATCHING: see VehicleSetSpeed.md.
// Miami reads heightmap vertices from PhysicAttributes tables instead of mesh buffers.

namespace glitch {
namespace core {
template<class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T> operator-(const vector3d<T>& other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    T dotProduct(const vector3d<T>& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    vector3d<T>& normalize();
    T X;
    T Y;
    T Z;
};
}
}

struct HeightmapVertex {
    short x, y, z;
};

class PhysicAttributes {
public:
    static unsigned char** s_neighborsWrongWay;
    static unsigned short** s_heightmapIndex;
    static HeightmapVertex* s_heightmapPosition;

    static glitch::core::vector3d<float> getVertex(unsigned short index)
    {
        const HeightmapVertex& v = s_heightmapPosition[index];
        return glitch::core::vector3d<float>((float)(v.x << 2), (float)(v.y << 2), (float)v.z);
    }
};

struct PhysicInfo {
    unsigned short buffer;      // +0x0
    unsigned short triangle;    // +0x2
    unsigned char pad4[0x56 - 0x4];
    unsigned short lane;        // +0x56
};

struct PhysicHolder {
    unsigned char pad0[0x30];
    PhysicInfo* info;           // +0x30
};

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x_, float y_) : x(x_), y(y_) {}
    float x, y;
};

struct b2Body {
    unsigned char pad0[0x40];
    b2Vec2 linearVelocity;      // +0x40
};

class Vehicle {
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
    virtual glitch::core::vector3d<float> GetPosition() const; // +0x5c
    virtual void slot24();
    virtual void slot25();
    virtual glitch::core::vector3d<float> GetFront() const;    // +0x68

    static float getSpawnInitialSpeed(int type);
    void setSpeed();

    unsigned char pad4[0x18 - 0x4];
    PhysicHolder* physics;      // +0x18
    unsigned char pad1c[0x110 - 0x1c];
    int state;                  // +0x110
    unsigned char pad114[0x134 - 0x114];
    b2Vec2 velocity;            // +0x134
    unsigned char pad13c[0x180 - 0x13c];
    unsigned int flags180;      // +0x180
    unsigned char pad184[0x250 - 0x184];
    b2Body* body;               // +0x250
    unsigned char pad254[0x29c - 0x254];
    float spawnSpeed;           // +0x29c
    unsigned char pad2a0[0x3d4 - 0x2a0];
    float speed;                // +0x3d4
    unsigned char pad3d8[0x3fb - 0x3d8];
    bool frozen;                // +0x3fb
};

void Vehicle::setSpeed()
{
    using glitch::core::vector3d;
    if (frozen)
        return;
    const PhysicInfo* current = physics->info;
    const int laneCount = static_cast<unsigned int>(PhysicAttributes::s_neighborsWrongWay[current->buffer][static_cast<unsigned short>(current->triangle / 3)]) >> 6;
    const int lanes = laneCount ? laneCount : 1;
    const vector3d<float> front = GetFront();
    float value;
    if (state == 6) {
        value = 0.0f;
        speed = value;
    } else {
        value = getSpawnInitialSpeed(0);
        if (__builtin_expect(flags180 & 0x20000000, 1))
            value = spawnSpeed;
        else
            spawnSpeed = value;
        speed = value;
    }
    body->linearVelocity = b2Vec2(value * front.X, value * front.Y);
    velocity = body->linearVelocity;
    if (!physics)
        return;
    const PhysicInfo* info = physics->info;
    const unsigned short buffer = info->buffer;
    const unsigned short triangle = info->triangle;
    const unsigned char flags = PhysicAttributes::s_neighborsWrongWay[buffer][static_cast<unsigned short>(triangle / 3)];
    const int wrongWay = (flags >> 4) & 3;
    int edge;
    if (wrongWay)
        edge = wrongWay % 3;
    else {
        edge = ((flags & 3) + 1) % 3;
        if (edge < 0)
            return;
    }
    vector3d<float> direction(0.0f, 0.0f, 0.0f);
    const unsigned short* indices = PhysicAttributes::s_heightmapIndex[buffer];
    vector3d<float> offset;
    if (wrongWay) {
        const vector3d<float> a = PhysicAttributes::getVertex(indices[triangle + edge]);
        edge = (edge + 1) % 3;
        const vector3d<float> b = PhysicAttributes::getVertex(indices[triangle + edge]);
        direction = a - b;
        offset = GetPosition() - PhysicAttributes::getVertex(PhysicAttributes::s_heightmapIndex[buffer][triangle + edge]);
    } else {
        const vector3d<float> a = PhysicAttributes::getVertex(indices[triangle + (edge + 1) % 3]);
        const vector3d<float> b = PhysicAttributes::getVertex(indices[triangle + edge]);
        direction = a - b;
        offset = GetPosition() - PhysicAttributes::getVertex(PhysicAttributes::s_heightmapIndex[buffer][triangle + edge]);
    }
    direction.normalize();
    PhysicInfo* target = physics->info;
    target->lane = static_cast<unsigned short>(offset.dotProduct(direction) / 500.0f + 1.0f);
    int lane = physics->info->lane;
    if (lane == 0)
        lane = 1;
    if (lane > lanes)
        lane = lanes;
    physics->info->lane = lane;
}
