// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/PhysicAttributes.cpp:438. See src/game/world/WCH-LICENSE.txt.
// NONMATCHING near match (C5); see PhysicInfoReset.md.
// Partial Miami ABI view. Miami's PhysicInfo is larger than WCH's: it adds
// the 0x5ffd halfwords, the +140/+141 flags, height bounds and two extra
// vectors. Field names are descriptive placeholders.

class Box2DUserInfo {
public:
    ~Box2DUserInfo();
    static void Free(void* pointer);
};

struct b2Body {
    unsigned char unknown0[144];
    void* m_userData; // +144
};

class b2World {
public:
    void DestroyBody(b2Body* body);
};

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    T X, Y, Z;
};
} // namespace core
} // namespace glitch

typedef glitch::core::vector3d<float> vector3df;

struct PhysicInfo {
    void Reset(b2World* world);

    unsigned short unknown0;  // +0
    unsigned short unknown2;  // +2
    float unknown4;           // +4
    vector3df vector8;        // +8
    vector3df vector20;       // +20
    vector3df vector32;       // +32
    float unknown44;          // +44
    float unknown48;          // +48
    bool unknown52;           // +52
    int unknown56;            // +56
    int unknown60;            // +60
    float unknown64;          // +64
    vector3df vector68;       // +68
    unsigned short unknown80; // +80
    unsigned short unknown82; // +82
    unsigned short unknown84; // +84
    unsigned short unknown86; // +86
    bool unknown88;           // +88
    b2Body* bodies[12];       // +92
    bool onGround;            // +140
    bool wasOnGround;         // +141
    float minHeight;          // +144
    float maxHeight;          // +148
    vector3df vector152;      // +152
    vector3df vector164;      // +164
    unsigned char unknown176[24];
    bool unknown200;          // +200
};

void PhysicInfo::Reset(b2World* world)
{
    unknown0 = static_cast<unsigned short>(-1);
    unknown2 = 0x5ffd;
    unknown4 = 0.0f;
    vector8 = vector3df(0, 0, 0);
    vector20 = vector3df(0, 0, 0);
    vector32 = vector3df(0, 0, 0);
    unknown44 = 0.0f;
    unknown48 = 0.0f;
    unknown52 = false;
    vector68 = vector3df(0, 0, 0);
    unknown80 = static_cast<unsigned short>(-1);
    unknown82 = 0x5ffd;
    unknown84 = static_cast<unsigned short>(-1);
    unknown86 = 1;
    unknown88 = false;
    onGround = true;
    wasOnGround = true;
    minHeight = -999999.0f;
    maxHeight = 999999.0f;
    vector164 = vector3df(0, 0, 0);
    unknown200 = false;
    vector152 = vector3df(0, 0, 0);
    if (world) {
        for (int i = 0; i < 12; ++i) {
            if (bodies[i]) {
                Box2DUserInfo* info = static_cast<Box2DUserInfo*>(bodies[i]->m_userData);
                if (info) {
                    info->~Box2DUserInfo();
                    Box2DUserInfo::Free(info);
                    bodies[i]->m_userData = 0;
                }
                world->DestroyBody(bodies[i]);
                bodies[i] = 0;
            }
        }
    }
}
