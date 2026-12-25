// Car.cpp: one source for the retail translation unit Car.cpp (STT_FILE #13732),
// verified in per-TU mode (miami_tu_v1). It merges the bodies of the former
// per-function units (Car.cpp members, CarConstructors.cpp, CarCreateWheels.cpp,
// CarDestructors.cpp, CarDropSceneNode.cpp, CarGrabSceneNode.cpp,
// CarResetBodyPosition.cpp, CarSetupSceneNode.cpp and the Car rows of
// VehicleImpactSounds.cpp, VehicleSimpleQueries.cpp, VehicleSubclassLoadExplosion.cpp,
// VehicleSubclassWarmUp.cpp and VehicleExtraNodes.cpp) on one class view. Functions
// appear in retail address order. setupRenderLayer (retail 0x339a80) stays in its own
// unit: it matches only with -fno-tree-ch, which the other loops here reject. Not
// selected here yet: Car::UpdatePhysic.
//
// Reconstructed from Miami retail assembly. Car::WarmUp, ResetBodyPosition and
// CreateWheels adapt gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984
// (src/game/vehicles/Vehicle.cpp: Vehicle::WarmUp, ResetBodyPosition and the
// wheel-offset part of CreateWheels); the WCH MIT notice is retained at
// src/game/world/WCH-LICENSE.txt. The other bodies have no WCH counterpart and follow
// the Miami listing alone.
//
// Class view: one LevelObject (44 bytes, retail 52-entry vtable prefix), one Vehicle
// (LevelObject + marker base at +44; virtual slots in retail _ZTV7Vehicle order), Car
// (two scene-node pools after Vehicle) and one 72-byte VehicleWheel. Offsets are those
// of the retail loads and stores; gaps are unobserved padding. Only consumed members
// are declared; no complete object size is claimed. Car's first virtual, its
// destructor, is defined here, so this file emits _ZTV3Car as retail does (0x64f8f8).
//
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht 1.4.2 vector3d and min_/max_/clamp: partial value
// interfaces only, in the Miami glitch namespace.
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be clearly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.

extern "C" long lrand48();

// Bionic's rand() is lrand48().
static inline int rand()
{
    return (int)lrand48();
}

void* CustomAlloc(unsigned int size, const char* file, int line, int category);

inline void* operator new[](unsigned int, void* where) { return where; }

// ---------------------------------------------------------------------------
// glitch (Miami's Irrlicht derivative): partial value types and node interfaces.

extern "C" float sqrtf(float value);
extern "C" double sqrt(double value);
extern "C" float acosf(float value);

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;
};

namespace core {
template<class T>
inline const T& min_(const T& a, const T& b)
{
    return a < b ? a : b;
}

template<class T>
inline const T& max_(const T& a, const T& b)
{
    return a < b ? b : a;
}

template<class T>
inline const T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}

template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T>& operator*=(const T v)
    {
        X *= v;
        Y *= v;
        Z *= v;
        return *this;
    }
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T> operator*(const T v) const
    {
        return vector3d<T>(X * v, Y * v, Z * v);
    }
    vector3d<T> operator/(const T v) const
    {
        T i = (T)1.0 / v;
        return vector3d<T>(X * i, Y * i, Z * i);
    }
    T dotProduct(const vector3d<T>& other) const
    {
        return X * other.X + Y * other.Y + Z * other.Z;
    }
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d<T> operator-() const { return vector3d<T>(-X, -Y, -Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return (T)sqrt((double)(X * X + Y * Y + Z * Z)); }
    T getDistanceFrom(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLength();
    }
    vector3d<T>& normalize();

    T X;
    T Y;
    T Z;
};
typedef vector3d<float> vector3df;

class matrix4 {
public:
    const float& operator[](unsigned int index) const { return M[index]; }
    void rotateVect(vector3df& out, const vector3df& in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10];
    }

private:
    float M[16];
};

const float PI = 3.14159265359f;
const float RADTODEG = 180.0f / PI;
const float DEGTORAD = PI / 180.0f;

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion(const vector3df& vec) { set(vec.X, vec.Y, vec.Z); }
    quaternion operator*(const quaternion& other) const;
    quaternion& set(float x, float y, float z);
    quaternion& rotationFromTo(const vector3df& from, const vector3df& to);
    quaternion& fromAngleAxis(float angle, const vector3df& axis);
    void toEulerDegree(vector3df& euler) const;

    float X;
    float Y;
    float Z;
    float W;
};
} // namespace core

namespace video {
class IVideoDriver;
}

namespace collada {
class CColladaFactory;
}

namespace scene {
class ISceneNode;

class ITimelineController {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void setLoop(int loop);                                          // +0x40
};

class ISceneNodeAnimator {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual ITimelineController* getTimelineCtrl();                          // +0x44
};

// STLport-style animator list: the first node follows the sentinel.
struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* prev;
    ISceneNodeAnimator* element;
};

struct AnimatorList {
    AnimatorListNode* first;
};

class IMesh : public IReferenceCounted {};

class ISceneNode {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual const core::matrix4& getAbsoluteTransformation() const;          // +0x38
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void setVisible(bool visible);                                   // +0x48
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child);                                // +0x5c
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual const core::quaternion& getRotation() const;                     // +0x98
    virtual void setRotation(const core::quaternion& rotation);              // +0x9c
    virtual const core::vector3df& getPosition() const;                      // +0xa0
    virtual void setPosition(const core::vector3df& position);               // +0xa4
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46(int);                                                // +0xb8
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void setRenderLayer(int layer);                                  // +0xd4


    ISceneNode* getSceneNodeFromUID(const char* uid);
    const AnimatorList& getAnimators() const;
    core::vector3df getAbsolutePosition() const;
};
} // namespace scene
} // namespace glitch

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

// Shared header statics: the gearbox profiles (engine pitch range, shift speeds and gear powers).
namespace gameloft {
namespace vehicle {
namespace gear_profiles {

struct GearProfile {
    GearProfile(unsigned int gearCount, float minPitch, float maxPitch,
                const float* shiftSpeeds, const float* gearRatios)
        : gearCount(gearCount), minPitch(minPitch), maxPitch(maxPitch),
          shiftPitch(minPitch + (maxPitch - minPitch) * 0.2f),
          shiftSpeeds(shiftSpeeds), gearRatios(gearRatios) {}

