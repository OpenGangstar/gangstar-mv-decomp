// The WEAK header copy of PhysicAttributes::GetHeightmapPosition.
// ResetPhysicInfo moved to the PhysicAttributes.cpp TU unit. Reconstructed from Miami retail assembly.
// Heightmap positions are stored as signed 16-bit triples; X and Y are scaled
// by 4 when converted to world units.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class PhysicAttributes {
public:
    static vector3df GetHeightmapPosition(int row, int column);

    static unsigned short** s_heightmapIndex;
    static short* s_heightmapPosition;
};

__attribute__((weak)) vector3df PhysicAttributes::GetHeightmapPosition(int row, int column)
{
    const short* position = &s_heightmapPosition[s_heightmapIndex[row][column] * 3];
    return vector3df(position[0] * 4, position[1] * 4, position[2]);
}
