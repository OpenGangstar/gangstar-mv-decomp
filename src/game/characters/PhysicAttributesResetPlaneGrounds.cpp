// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: ground-plane records are 208 bytes; names provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
}
}

struct PlaneGround {
    unsigned char unknown0[0x90];
    float minHeight;                       // +144
    float maxHeight;                       // +148
    unsigned char unknown152[0xa4 - 0x98];
    glitch::core::vector3d<float> normal;  // +164
    unsigned char unknown176[0xd0 - 0xb0];
};

class PhysicAttributes {
public:
    void ResetPlaneGrounds();

private:
    const void* vtable;
    int unknown4;
    float groundHeight;          // +8
    float minHeight;             // +12
    float maxHeight;             // +16
    float normalX;               // +20
    float normalY;               // +24
    float normalZ;               // +28
    unsigned char unknown32[0x30 - 0x20];
    PlaneGround* planes;         // +48
    int planeCount;              // +52
};

void PhysicAttributes::ResetPlaneGrounds()
{
    for (int i = 0; i < planeCount; ++i) {
        planes[i].minHeight = -999999.0f;
        planes[i].maxHeight = 999999.0f;
        PlaneGround& plane = planes[i];
        plane.normal.X = 0.0f;
        plane.normal.Y = 0.0f;
        plane.normal.Z = 0.0f;
    }
    minHeight = -999999.0f;
    maxHeight = 999999.0f;
    normalX = 0.0f;
    normalY = 0.0f;
    normalZ = 1.0f;
    groundHeight = 0.0f;
}