    unsigned int gearCount;    // +0
    float minPitch;            // +4
    float maxPitch;            // +8
    float shiftPitch;          // +12
    const float* shiftSpeeds;  // +16
    const float* gearRatios;   // +20
};

static const float car0_gearChangeSpeeds[] = { 0.35f, 0.55f, 0.8f, 0.91f, 1.0f };
static const float car0_gearPowers[] = { 2.2f, 1.35f, 0.9f, 0.3f, 0.15f };
static const float car1_gearChangeSpeeds[] = { 0.4f, 0.6f, 0.8f, 0.92f, 1.0f };
static const float car1_gearPowers[] = { 1.5f, 1.2f, 0.8f, 0.6f, 0.1f };
static const float car2_gearChangeSpeeds[] = { 0.5f, 0.6f, 0.74f, 0.84f, 0.95f, 1.0f };
static const float car2_gearPowers[] = { 1.5f, 1.2f, 0.7f, 0.5f, 0.2f, 0.01f };
static const float truck1_gearChangeSpeeds[] = { 0.34f, 0.47f, 0.65f, 0.85f, 1.0f };
static const float truck1_gearPowers[] = { 1.5f, 1.3f, 0.9f, 0.5f, 0.15f };
static const float boat1_gearPowers[] = { 1.0f };
static const float boat2_gearChangeSpeeds[] = { 0.34f, 0.65f, 1.0f };
static const float boat2_gearPowers[] = { 1.5f, 1.3f, 0.9f };
static const float bike2_gearChangeSpeeds[] = { 0.5f, 0.75f, 0.88f, 1.0f };
static const float bike2_gearPowers[] = { 1.3f, 0.8f, 0.5f, 0.2f };

static const GearProfile car0(5, 0.28f, 1.2f, car0_gearChangeSpeeds, car0_gearPowers);
static const GearProfile car1(5, 0.28f, 1.0f, car1_gearChangeSpeeds, car1_gearPowers);
static const GearProfile car2(6, 0.28f, 1.0f, car2_gearChangeSpeeds, car2_gearPowers);
static const GearProfile truck1(5, 0.28f, 1.0f, truck1_gearChangeSpeeds, truck1_gearPowers);
static const GearProfile boat1(1, 0.28f, 2.0f, 0, boat1_gearPowers);
static const GearProfile boat2(3, 0.28f, 2.0f, boat2_gearChangeSpeeds, boat2_gearPowers);
static const GearProfile bike2(4, 0.28f, 1.0f, bike2_gearChangeSpeeds, bike2_gearPowers);
static const GearProfile profiles[] = { car0, car1, car2, truck1, boat1, boat2, bike2 };

}
}
}

typedef glitch::core::vector3df Vector3;

namespace boost {
template<class T> class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px != 0)
            px->drop();
    }
    T* px;
};
} // namespace boost

// ---------------------------------------------------------------------------
// Box2D (partial).

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x_, float y_) : x(x_), y(y_) {}
    void Set(float x_, float y_)
    {
        x = x_;
        y = y_;
    }
    float Length() const { return sqrtf(x * x + y * y); }
    float x;
    float y;
};

// The Box2D 2.0 operators: each fills a local through Set and returns it.
inline b2Vec2 operator+(const b2Vec2& a, const b2Vec2& b)
{
    b2Vec2 v;
    v.Set(a.x + b.x, a.y + b.y);
    return v;
}
inline b2Vec2 operator-(const b2Vec2& a, const b2Vec2& b)
{
    b2Vec2 v;
    v.Set(a.x - b.x, a.y - b.y);
    return v;
}
inline b2Vec2 b2Cross(float s, const b2Vec2& a)
{
    b2Vec2 v;
    v.Set(-s * a.y, s * a.x);
    return v;
}

class b2Body {
public:
    void SetXForm(const b2Vec2& position, float angle);
    b2Vec2 GetLinearVelocityFromWorldPoint(const b2Vec2& worldPoint) const
    {
        return m_linearVelocity + b2Cross(m_angularVelocity, worldPoint - m_center);
    }

    unsigned char unobserved0[4];
    b2Vec2 m_position;           // +4, m_xf.position
    unsigned char unobserved12[44 - 12];
    b2Vec2 m_center;             // +44, m_sweep.c
    unsigned char unobserved52[56 - 52];
    float m_angle;               // +56, m_sweep.a
    unsigned char unobserved60[64 - 60];
    b2Vec2 m_linearVelocity;     // +64
    float m_angularVelocity;     // +72
};

// ---------------------------------------------------------------------------
// Game services (partial interfaces).

class LevelObject;
class Trail;
class TireSmoke;
class Box2DUserInfo;
namespace Structs { struct Vehicle; }

class Character {
public:
    virtual void characterVirtual();

    bool isCurrentPlayer() const;
};

class PlayerBase {
public:
    virtual void playerBaseVirtual();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    int isSoundPlaying(int sound);
    int playEx(int sound, const Vector3* position, bool loop, float volume, int fadeMs, bool fade,
               float pitch, void (*callback)());
    void stop(int sound, int handle, float fadeMs);
    void fireAndForget(int sound, const Vector3* position, bool loop, int flags);
    void fireAndForget(int sound, const Vector3& position)
    {
        fireAndForget(sound, &position, false, 0);
    }

    unsigned char unobserved0[0x27c];
    bool positionalOverride;                        // +0x27c
};

class Player : public PlayerBase, public Character {
public:
    static Player* s_player;

    void addDistanceTravelled(float distance, int kind);
    void addCurrentDriftDistance(float distance);
    void addCurrentJumpDistance(float distance);
};

class Application {
public:
    static Application* GetInstance();
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    void* findOrCreatePool(const char* file, int count, glitch::collada::CColladaFactory* factory);
    bool manage(int poolID, LevelObject* owner, int category);
    glitch::scene::ISceneNode* grab(int pool, LevelObject* owner, int flags, void*** data);
    bool drop(int pool, glitch::scene::ISceneNode* node);
};

extern int gNumPooledSmoke;
extern int gNumPooledFire;

// The collision-mesh scene node cached by setupSceneNode.
class CollisionMeshSource {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual boost::intrusive_ptr<glitch::scene::IMesh> getCollisionMesh();   // +0xf8
};

class CollisionMesh {
public:
    void setMesh(boost::intrusive_ptr<glitch::scene::IMesh> mesh);
    void* mesh;
};

// ---------------------------------------------------------------------------
// LevelObject (partial): retail virtual order.

struct PhysicMaterial {
    unsigned char unobserved0[0x28];
    Vector3 normal;                                 // +0x28, ground normal
};

