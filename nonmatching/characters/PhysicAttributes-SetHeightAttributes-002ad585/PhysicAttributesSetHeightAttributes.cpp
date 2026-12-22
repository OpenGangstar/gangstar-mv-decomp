// PhysicAttributes::SetHeightAttributes(const vector3d<float>&, PhysicInfo&), Miami reconstruction
// from retail assembly. The triangle tests follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/characters/PhysicAttributes.cpp:1478
// (see src/game/world/WCH-LICENSE.txt). Miami reads the packed heightmap (three shorts per vertex,
// X and Y scaled by 4) instead of mesh buffers.
// Finds the walkable heightmap triangle that contains the position in XY and stores its
// buffer, first index, corners, normal and the queried position.
// Partial ABI views only.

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
    vector3d<T> crossProduct(const vector3d<T>& other) const
    {
        return vector3d<T>(-other.Y * Z + other.Z * Y,
                           -other.Z * X + Z * other.X,
                           Y * -other.X + other.Y * X);
    }
    vector3d<T>& normalize();
};
}
}

typedef glitch::core::vector3d<float> Vector3;

struct PhysicInfo {
    unsigned short buffer;                     // +0
    unsigned short index;                      // +2
    Vector3 corner0;                           // +4
    Vector3 corner1;                           // +16
    Vector3 corner2;                           // +28
    Vector3 normal;                            // +40
    bool valid;                                // +52
    Vector3 position;                          // +56
};

class PhysicAttributes {
public:
    static int s_meshBufferCnt;
    static unsigned short*** s_neighbors;
    static unsigned short* s_neighborsCnt;
    static short* s_heightmapPosition;
    static unsigned short** s_heightmapIndex;

    void SetHeightAttributes(const Vector3& position, PhysicInfo& info);
};

static inline Vector3 heightmapVertex(unsigned short index)
{
    const short* vertex = &PhysicAttributes::s_heightmapPosition[index * 3];
    return Vector3((float)(vertex[0] * 4), (float)(vertex[1] * 4), (float)vertex[2]);
}

void PhysicAttributes::SetHeightAttributes(const Vector3& position, PhysicInfo& info)
{
    for (int buffer = 0; buffer < s_meshBufferCnt; ++buffer) {
        for (unsigned int index = 0; index < s_neighborsCnt[buffer]; index += 3) {
            const unsigned short flags = s_neighbors[buffer][3][index / 3];
            if ((flags & 3) == 1 || (flags & 3) == 2)
                continue;
            const unsigned short* indices = s_heightmapIndex[buffer];
            const Vector3 a = heightmapVertex(indices[index]);
            const Vector3 b = heightmapVertex(indices[index + 1]);
            const Vector3 c = heightmapVertex(indices[index + 2]);
            const Vector3 pa = position - a;
            const Vector3 pb = position - b;
            const Vector3 pc = position - c;
            const Vector3 ab = b - a;
            const Vector3 bc = c - b;
            const Vector3 ca = a - c;
            if (pa.Y * ab.X - pa.X * ab.Y < 0.0f)
                continue;
            if (pb.Y * bc.X - pb.X * bc.Y < 0.0f)
                continue;
            if (pc.Y * ca.X - pc.X * ca.Y < 0.0f)
                continue;
            info.buffer = buffer;
            info.index = index;
            info.corner0 = a;
            info.corner1 = b;
            info.corner2 = c;
            const Vector3 ba = a - b;
            const Vector3 cb = c - b;
            info.normal = cb.crossProduct(ba).normalize();
            info.valid = true;
            info.position = position;
            return;
        }
    }
}
