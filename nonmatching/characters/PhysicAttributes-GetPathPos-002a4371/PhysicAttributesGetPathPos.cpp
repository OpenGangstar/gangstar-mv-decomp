// PhysicAttributes::GetPathPos(int), Miami reconstruction.
// Adapted from gangstar-wch 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/PhysicAttributes.cpp:222 (see src/game/world/WCH-LICENSE.txt).
// Miami reads triangle indices from a global per-buffer index table and converts them with the
// static GetHeightmapPosition helper instead of querying the heightmap mesh buffers.
// Partial ABI views only.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator*(T v) const { return vector3d(X * v, Y * v, Z * v); }
};
} }
typedef glitch::core::vector3d<float> Vector3;

struct AStarNode {
    unsigned short triangleOffset, region;
    unsigned short parentTriangleOffset, parentRegion;
    float cost, pathCost;
    unsigned short unknown16, unknown18, unknown20;
};

class PhysicAttributes {
public:
    Vector3 GetPathPos(int index);
    static Vector3 GetHeightmapPosition(int region, int index);

    static unsigned short** s_heightmapIndex;

    unsigned char unknown0[0x3c];
    AStarNode* path;          // 0x3c
    unsigned char unknown40[0x48 - 0x40];
    Vector3 pathTarget;       // 0x48
    int pathLength;           // 0x54
};

Vector3 PhysicAttributes::GetPathPos(int index)
{
    if (index < pathLength - 1) {
        const int offset = path[index].triangleOffset;
        const int region = path[index].region;
        ++index;
        const int nextOffset = path[index].triangleOffset;
        const int nextRegion = path[index].region;

        const unsigned short* indices = s_heightmapIndex[region];
        const unsigned short* nextIndices = s_heightmapIndex[nextRegion];

        bool foundFirst = false;
        int firstIndex;
        for (int i = 0; i < 3; ++i) {
            const int current = offset + i;
            for (int j = 0; j < 3; ++j) {
                if (indices[current] == nextIndices[nextOffset + j]) {
                    if (foundFirst) {
                        const Vector3 first = GetHeightmapPosition(region, firstIndex);
                        const Vector3 second = GetHeightmapPosition(region, current);
                        return (first + second) * 0.5f + Vector3(0.0f, 0.0f, 3.0f);
                    }
                    firstIndex = current;
                    foundFirst = true;
                }
            }
        }
        return Vector3();
    }
    if (index == pathLength - 1)
        return pathTarget;
    return Vector3();
}