struct PhysicAttributes {
    unsigned char unobserved0[0x30];
    PhysicMaterial* material;                       // +0x30
};

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);       // 0
    virtual void dropSceneNode();
    virtual glitch::scene::ISceneNode* setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);                               // 5
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;                             // 10
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vector3 getTargetingOffset() const;                           // 15
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();                                           // 20
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vector3 GetPosition() const;                                  // 23 (+0x5c)
    virtual const glitch::core::quaternion& GetRotation() const;          // 24 (+0x60)
    virtual Vector3 GetRight() const;                                     // 25 (+0x64)
    virtual Vector3 GetFront() const;                                     // 26 (+0x68)
    virtual void SetPosition(const Vector3&);
    virtual void SetRotation(const Vector3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);                                    // 30
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;                                       // 35
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);                                             // 40
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual void clean();                                                 // 45
    virtual void applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);                     // 50
    virtual void playSFX(int);

    bool isEnabled() const;

    static unsigned char s_nodePoolID[256];

    unsigned short flags4;                          // +0x04, bit 0 = has a physics body
    unsigned char unobserved6[0x10 - 0x06];
    glitch::scene::ISceneNode* sceneNode;           // +0x10
    unsigned char unobserved14[0x18 - 0x14];
    PhysicAttributes* physics;                      // +0x18
    unsigned char unobserved1c[0x24 - 0x1c];
    unsigned char objectType;                       // +0x24, index into s_nodePoolID
    unsigned char unobserved25[0x2c - 0x25];
};

class MarkerInterface {
public:
    virtual int getMarkerType() = 0;
};

// One wheel record (72 bytes).
struct VehicleWheel {
    glitch::scene::ISceneNode* node;            // +0x00, wheel dummy node
    glitch::scene::ISceneNode* tireNode;        // +0x04, pooled wheel / skid node
    unsigned char unobserved08[0x0c - 0x08];
    Vector3 position;                           // +0x0c, world position
    Vector3 offset;                             // +0x18, body-space position
    float groundHeight;                         // +0x24
    float height;                               // +0x28
    unsigned char unobserved2c[0x30 - 0x2c];
    float spin;                                 // +0x30
    bool onGround;                              // +0x34
    unsigned char unobserved35[0x38 - 0x35];
    float load;                                 // +0x38
    float suspension;                           // +0x3c
    unsigned char unobserved40[0x48 - 0x40];
};

// The same record as Car::Car initializes it.
struct WheelInfo
{
    WheelInfo()
        : node(0), skidNode(0), touching(false),
          f0c(0.0f), f10(0.0f), f14(0.0f), f18(0.0f), f1c(0.0f),
          f20(0.0f), f24(0.0f), f28(0.0f), f2c(0.0f), f30(0.0f),
          skidding(false), f38(0.0f), f3c(0.0f), f40(0.0f), surface(0)
    {
    }

    void reset()
    {
        node = 0;
        skidNode = 0;
        touching = false;
        f0c = 0.0f; f10 = 0.0f; f14 = 0.0f; f18 = 0.0f; f1c = 0.0f;
        f20 = 0.0f; f24 = 0.0f; f28 = 0.0f; f2c = 0.0f; f30 = 0.0f;
        skidding = false;
        f40 = 0.0f;
        f3c = 0.0f;
        f38 = 0.0f;
        surface = 0;
    }

    glitch::scene::ISceneNode* node;        // 0x00
    glitch::scene::ISceneNode* skidNode;    // 0x04
    bool touching;                          // 0x08
    float f0c, f10, f14, f18, f1c, f20, f24, f28, f2c, f30;
    bool skidding;                          // 0x34
    float f38, f3c, f40;
    int surface;                            // 0x44
};

// ---------------------------------------------------------------------------
// Vehicle (partial): virtual slots in retail _ZTV7Vehicle order.

