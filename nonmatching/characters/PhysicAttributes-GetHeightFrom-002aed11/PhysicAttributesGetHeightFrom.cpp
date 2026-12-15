// PhysicAttributes::GetHeightFrom(int, float, const vector3d<float>&, int), Miami adaptation.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/PhysicAttributes.cpp:305. See src/game/world/WCH-LICENSE.txt.
// Miami adds a float range argument, widens PhysicInfo to 208 bytes and copies more fields.
// Partial ABI views only; field names are offsets, not recovered identities.

namespace glitch { namespace core {
// Assignment reads every source component before the first store.
template<class T> struct vector3d {
    T X, Y, Z;
    vector3d& operator=(const vector3d& other)
    {
        const T x = other.X;
        const T y = other.Y;
        const T z = other.Z;
        X = x;
        Y = y;
        Z = z;
        return *this;
    }
};
} }
typedef glitch::core::vector3d<float> Vector3;

struct PhysicInfo {
    unsigned short unknown0;
    unsigned short triangle;        // 0x02, 0x5ffd marks an empty sample
    Vector3 vector4;
    Vector3 vector16;
    Vector3 vector28;
    unsigned char unknown40[16];
    Vector3 vector56;
    unsigned char unknown68[12];
    unsigned short unknown80;
    unsigned short unknown82;
    unsigned short unknown84;
    unsigned char unknown86[58];
    int unknown144;
    int unknown148;
    Vector3 vector152;
    Vector3 vector164;
    Vector3 vector176;
    Vector3 vector188;
    bool unknown200;
    unsigned char unknown201[7];
};

class PhysicAttributes {
public:
    float GetHeight(const Vector3& position, float range, int slot, bool detailed);
    float GetHeightFrom(int source, float range, const Vector3& position, int slot);
    unsigned char unknown0[48];
    PhysicInfo* info;               // 0x30
};

float PhysicAttributes::GetHeightFrom(int source, float range, const Vector3& position, int slot)
{
    if (info[source].triangle != 0x5ffd) {
        info[slot].unknown0 = info[source].unknown0;
        info[slot].triangle = info[source].triangle;
        info[slot].vector4 = info[source].vector4;
        info[slot].vector16 = info[source].vector16;
        info[slot].vector28 = info[source].vector28;
        info[slot].unknown80 = info[source].unknown80;
        info[slot].unknown82 = info[source].unknown82;
        info[slot].unknown84 = info[source].unknown84;
        info[slot].vector56 = info[source].vector56;
        info[slot].unknown144 = info[source].unknown144;
        info[slot].unknown148 = info[source].unknown148;
        info[slot].vector164 = info[source].vector164;
        info[slot].vector176 = info[source].vector176;
        info[slot].vector188 = info[source].vector188;
        info[slot].unknown200 = info[source].unknown200;
        info[slot].vector152 = info[source].vector152;
    }
    return GetHeight(position, range, slot, true);
}
