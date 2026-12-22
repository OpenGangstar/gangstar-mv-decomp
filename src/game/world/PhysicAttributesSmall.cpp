// PhysicAttributes::ResetPhysicInfo and the WEAK header copy of
// GetHeightmapPosition. Reconstructed from Miami retail assembly.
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

class b2World;

class PhysicInfo {
public:
    void Reset(b2World* world);

    unsigned char unknown0[0x8c];
    bool isPrimary;             // +0x8c
    bool isActive;              // +0x8d
    unsigned char unknown8e[0xd0 - 0x8e];
};

class PhysicAttributes {
public:
    void ResetPhysicInfo();
    static vector3df GetHeightmapPosition(int row, int column);

    static b2World* s_world;
    static unsigned short** s_heightmapIndex;
    static short* s_heightmapPosition;

private:
    unsigned char unknown0[0x30];
    PhysicInfo* physicInfos;    // +0x30
    int physicInfoCount;        // +0x34
};

void PhysicAttributes::ResetPhysicInfo()
{
    for (int i = 0; i < physicInfoCount; ++i) {
        physicInfos[i].Reset(s_world);
        bool first = i == 0;
        physicInfos[i].isPrimary = first;
        physicInfos[i].isActive = first;
    }
}

__attribute__((weak)) vector3df PhysicAttributes::GetHeightmapPosition(int row, int column)
{
    const short* position = &s_heightmapPosition[s_heightmapIndex[row][column] * 3];
    return vector3df(position[0] * 4, position[1] * 4, position[2]);
}