class Vehicle : public LevelObject, public MarkerInterface {
public:
    Vehicle();

    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual ~Vehicle();
    virtual void setProperty(int, int);
    virtual glitch::scene::ISceneNode* setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual int getProperty(int) const;
    virtual Vector3 getTargetingOffset() const;
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual void SetPosition(const Vector3&);
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    // Header-inline: retail keeps the WEAK copy emitted with this file's vtable.
    virtual void* getSkinMesh() { return skinMesh; }
    virtual void* getBoundingBox();
    virtual void Update(int);
    virtual void disable();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void SetRotation(const glitch::core::quaternion& rotation);
    virtual void Stop();
    virtual void enable();
    virtual void init();
    virtual void clean();
    virtual void debug(glitch::video::IVideoDriver* driver);
    virtual void UpdateCarSounds();                         // 52
    virtual int getSmallImpactSound() { return s_smallImpactSounds[rand() % 3]; }
    virtual int getMediumImpactSound() { return s_mediumImpactSounds[rand() % 3]; }
    virtual int getHardImpactSound() { return s_hardImpactSounds[rand() % 3]; }     // 55
    virtual void menuCleanup();
    virtual void Load(const Structs::Vehicle&);
    virtual void loadExtraNodeElements();
    virtual int getClosestEntryPoint(const Character&);
    virtual void startDriving();                            // 60
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int);
    virtual int getLeftEnterAnimation() const = 0;
    virtual int getRightEnterAnimation() const = 0;
    virtual int getLeftExitAnimation() const = 0;           // 65
    virtual int getRightExitAnimation() const = 0;
    virtual void spinWheels(float);
    virtual void turn(bool left, float amount);
    virtual void motionPitch(float);
    virtual void step();                                    // 70
    virtual void stepPhysic();
    virtual void CreateWheels(Box2DUserInfo*);
    virtual void DestroyWheels();
    virtual void ResetBodyPosition();
    virtual bool isDoorClear(bool leftDoor, b2Body* body);  // 75
    virtual void cleanTargets();
    virtual bool hasDoors() const = 0;
    virtual bool hasWheels() const { return true; }
    virtual bool shouldOverrideCharacterTurn() const;
    virtual bool shouldOverrideCharacterLean() const;       // 80
    virtual float getTurnIntensity() const;
    virtual bool turningRight() const;
    virtual void _processAccel(int);
    virtual void _processBrake(int time);
    virtual void _processReverse(int);                      // 85
    virtual void _applyStopCondition();
    virtual void _handleDestruction(int);
    virtual void _setFire(int);
    virtual void loadExplosion() = 0;
    virtual void UpdatePhysic(float) = 0;                   // 90
    virtual void UpdateCarTireTrails(int, int);
    virtual Trail** getTrails() const;
    virtual TireSmoke** getTireSmoke() const;
    virtual int getMarkerType();
    virtual bool isDoorOpened(bool left) const;             // 95
    virtual bool isDoorOpening(bool left) const;
    virtual void collision(Vector3, int, Vehicle*);
    virtual int getImpactSound(float force, int material, Vehicle* other);
    virtual void respondToCollision(const Vector3&, float) = 0;
    virtual float getMaxSpeed() const;                      // 100

    Character* getDriver() const { return driver; }
    void loadExplosion(const char* animation);
    void enableSkinning(bool enabled);
    void enableBackfaceCulling(bool enabled);
    void toggleInterior(bool visible);
    void CreateBody();
    void resetPreviousPos();
    void _setYaw(float radians);
    bool isAirborne() const;
    bool hasAWheelDown() const;
    bool isCompletelyGrounded() const;
    void _adjustEnginePitch(unsigned int gear);
    // The two loop-sound helpers are inline in retail; their names are not from the game.
    void stopSfx(int sound, bool& stopping)
    {
        if (!stopping) {
            stopping = true;
            SoundManager::getInstance()->stop(sound, -1, 500.0f);
        }
    }
    void updateLoopSfx(int soundId, bool active, bool& stopping)
    {
        const int playing = SoundManager::getInstance()->isSoundPlaying(soundId);
        if (!playing)
            stopping = false;
        if (!active) {
            if (playing)
                stopSfx(soundId, stopping);
        } else if (!playing) {
            SoundManager* sound = SoundManager::getInstance();
            sound->positionalOverride = true;
            sound->playEx(soundId, 0, true, 1.0f, 0, true, 1.0f, 0);
            sound->positionalOverride = false;
        } else if (wasAirborne) {
            stopSfx(soundId, stopping);
        }
    }

    static const int s_smallImpactSounds[3];
    static const int s_mediumImpactSounds[3];
    static const int s_hardImpactSounds[3];

    unsigned char unobserved30[0x3c - 0x30];
    Vector3 basisY;                                 // +0x3c
    Vector3 basisX;                                 // +0x48
    unsigned char unobserved54[0x64 - 0x54];
    int controlMode;                                // +0x64
    unsigned char unobserved68[0x6c - 0x68];
    bool field6c;                                   // +0x6c, set by Car::Car
    unsigned char unobserved6d[0x78 - 0x6d];
    float rotationZ;                                // +0x78
    float rotationX;                                // +0x7c
    float rotationY;                                // +0x80
    int wheelCount;                                 // +0x84
    VehicleWheel* wheels;                           // +0x88
    unsigned char unobserved8c[0x98 - 0x8c];
    unsigned int mass;                              // +0x98
    unsigned char unobserved9c[0xf0 - 0x9c];
    float suspensionUp;                             // +0xf0
    float suspensionDown;                           // +0xf4
    unsigned char unobservedf8[0xfc - 0xf8];
    unsigned int wheelSpacing;                      // +0xfc
    unsigned char unobserved100[0x128 - 0x100];
    Vector3 previousVelocity;                       // +0x128
    Vector3 velocity;                               // +0x134
    unsigned char unobserved140[0x160 - 0x140];
    glitch::scene::ISceneNode* skinMesh;            // +0x160, body morpher skin
    glitch::scene::ISceneNode* interior;            // +0x164
    unsigned char unobserved168[0x174 - 0x168];
    bool turnLeft;                                  // +0x174
    unsigned char unobserved175[0x178 - 0x175];
    float turnAmount;                               // +0x178
    unsigned char unobserved17c[0x180 - 0x17c];
    unsigned int flags;                             // +0x180
    unsigned char unobserved184[0x1a8 - 0x184];
    bool noLandingSound;                            // +0x1a8
    unsigned char unobserved1a9[0x210 - 0x1a9];
    Vector3 previousPosition;                       // +0x210
    unsigned char unobserved21c;
    bool jumping;                                   // +0x21d
    unsigned char unobserved21e[0x224 - 0x21e];
    bool wasAirborne;                               // +0x224
    unsigned char unobserved225[0x238 - 0x225];
    Vector3 bodyOffset;                             // +0x238
    Vector3 transformedOffset;                      // +0x244
    b2Body* body;                                   // +0x250
    unsigned char unobserved254[0x264 - 0x254];
    float driftAmount;                              // +0x264
    float steeringAngle;                            // +0x268
    float groundHeight;                             // +0x26c
    glitch::scene::ISceneNode* enabledSceneNode;    // +0x270
    unsigned char unobserved274[0x278 - 0x274];
    glitch::scene::ISceneNode* skinNode;            // +0x278, root node
    glitch::scene::ISceneNode* bodyNode;            // +0x27c, pooled light node
    Character* driver;                              // +0x280
    float distanceSQ;                               // +0x284
    float accelerationSQ;                           // +0x288
    unsigned char unobserved28c[0x344 - 0x28c];
    CollisionMeshSource* collisionSource;           // +0x344
    CollisionMesh collisionMesh;                    // +0x348
    unsigned char unobserved34c[0x390 - 0x34c];
    bool skidSoundStopping;                         // +0x390
    bool burnoutSoundStopping;                      // +0x391
    unsigned char unobserved392[0x3d8 - 0x392];
    float spinAngle;                                // +0x3d8
    unsigned char unobserved3dc[0x3fc - 0x3dc];
    float resetDistance;                            // +0x3fc
    unsigned char unobserved400[0x41c - 0x400];
};

// ---------------------------------------------------------------------------
// Car.

static const char kCarExplosionAnimation[] __attribute__((section(".rodata._ZL22kCarExplosionAnimation"))) = "./anim_car_explode.bdae";

class Car : public Vehicle {
public:
    Car();
    virtual ~Car();
    virtual glitch::scene::ISceneNode* grabSceneNode(int type, void*** data);
    virtual void dropSceneNode();
    virtual glitch::scene::ISceneNode* setupSceneNode(int index, glitch::scene::ISceneNode* node, int flags, void** nodes);
    virtual void WarmUp();
    virtual void loadExtraNodeElements();
    virtual void playDriveSfx(unsigned int);
    virtual int getLeftEnterAnimation() const;
    virtual int getRightEnterAnimation() const;
    virtual int getLeftExitAnimation() const;
    virtual int getRightExitAnimation() const;
    virtual void spinWheels(float speed);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateWheels(Box2DUserInfo* info);
    virtual void ResetBodyPosition();
    virtual bool hasDoors() const;
    // Header-inline: retail binds it WEAK.
    virtual void loadExplosion() { Vehicle::loadExplosion(kCarExplosionAnimation); }
    virtual void UpdatePhysic(float dt);
    virtual void respondToCollision(const Vector3& normal, float force);

