// Nonmatching research candidate: six bounded object candidates, no linked proof.
// Algorithm lead: gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp. Miami fields/packed geometry follow actual bytes.
// WCH MIT notice retained in ../../src/game/rendering/WCH-LICENSE.txt.
namespace glitch { namespace core {
template<class T> struct vector3d {
    T X, Y, Z;
    vector3d(T x = 0, T y = 0, T z = 0) : X(x), Y(y), Z(z) {}
    vector3d operator-(const vector3d& other) const
    {
        vector3d result;
        result.X = X - other.X;
        result.Y = Y - other.Y;
        result.Z = Z - other.Z;
        return result;
    }
    T dotProduct(const vector3d& other) const
    {
        return X * other.X + Y * other.Y + Z * other.Z;
    }
    vector3d& normalize();
};
} }

struct PackedHeightPosition { short x, y, z; };
class PhysicAttributes {
public:
    static unsigned char** s_neighborsWrongWay;
    static PackedHeightPosition* s_heightmapPosition;
    static unsigned short** s_heightmapIndex;
};
struct VehicleRoadInfo {
    unsigned short buffer, triangle;
    unsigned char unobserved4[82];
    unsigned short unknown86;
};
struct VehicleRoadContext {
    unsigned char unobserved0[48];
    VehicleRoadInfo* info;
};
struct VelocityPair {
    float x, y;
    VelocityPair(float first, float second) : x(first), y(second) {}
};
struct VehicleCollisionVelocity {
    unsigned char unobserved0[64];
    VelocityPair linearVelocity;
};

// Declaration-only dispatch slices. Placeholder names identify slots, not
// recovered original methods; no destructor, vtable or placeholder body exists.
class Vehicle {
public:
    virtual ~Vehicle();
    virtual void unobserved08();
    virtual void unobserved0c();
    virtual void unobserved10();
    virtual void unobserved14();
    virtual void unobserved18();
    virtual void unobserved1c();
    virtual void unobserved20();
    virtual void unobserved24();
    virtual void unobserved28();
    virtual void unobserved2c();
    virtual void unobserved30();
    virtual void unobserved34();
    virtual void unobserved38();
    virtual void unobserved3c();
    virtual void unobserved40();
    virtual void unobserved44();
    virtual void unobserved48();
    virtual void unobserved4c();
    virtual void unobserved50();
    virtual void unobserved54();
    virtual void unobserved58();
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void unobserved60();
    virtual void unobserved64();
    virtual glitch::core::vector3d<float> GetFront() const;
    void setSpeed();
    static float getSpawnInitialSpeed(int);

private:
    unsigned char unobserved4[20];
    VehicleRoadContext* road24;
    unsigned char unobservedStorage28[244];
    int state272;
    unsigned char unobserved276[32];
    VelocityPair cachedVelocity308;
    unsigned char unobserved316[68];
    unsigned int flags384;
    unsigned char unobserved388[204];
    VehicleCollisionVelocity* collisionBody592;
    unsigned char unobserved596[72];
    float retainedSpeed668;
    unsigned char unobserved672[308];
    float speed980;
    unsigned char unobserved984[35];
    unsigned char gate1019;
};

typedef char PackedHeightStride[sizeof(PackedHeightPosition) == 6 ? 1 : -1];
typedef char VectorResultSize[sizeof(glitch::core::vector3d<float>) == 12 ? 1 : -1];
typedef char RoadInfoOutputOffset[__builtin_offsetof(VehicleRoadInfo, unknown86) == 86 ? 1 : -1];

namespace {
inline glitch::core::vector3d<float> unpackPosition(const PackedHeightPosition& packed)
{
    // Actual X/Y are scaled by four; Z is not scaled in either retail branch.
    glitch::core::vector3d<float> value;
    value.X = static_cast<float>(packed.x * 4);
    value.Y = static_cast<float>(packed.y * 4);
    value.Z = static_cast<float>(packed.z);
    return value;
}
}

void Vehicle::setSpeed()
{
    using glitch::core::vector3d;
    if (gate1019)
        return;

    const VehicleRoadInfo* initial = road24->info;
    const int count = PhysicAttributes::s_neighborsWrongWay[initial->buffer]
        [static_cast<unsigned short>(initial->triangle / 3U)] >> 6;
    const int lanes = __builtin_expect(count != 0, 1) ? count : 1;
    const vector3d<float> front = GetFront();
    float activeSpeed;
    if (__builtin_expect(state272 == 6, 0)) {
        activeSpeed = speed980 = 0.0f;
    } else {
        const float initialSpeed = getSpawnInitialSpeed(0);
        if (__builtin_expect((flags384 & (1U << 29)) != 0, 1))
            activeSpeed = retainedSpeed668;
        else
            activeSpeed = retainedSpeed668 = initialSpeed;
        speed980 = activeSpeed;
    }
    collisionBody592->linearVelocity = VelocityPair(activeSpeed * front.X, activeSpeed * front.Y);
    cachedVelocity308 = collisionBody592->linearVelocity;

    if (road24) {
        const VehicleRoadInfo* info = road24->info;
        const unsigned short triangle = info->triangle;
        const unsigned short buffer = info->buffer;
        const unsigned char flags = PhysicAttributes::s_neighborsWrongWay[buffer]
            [static_cast<unsigned short>(triangle / 3U)];
        const int wrongWay = (flags >> 4) & 3;
        int edge;
        if (wrongWay) {
            edge = wrongWay % 3;
        } else {
            edge = ((flags & 3) + 1) % 3;
            // This signed-remainder guard is observed even though these masked
            // inputs normally imply a nonnegative result; its purpose is unknown.
            if (edge < 0)
                return;
        }
        vector3d<float> direction(0.0f, 0.0f, 0.0f);
        vector3d<float> offset;
        unsigned short* indices = PhysicAttributes::s_heightmapIndex[buffer];
        if (wrongWay) {
            const vector3d<float> a = unpackPosition(PhysicAttributes::s_heightmapPosition[indices[triangle + edge]]);
            edge = (edge + 1) % 3;
            const vector3d<float> b = unpackPosition(PhysicAttributes::s_heightmapPosition[indices[triangle + edge]]);
            direction = a - b;
            offset = GetPosition() - unpackPosition(PhysicAttributes::s_heightmapPosition[indices[triangle + edge]]);
        } else {
            const vector3d<float> a = unpackPosition(PhysicAttributes::s_heightmapPosition[indices[triangle + (edge + 1) % 3]]);
            const vector3d<float> b = unpackPosition(PhysicAttributes::s_heightmapPosition[indices[triangle + edge]]);
            direction = a - b;
            offset = GetPosition() - unpackPosition(PhysicAttributes::s_heightmapPosition[indices[triangle + edge]]);
        }
        direction.normalize();
        road24->info->unknown86 = static_cast<unsigned short>(offset.dotProduct(direction) / 500.0f + 1.0f);
        unsigned short value = road24->info->unknown86;
        if (value == 0)
            value = 1;
        if (value > lanes)
            value = static_cast<unsigned short>(lanes);
        road24->info->unknown86 = value;
    }
}
