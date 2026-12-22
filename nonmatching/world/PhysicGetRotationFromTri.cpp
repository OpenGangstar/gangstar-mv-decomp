// Reconstructed from Miami retail assembly.
// Builds the rotation that aligns +Y with the wrong-way edge of a heightmap
// triangle. The edge is chosen from the triangle's neighbour flags; without
// a flagged edge the rotation is zero.

namespace glitch {
namespace core {
const float DEGTORAD = 3.1415926535897932384626433832795f / 180.0f;

template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator*(T v) const { return vector3d(X * v, Y * v, Z * v); }
    T X, Y, Z;
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion(const vector3d<float>& v) { set(v.X, v.Y, v.Z); }
    quaternion& set(float x, float y, float z);
    quaternion& rotationFromTo(const vector3d<float>& from, const vector3d<float>& to);
    void toEulerDegree(vector3d<float>& euler) const;

    float X, Y, Z, W;
};
} // namespace core
} // namespace glitch

class PhysicAttributes {
public:
    static unsigned char** s_neighborsWrongWay;
    static short* s_heightmapPosition;
    static unsigned short** s_heightmapIndex;
};

glitch::core::quaternion GetRotationFromTri(int mesh, int triangle)
{
    int edge = (PhysicAttributes::s_neighborsWrongWay[mesh][triangle / 3] >> 4) & 3;
    glitch::core::vector3d<float> direction(0.0f, 0.0f, 0.0f);
    if (edge != 0) {
        int first = (edge + 1) % 3;
        int second = (first + 1) % 3;
        short* a = &PhysicAttributes::s_heightmapPosition
                        [PhysicAttributes::s_heightmapIndex[mesh][triangle + first] * 3];
        short* b = &PhysicAttributes::s_heightmapPosition
                        [PhysicAttributes::s_heightmapIndex[mesh][triangle + second] * 3];
        float x = (float)(a[0] << 2) - (float)(b[0] << 2);
        float y = (float)(a[1] << 2) - (float)(b[1] << 2);
        direction.Y = y;
        direction.X = x;
    } else {
        edge = (PhysicAttributes::s_neighborsWrongWay[mesh][triangle / 3] & 3) - 1;
        if (edge < 0)
            return glitch::core::quaternion(0.0f, 0.0f, 0.0f);
        int first = (edge + 1) % 3;
        short* a = &PhysicAttributes::s_heightmapPosition
                        [PhysicAttributes::s_heightmapIndex[mesh][triangle + first] * 3];
        short* b = &PhysicAttributes::s_heightmapPosition
                        [PhysicAttributes::s_heightmapIndex[mesh][triangle + edge] * 3];
        float x = (float)(a[0] << 2) - (float)(b[0] << 2);
        float y = (float)(a[1] << 2) - (float)(b[1] << 2);
        direction.Y = y;
        direction.X = x;
    }
    direction.Z = 0.0f;
    glitch::core::quaternion rotation;
    rotation.rotationFromTo(glitch::core::vector3d<float>(0.0f, 1.0f, 0.0f), direction);
    rotation.toEulerDegree(direction);
    direction.Z = -direction.Z;
    glitch::core::quaternion result(direction * glitch::core::DEGTORAD);
    return result;
}