    int wheelPool;                                  // +0x41c, -1 when unused
    int bodyPool;                                   // +0x420, -1 when unused
};

// Scene-node UIDs and pooled-effect files. Retail keeps each string in its own place.
static const char kWheelFrontLeftNode[] __attribute__((section(".rodata._ZL19kWheelFrontLeftNode"))) = "wheel_front_left-node";
static const char kWheelFrontRightNode[] __attribute__((section(".rodata._ZL20kWheelFrontRightNode"))) = "wheel_front_right-node";
static const char kWheelBackLeftNode[] __attribute__((section(".rodata._ZL18kWheelBackLeftNode"))) = "wheel_back_left-node";
static const char kWheelBackRightNode[] __attribute__((section(".rodata._ZL19kWheelBackRightNode"))) = "wheel_back_right-node";
static const char kInteriorNode[] __attribute__((section(".rodata._ZL13kInteriorNode"))) = "interior-node";
static const char kRootNode[] __attribute__((section(".rodata._ZL9kRootNode"))) = "root-node";
static const char kBodyMorpherNode[] __attribute__((section(".rodata._ZL16kBodyMorpherNode"))) = "car_body-mesh-morpher-skin";
static const char kCollisionMeshNode[] __attribute__((section(".rodata._ZL18kCollisionMeshNode"))) = "collision-mesh";
static const char kLightSuvCopFile[] __attribute__((section(".rodata._ZL16kLightSuvCopFile"))) = "./light_car_suv_cop.bdae";
static const char kLightPoliceRichFile[] __attribute__((section(".rodata._ZL20kLightPoliceRichFile"))) = "./light_car_police_rich.bdae";
static const char kLightSuvFbiFile[] __attribute__((section(".rodata._ZL16kLightSuvFbiFile"))) = "./light_car_suv_fbi.bdae";
static const char kLightBearcatFile[] __attribute__((section(".rodata._ZL17kLightBearcatFile"))) = "./light_car_bearcat.bdae";
static const char kSmokeFile[] __attribute__((section(".rodata._ZL10kSmokeFile"))) = "./p_smoke_01.bdae";

// ---------------------------------------------------------------------------
// Definitions, in retail address order.

// setupRenderLayer (0x339a80) stays in unit setup-render-layer: it matches only with -fno-tree-ch.
void setupRenderLayer(glitch::scene::ISceneNode* node, int layer);

bool Car::hasDoors() const
{
    return true;
}

int Car::getLeftEnterAnimation() const
{
    return 149;
}

int Car::getRightEnterAnimation() const
{
    return 150;
}

int Car::getLeftExitAnimation() const
{
    return 151;
}

int Car::getRightExitAnimation() const
{
    return 152;
}

// Turns the four wheel nodes. Each back wheel follows the speed of the body at its own contact point;
// the front pair shares the speed at the midpoint and adds the steering rotation. The direction is
// reversed unless the control mode is 3.
void Car::spinWheels(float dt)
{
    distanceSQ += velocity.getLengthSQ();
    accelerationSQ += velocity.getLengthSQ() - previousVelocity.getLengthSQ();

    Vector3 euler;
    wheels[2].node->getRotation().toEulerDegree(euler);
    euler *= glitch::core::DEGTORAD;
    wheels[2].node->setRotation(glitch::core::quaternion(euler + Vector3(
        (controlMode != 3 ? -1.0f : 1.0f)
            * body->GetLinearVelocityFromWorldPoint(b2Vec2(wheels[2].position.X / 100.0f, wheels[2].position.Y / 100.0f)).Length()
            / 25.0f * dt / 16.666666f,
        0.0f, 0.0f)));
    wheels[3].node->getRotation().toEulerDegree(euler);
    euler *= glitch::core::DEGTORAD;
    wheels[3].node->setRotation(glitch::core::quaternion(euler + Vector3(
        (controlMode != 3 ? -1.0f : 1.0f)
            * body->GetLinearVelocityFromWorldPoint(b2Vec2(wheels[3].position.X / 100.0f, wheels[3].position.Y / 100.0f)).Length()
            / 25.0f * dt / 16.666666f,
        0.0f, 0.0f)));
    spinAngle += (controlMode != 3 ? -1.0f : 1.0f)
        * body->GetLinearVelocityFromWorldPoint(b2Vec2((wheels[0].position.X + wheels[1].position.X) * 0.5f / 100.0f,
                                                       (wheels[0].position.Y + wheels[1].position.Y) * 0.5f / 100.0f)).Length()
        / 25.0f * dt / 16.666666f;

    glitch::core::quaternion steering;
    glitch::core::quaternion spin;
    steering.fromAngleAxis(-steeringAngle, Vector3(0.0f, 0.0f, 1.0f));
    spin.fromAngleAxis(spinAngle, Vector3(1.0f, 0.0f, 0.0f));
    if (velocity.getLengthSQ() > 0.0f || getDriver() == Player::s_player) {
        wheels[0].node->setRotation(steering * spin);
        wheels[1].node->setRotation(steering * spin);
    } else {
        wheels[0].node->setRotation(spin);
        wheels[1].node->setRotation(spin);
    }
}

// Only for the player's car: updates the skid sound (299) and the sound for spinning rear wheels
// (282), plays the landing sound and adjusts the engine pitch above gear 1.
void Car::playDriveSfx(unsigned int gear)
{
    const bool enabled = (flags & 0x10) && getDriver() == Player::s_player;
    if (!enabled)
        return;
    updateLoopSfx(299, driftAmount > 0.0f && isCompletelyGrounded(), skidSoundStopping);
    updateLoopSfx(282, (flags & 2) && (wheels[2].onGround || wheels[3].onGround) && controlMode == 1, burnoutSoundStopping);
    if (isAirborne() && !noLandingSound)
        wasAirborne = true;
    if (wasAirborne && hasAWheelDown()) {
        wasAirborne = false;
        SoundManager::getInstance()->fireAndForget(getSmallImpactSound(), GetPosition());
    }
    if (gear > 1)
        _adjustEnginePitch(gear);
}

