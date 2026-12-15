// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/PhysicInfo.h:11. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view: zero-initialising vector members, the +56 vector
// whose Z (+64) is the 999999 height sentinel, twelve body pointers at +92 and
// a -999999 sentinel at +204. Reset is bound as an external call.

class b2World;
struct b2Body;

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    T X, Y, Z;
};
} // namespace core
} // namespace glitch

typedef glitch::core::vector3d<float> vector3df;

struct PhysicInfo {
    PhysicInfo();
    void Reset(b2World* world);

    unsigned short unknown0;  // +0
    unsigned short unknown2;  // +2
    vector3df vector4;        // +4
    vector3df vector16;       // +16
    vector3df vector28;       // +28
    vector3df vector40;       // +40
    bool unknown52;           // +52
    vector3df vector56;       // +56
    vector3df vector68;       // +68
    unsigned short unknown80[4];
    bool unknown88;           // +88
    b2Body* bodies[12];       // +92
    bool onGround;            // +140
    bool wasOnGround;         // +141
    float minHeight;          // +144
    float maxHeight;          // +148
    vector3df vector152;      // +152
    vector3df vector164;      // +164
    vector3df vector176;      // +176
    vector3df vector188;      // +188
    bool unknown200;          // +200
    float lowSentinel;        // +204
};

PhysicInfo::PhysicInfo()
{
    lowSentinel = -999999.0f;
    vector56.Z = 999999.0f;
    for (int i = 0; i < 12; ++i)
        bodies[i] = 0;
    Reset(0);
}
