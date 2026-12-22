// PhysicAttributes::Init(unsigned short, unsigned short, const vector3d<float>&), Miami reconstruction.
// Adapted from gangstar-wch 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/PhysicAttributes.cpp:564 (see src/game/world/WCH-LICENSE.txt).
// Miami reads packed heightmap vertices (short X, Y, Z with X and Y in quarter units) through the
// global index tables instead of the heightmap mesh buffers, stores the position twice and resets
// the plane grounds after updating edge collisions.
// Partial ABI views only.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    vector3d& normalize();
};
} }
typedef glitch::core::vector3d<float> Vector3;

struct HeightmapVertex {
    short x, y, z;
};

struct PhysicInfo {
    unsigned short region;     // 0x00
    unsigned short surface;    // 0x02
    Vector3 vertex0;           // 0x04
    Vector3 vertex1;           // 0x10
    Vector3 vertex2;           // 0x1c
    Vector3 normal;            // 0x28
    unsigned char unknown34[0x38 - 0x34];
    Vector3 position;          // 0x38
    Vector3 lastPosition;      // 0x44
};

class PhysicAttributes {
public:
    void Init(unsigned short region, unsigned short surface, const Vector3& position);
    void UpdateEdgesCollisions(int);
    void ResetPlaneGrounds();

    static unsigned short** s_heightmapIndex;
    static HeightmapVertex* s_heightmapPosition;

    unsigned char unknown0[0x30];
    PhysicInfo* info;          // 0x30
    unsigned char unknown34[0x38 - 0x34];
    int planeGround;           // 0x38
};

static inline Vector3 heightmapVertex(int region, int index)
{
    const HeightmapVertex& vertex = PhysicAttributes::s_heightmapPosition[PhysicAttributes::s_heightmapIndex[region][index]];
    Vector3 result;
    result.Y = vertex.y * 4;
    result.Z = vertex.z;
    result.X = vertex.x * 4;
    return result;
}

void PhysicAttributes::Init(unsigned short region, unsigned short surface, const Vector3& position)
{
    info->region = region;
    info->surface = surface;
    info->vertex0 = heightmapVertex(info->region, info->surface);
    info->vertex1 = heightmapVertex(info->region, info->surface + 1);
    info->vertex2 = heightmapVertex(info->region, info->surface + 2);
    Vector3 first = info->vertex0 - info->vertex1;
    Vector3 second = info->vertex2 - info->vertex1;
    const Vector3 negated = -first;
    info->normal = Vector3(
        second.Z * negated.Y + first.Z * second.Y,
        second.X * negated.Z + first.X * second.Z,
        second.Y * negated.X + first.Y * second.X).normalize();
    info->position = position;
    info->lastPosition = position;
    UpdateEdgesCollisions(0);
    ResetPlaneGrounds();
    planeGround = -1;
}