void Car::ResetBodyPosition()
{
    if (!isEnabled())
        return;
    glitch::core::vector3df rotation;
    GetRotation().toEulerDegree(rotation);
    body->SetXForm(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f),
        rotation.Z * -0.017453292f);
    resetPreviousPos();
    VehicleWheel* wheel = wheels;
    if (wheel[0].node) {
        VehicleWheel& frontLeft = wheel[0];
        VehicleWheel& frontRight = wheel[1];
        VehicleWheel& rearLeft = wheel[2];
        VehicleWheel& rearRight = wheel[3];
        const glitch::core::vector3df front = frontLeft.node->getPosition();
        frontLeft.offset = glitch::core::vector3df(front.X, front.Y, 0.0f);
        frontRight.offset = glitch::core::vector3df(-front.X, front.Y, 0.0f);
        const glitch::core::vector3df rear = wheels[2].node->getPosition();
        rearLeft.offset = glitch::core::vector3df(rear.X, rear.Y, 0.0f);
        rearRight.offset = glitch::core::vector3df(-rear.X, rear.Y, 0.0f);
        bodyOffset = (frontLeft.offset + frontRight.offset + rearLeft.offset + rearRight.offset) * 0.25f;
    }
    resetDistance = 1000.0f;
}

void Car::dropSceneNode()
{
    Vehicle::dropSceneNode();
    SceneNodeManager* manager = SceneNodeManager::getInstance();
    if (bodyNode)
        manager->drop(bodyPool, bodyNode);
    for (int i = 0; i < wheelCount; ++i)
        manager->drop(wheelPool, wheels[i].tireNode);
}

void Car::loadExtraNodeElements()
{
    Application::GetInstance();
    wheels[0].node = sceneNode->getSceneNodeFromUID(kWheelFrontLeftNode);
    wheels[1].node = sceneNode->getSceneNodeFromUID(kWheelFrontRightNode);
    wheels[2].node = sceneNode->getSceneNodeFromUID(kWheelBackLeftNode);
    wheels[3].node = sceneNode->getSceneNodeFromUID(kWheelBackRightNode);
    if (wheelPool >= 0)
    {
        for (int i = 0; i < wheelCount; i++)
        {
            wheels[i].tireNode = SceneNodeManager::getInstance()->grab(wheelPool, 0, 0, 0);
            wheels[i].tireNode->setVisible(false);
        }
    }
    interior = sceneNode->getSceneNodeFromUID(kInteriorNode);
    skinNode = sceneNode->getSceneNodeFromUID(kRootNode);
    skinMesh = sceneNode->getSceneNodeFromUID(kBodyMorpherNode);
    toggleInterior(false);
}

glitch::scene::ISceneNode* Car::setupSceneNode(int index, glitch::scene::ISceneNode* node, int flags, void** nodes)
{
    glitch::scene::ISceneNode* result = Vehicle::setupSceneNode(index, node, flags, nodes);
    Application::GetInstance();

    nodes[17] = node->getSceneNodeFromUID(kWheelFrontLeftNode);
    setupRenderLayer(node->getSceneNodeFromUID(kWheelFrontLeftNode), 151);
    nodes[18] = node->getSceneNodeFromUID(kWheelFrontRightNode);
    setupRenderLayer(node->getSceneNodeFromUID(kWheelFrontRightNode), 151);
    nodes[19] = node->getSceneNodeFromUID(kWheelBackLeftNode);
    setupRenderLayer(node->getSceneNodeFromUID(kWheelBackLeftNode), 151);
    nodes[20] = node->getSceneNodeFromUID(kWheelBackRightNode);
    setupRenderLayer(node->getSceneNodeFromUID(kWheelBackRightNode), 151);
    nodes[21] = node->getSceneNodeFromUID(kInteriorNode);
    setupRenderLayer(node->getSceneNodeFromUID(kInteriorNode), 151);

    nodes[11] = node->getSceneNodeFromUID(kRootNode);
    nodes[22] = node->getSceneNodeFromUID(kBodyMorpherNode);
    if (node->getSceneNodeFromUID(kBodyMorpherNode))
        node->getSceneNodeFromUID(kBodyMorpherNode)->setRenderLayer(151);
    nodes[24] = node->getSceneNodeFromUID(kCollisionMeshNode);
    glitch::scene::ISceneNode* collision = node->getSceneNodeFromUID(kCollisionMeshNode);
    if (collision)
        collision->setVisible(false);

    const unsigned char model = objectType;
    if (model == 61)
        nodes[25] = SceneNodeManager::getInstance()->findOrCreatePool(kLightSuvCopFile, gNumPooledFire, 0);
    else if (model == 60)
        nodes[25] = SceneNodeManager::getInstance()->findOrCreatePool(kLightPoliceRichFile, gNumPooledFire, 0);
    else if (model == 92)
        nodes[25] = SceneNodeManager::getInstance()->findOrCreatePool(kLightSuvFbiFile, gNumPooledFire, 0);
    else if (model == 191 || model == 192)
        nodes[25] = SceneNodeManager::getInstance()->findOrCreatePool(kLightBearcatFile, gNumPooledFire, 0);
    else
        nodes[25] = (void*)-1;
    nodes[23] = SceneNodeManager::getInstance()->findOrCreatePool(kSmokeFile, gNumPooledSmoke, 0);
    return result;
}

glitch::scene::ISceneNode* Car::grabSceneNode(int type, void***)
{
    void** info;
    glitch::scene::ISceneNode* const result = Vehicle::grabSceneNode(type ? type : 26, &info);
    wheels[0].node = (glitch::scene::ISceneNode*)info[17];
    wheels[1].node = (glitch::scene::ISceneNode*)info[18];
    wheels[2].node = (glitch::scene::ISceneNode*)info[19];
    wheels[3].node = (glitch::scene::ISceneNode*)info[20];
    interior = (glitch::scene::ISceneNode*)info[21];
    skinMesh = (glitch::scene::ISceneNode*)info[22];
    collisionSource = (CollisionMeshSource*)info[24];
    if (collisionSource)
        collisionMesh.setMesh(collisionSource->getCollisionMesh());
    bodyPool = (int)info[25];
    if (bodyPool != -1) {
        bodyNode = SceneNodeManager::getInstance()->grab(bodyPool, 0, 0, 0);
        bodyNode->setVisible(false);
        skinNode->addChild(bodyNode);
    }
    wheelPool = (int)info[23];
    for (int i = 0; i < wheelCount; ++i) {
        wheels[i].tireNode = SceneNodeManager::getInstance()->grab(wheelPool, 0, 0, 0);
        wheels[i].tireNode->setVisible(false);
        glitch::scene::ITimelineController* timeline = wheels[i].tireNode->getAnimators().first->element->getTimelineCtrl();
        if (timeline)
            timeline->setLoop(0);
        wheels[i].node->addChild(wheels[i].tireNode);
        wheels[i].tireNode->setPosition(glitch::core::vector3df(0.0f, 0.0f, -(float)(wheelSpacing >> 1)));
        wheels[i].tireNode->slot46(0);
        const glitch::core::vector3df position = wheels[i].tireNode->getAbsolutePosition();
    }
    enableSkinning(false);
    enableBackfaceCulling(true);
    toggleInterior(false);
    if (flags4 & 1)
        CreateBody();
    return result;
}

void Car::WarmUp()
{
    LevelObject::WarmUp();
    if (s_nodePoolID[objectType] != 0xff) {
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        manager->manage(s_nodePoolID[objectType], this, 26);
    }
}

Car::~Car()
{
}

Car::Car()
{
    wheelPool = -1;
    bodyPool = -1;
    field6c = true;
    wheelCount = 4;
    WheelInfo* const created = new (CustomAlloc(wheelCount * sizeof(WheelInfo),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Car.cpp", 38, 2)) WheelInfo[wheelCount];
    wheels = reinterpret_cast<VehicleWheel*>(created);
    for (int i = 0; i < wheelCount; i++)
        reinterpret_cast<WheelInfo*>(wheels)[i].reset();
}

void Car::respondToCollision(const Vector3& normal, float force)
{
    const Vector3 forwardVector = GetFront();
    const float forward = (normal / force).dotProduct(forwardVector);
    const Vector3 sideVector = GetRight();
    const float side = (normal / force).dotProduct(sideVector);
    {
        VehicleWheel& wheel = wheels[0];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp((side - forward) * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel& wheel = wheels[1];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp((-forward - side) * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel& wheel = wheels[2];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp((forward + side) * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel& wheel = wheels[3];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp((forward - side) * force * 15.0f, 0.0f, 700.0f);
    }
    wheels[0].onGround = false;
    wheels[1].onGround = false;
    wheels[2].onGround = false;
    wheels[3].onGround = false;
}

// Places the scene node after a physics step: the position follows the body and the mean wheel height,
// the rotation follows the slope through the four wheel positions. Adapted from West Coast Hustle's
// Vehicle::stepPhysic. The player's distance counters are updated at the end.
void Car::stepPhysic()
{
    const VehicleWheel& wheel0 = wheels[0];
    const VehicleWheel& wheel1 = wheels[1];
    const VehicleWheel& wheel2 = wheels[2];
    const VehicleWheel& wheel3 = wheels[3];
    sceneNode->getAbsoluteTransformation().rotateVect(transformedOffset, bodyOffset);
    Vector3 position(body->m_position.x * 100.0f, body->m_position.y * 100.0f,
        (wheel0.position.Z + wheel1.position.Z + wheel2.position.Z + wheel3.position.Z) / (float)wheelCount
            - transformedOffset.Z);
    Vector3 forward = (wheel1.position + wheel0.position) * 0.5f - (wheel3.position + wheel2.position) * 0.5f;
    Vector3 right = (wheel1.position + wheel3.position) * 0.5f - (wheel0.position + wheel2.position) * 0.5f;
    forward.normalize();
    right.normalize();
    Vector3 normal(
        -forward.Y * right.Z + forward.Z * right.Y,
        -forward.Z * right.X + right.Z * forward.X,
        right.Y * -forward.X + forward.Y * right.X);
    normal.normalize();
    if (__builtin_fabsf(forward.Z) > 0.95f) {
        wheels[0].onGround = false;
        wheels[1].onGround = false;
        wheels[2].onGround = false;
        wheels[3].onGround = false;
        resetDistance = 1000.0f;
    }
    Vector3 flatForward(forward);
    Vector3 flatRight(right);
    flatForward.Z = 0.0f;
    flatRight.Z = 0.0f;
    flatForward.normalize();
    flatRight.normalize();
    float forwardAngle = acosf(glitch::core::clamp(flatForward.dotProduct(forward), -1.0f, 1.0f));
    float rightAngle = acosf(glitch::core::clamp(flatRight.dotProduct(right), -1.0f, 1.0f));
    if (Vector3(0.0f, 0.0f, 1.0f).dotProduct(forward) < 0.0f)
        forwardAngle = -forwardAngle;
    if (Vector3(0.0f, 0.0f, 1.0f).dotProduct(right) < 0.0f)
        rightAngle = -rightAngle;
    glitch::core::quaternion yaw;
    glitch::core::quaternion pitch;
    glitch::core::quaternion roll;
    yaw.fromAngleAxis(rotationZ * glitch::core::DEGTORAD, Vector3(0.0f, 0.0f, 1.0f));
    pitch.fromAngleAxis(forwardAngle, Vector3(1.0f, 0.0f, 0.0f));
    roll.fromAngleAxis(-rightAngle, Vector3(0.0f, 1.0f, 0.0f));
    sceneNode->setRotation(yaw * pitch * roll);
    sceneNode->setPosition(position);
    sceneNode->slot46(0);
    if (getDriver() == Player::s_player) {
        const float distance = position.getDistanceFrom(previousPosition);
        Player::s_player->addDistanceTravelled(distance, 1);
        if (driftAmount > 0.0f)
            Player::s_player->addCurrentDriftDistance(distance);
        if (jumping)
            Player::s_player->addCurrentJumpDistance(distance);
    }
    previousPosition = position;
}

void Car::CreateWheels(Box2DUserInfo*)
{
    VehicleWheel* wheel = wheels;
    if (wheel[0].node) {
        VehicleWheel& frontLeft = wheel[0];
        VehicleWheel& frontRight = wheel[1];
        VehicleWheel& rearLeft = wheel[2];
        VehicleWheel& rearRight = wheel[3];
        const glitch::core::vector3df front = frontLeft.node->getPosition();
        frontLeft.offset = glitch::core::vector3df(front.X, front.Y, 0.0f);
        frontRight.offset = glitch::core::vector3df(-front.X, front.Y, 0.0f);
        const glitch::core::vector3df rear = wheels[2].node->getPosition();
        rearLeft.offset = glitch::core::vector3df(rear.X, rear.Y, 0.0f);
        rearRight.offset = glitch::core::vector3df(-rear.X, rear.Y, 0.0f);
        bodyOffset = (frontLeft.offset + frontRight.offset + rearLeft.offset + rearRight.offset)
            / static_cast<float>(wheelCount);
    }
}

static inline Vector3 upVector(const glitch::core::matrix4& matrix)
{
    return Vector3(matrix[8], matrix[9], matrix[10]);
}

// One frame of the car: load transfer moves the four suspension offsets, their differences tilt the body,
// and the shadow is laid on the ground normal. Adapted from West Coast Hustle's Vehicle::step.
void Car::step()
{
    if (!isEnabled())
        return;
    if (driver && driver->isCurrentPlayer())
        UpdateCarTireTrails(1, 192);
    flags &= ~15u;
    turnLeft = false;
    turnAmount = 0.0f;
    previousVelocity = velocity;
    velocity = Vector3(body->m_linearVelocity.x, body->m_linearVelocity.y, velocity.Z);
    rotationZ = body->m_angle * -glitch::core::RADTODEG;
    _setYaw(rotationZ * glitch::core::DEGTORAD);

    const Vector3 delta = velocity - previousVelocity;
    const float m = mass;
    const float weight = m * 1600.0f * 9.8f;
    const float damping = m * delta.dotProduct(basisY) * 5.0f * 5000.0f;
    const float front = (weight - damping) * 0.5f;
    const float rear = (weight + damping) * 0.5f;
    const float lateral = m * delta.dotProduct(basisX) * 5000.0f / (m * 9.8f * 2560000.0f);
    const float left = lateral + 0.0003125f;
    const float stiffness = suspensionDown + suspensionUp;
    const float load1 = wheels[1].load + (0.0003125f - lateral) * front / -9.8f;
    const float shift1 = stiffness * load1 / m / 3.0f;
    const float load2 = wheels[2].load + rear * left / -9.8f;
    const float shift2 = stiffness * load2 / m / 3.0f;
    const float load3 = wheels[3].load + rear * (0.0003125f - lateral) / -9.8f;
    const float shift3 = stiffness * load3 / m / 3.0f;
    const float load0 = wheels[0].load + left * front / -9.8f;
    wheels[0].suspension += load0 * stiffness / m / 3.0f;
    wheels[1].suspension += shift1;
    wheels[2].suspension += shift2;
    wheels[3].suspension += shift3;
    wheels[0].suspension = glitch::core::clamp(wheels[0].suspension, -suspensionDown, suspensionUp);
    wheels[1].suspension = glitch::core::clamp(wheels[1].suspension, -suspensionDown, suspensionUp);
    wheels[2].suspension = glitch::core::clamp(wheels[2].suspension, -suspensionDown, suspensionUp);
    wheels[3].suspension = glitch::core::clamp(wheels[3].suspension, -suspensionDown, suspensionUp);

    Vector3 forward = (wheels[0].position + upVector(sceneNode->getAbsoluteTransformation()) * wheels[0].suspension
                          + wheels[1].position
                          + upVector(sceneNode->getAbsoluteTransformation()) * wheels[1].suspension) * 0.5f
        - (wheels[2].position + upVector(sceneNode->getAbsoluteTransformation()) * wheels[2].suspension
              + wheels[3].position
              + upVector(sceneNode->getAbsoluteTransformation()) * wheels[3].suspension) * 0.5f;
    forward.normalize();
    Vector3 side = (wheels[1].position + upVector(sceneNode->getAbsoluteTransformation()) * wheels[1].suspension
                       + wheels[3].position
                       + upVector(sceneNode->getAbsoluteTransformation()) * wheels[3].suspension) * 0.5f
        - (wheels[0].position + upVector(sceneNode->getAbsoluteTransformation()) * wheels[0].suspension
              + wheels[2].position
              + upVector(sceneNode->getAbsoluteTransformation()) * wheels[2].suspension) * 0.5f;
    side.normalize();
    const VehicleWheel& wheel0 = wheels[0];
    const VehicleWheel& wheel1 = wheels[1];
    const VehicleWheel& wheel2 = wheels[2];
    const VehicleWheel& wheel3 = wheels[3];
    Vector3 flatForward = (wheel0.position + wheel1.position) * 0.5f - (wheel2.position + wheel3.position) * 0.5f;
    Vector3 flatSide = (wheel1.position + wheel3.position) * 0.5f - (wheel0.position + wheel2.position) * 0.5f;
    flatForward.normalize();
    flatSide.normalize();
    Vector3 normal(
        -flatForward.Y * flatSide.Z + flatForward.Z * flatSide.Y,
        -flatForward.Z * flatSide.X + flatSide.Z * flatForward.X,
        flatSide.Y * -flatForward.X + flatForward.Y * flatSide.X);
    normal.normalize();
    rotationX = -acosf(glitch::core::clamp(forward.dotProduct(flatForward), -1.0f, 1.0f));
    rotationY = acosf(glitch::core::clamp(side.dotProduct(flatSide), -1.0f, 1.0f));
    if (normal.dotProduct(forward) < 0.0f)
        rotationX = -rotationX;
    if (normal.dotProduct(side) < 0.0f)
        rotationY = -rotationY;

    if (!isDead()) {
        skinNode->setPosition(Vector3(0.0f, 0.0f,
            (wheels[0].suspension + wheels[1].suspension + wheels[2].suspension + wheels[3].suspension) / 4.0f));
        skinNode->setRotation(glitch::core::quaternion(Vector3(-rotationX, -rotationY, 0.0f)));
    } else {
        skinNode->setPosition(Vector3(0.0f, 0.0f, 0.0f));
        skinNode->setRotation(glitch::core::quaternion(0.0f, 0.0f, 0.0f));
    }
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].node->setPosition(wheels[i].offset + Vector3(0.0f, 0.0f, wheelSpacing + wheels[i].height));

    Vector3 ground = GetPosition();
    ground.Z = groundHeight + 3.0f;
    enabledSceneNode->setPosition(ground);
    const Vector3 surface = physics->material->normal;
    glitch::core::quaternion yaw;
    glitch::core::quaternion tilt;
    if (surface.dotProduct(Vector3(0.0f, 0.0f, 1.0f)) <= -1.0f)
        tilt.fromAngleAxis(glitch::core::PI, Vector3(0.0f, 0.0f, 1.0f));
    else
        tilt.rotationFromTo(physics->material->normal, Vector3(0.0f, 0.0f, 1.0f));
    yaw.fromAngleAxis(rotationZ * glitch::core::DEGTORAD, Vector3(0.0f, 0.0f, 1.0f));
    enabledSceneNode->setRotation(tilt * yaw);
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].groundHeight = 0.0f;
}
