// Boat.cpp: one source for the retail translation unit Boat.cpp (STT_FILE #13587),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the bodies of the former
// per-function units (Boat.cpp, BoatConstructors.cpp ... BoatSpinWheels.cpp, the Boat
// members of VehicleImpactSounds.cpp, VehicleSubclassCollision.cpp and
// VehicleSubclassWarmUp.cpp, and the Vehicle accessors retail keeps as WEAK copies in this
// TU: VehicleQueries.cpp, VehicleSimpleQueries.cpp, VehicleTrivial.cpp and
// VehicleMarkerType.cpp) on one class view.
//
// Reconstructed from Miami retail assembly. The class view is the one of
// src/game/vehicles/Vehicle.cpp (LevelObject, Vehicle, VehicleWheel), adjusted where this
// TU's code needs it: the Vehicle accessors that retail keeps here are defined inline in
// the class, as retail's WEAK bindings show, and are emitted through _ZTV4Boat. Boat's
// key function (grabSceneNode) is defined here, so this file emits _ZTV4Boat as retail
// does. Vehicle::grabSceneNode is declared first among Vehicle's virtuals and is not
// defined here, so this file does not emit _ZTV7Vehicle. Offsets are those of the retail
// loads and stores; gaps are unobserved padding. No complete object size is claimed.
//
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht 1.4.2 vector3d, aabbox3d, matrix4 and color interfaces:
// partial value interfaces only, in the Miami glitch namespace.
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

extern "C" void* memcpy(void* destination, const void* source, unsigned int size);
extern "C" long lrand48();
extern "C" double sqrt(double);
extern "C" float acosf(float);
extern "C" float cosf(float);
extern "C" float sinf(float);
extern "C" float sqrtf(float);
extern "C" float powf(float, float);
extern "C" float __aeabi_fmul(float, float) __attribute__((const));

static inline int rand()
{
    return (int)lrand48();
}

void* CustomAlloc(unsigned int size, const char* file, int line, int category);
void CustomFree(void* pointer, int pool);
void operator delete(void*) throw();
void operator delete[](void*) throw();
inline void* operator new(unsigned int, void* where) { return where; }
inline void* operator new[](unsigned int, void* where) { return where; }

// ---------------------------------------------------------------------------
// glitch (Miami's Irrlicht derivative): partial value types and node interfaces.

namespace glitch {
namespace core {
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
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d<T> operator-() const { return vector3d<T>(-X, -Y, -Z); }
    vector3d<T> operator*(const T v) const { return vector3d<T>(X * v, Y * v, Z * v); }
    void set(const T x, const T y, const T z)
    {
        X = x;
        Y = y;
        Z = z;
    }
    vector3d<T> operator/(const T v) const
    {
        T i = (T)1.0 / v;
        return vector3d<T>(X * i, Y * i, Z * i);
    }
    T dotProduct(const vector3d<T>& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLength() const { return (T)sqrt((double)(X * X + Y * Y + Z * Z)); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFrom(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLength();
    }
    vector3d<T>& normalize();
    T getDistanceFromSQ(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
    void rotateXYBy(double degrees, const vector3d<T>& center);
    void rotateXZBy(double degrees, const vector3d<T>& center);
    void rotateYZBy(double degrees, const vector3d<T>& center);

    T X;
    T Y;
    T Z;
};

template<class T> struct aabbox3d {
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
    vector3d<T> getExtent() const { return MaxEdge - MinEdge; }
    bool isPointInside(const vector3d<T>& p) const
    {
        return p.X >= MinEdge.X && p.X <= MaxEdge.X && p.Y >= MinEdge.Y && p.Y <= MaxEdge.Y
            && p.Z >= MinEdge.Z && p.Z <= MaxEdge.Z;
    }
};

template<class T> class CMatrix4 {
public:
    CMatrix4(const CMatrix4<T>& other) : definitelyIdentityMatrix(false) { *this = other; }
    CMatrix4<T>& operator=(const CMatrix4<T>& other)
    {
        memcpy(M, other.M, 16 * sizeof(T) + 1);
        return *this;
    }
    const T& operator[](unsigned int index) const { return M[index]; }
    void rotateVect(vector3d<float>& out, const vector3d<float>& in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10];
    }
    void transformVect(vector3d<float>& out, const vector3d<float>& in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8] + M[12];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9] + M[13];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10] + M[14];
    }

    T M[16];
    bool definitelyIdentityMatrix;
};
typedef CMatrix4<float> matrix4;

typedef vector3d<float> vector3df;

template<class T> inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template<class T> inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }
template<class T> inline const T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}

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
    void toEulerDegree(vector3d<float>& euler) const;
    quaternion& fromAngleAxis(float angle, const vector3df& axis);

    float X;
    float Y;
    float Z;
    float W;
};

// STLport-style list with a sentinel node; size() walks the list.
template<class T> struct list_node {
    list_node* next;
    list_node* prev;
    T value;
};

template<class T> class list {
public:
    const list_node<T>* begin() const { return head.next; }
    const list_node<T>* end() const { return reinterpret_cast<const list_node<T>*>(&head); }
    int size() const
    {
        int count = 0;
        const list_node<T>* node = begin();
        const list_node<T>* last = end();
        while (node != last) {
            node = node->next;
            ++count;
        }
        return count;
    }
    T front() const { return head.next->value; }

private:
    struct sentinel {
        list_node<T>* next;
        list_node<T>* prev;
    };
    sentinel head;
};
} // namespace core

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
}

namespace video {
class IVideoDriver;

class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : b(blue), g(green), r(red), a(alpha) {}

    unsigned char b, g, r, a;
};
} // namespace video

// Non-polymorphic here: the retail virtual-base adjustment reads the vbase offset
// at vptr-12 (no vcall offset precedes it).
class IReferenceCounted {
public:
    bool drop() const;

    int referenceCount;
};

namespace video {
class ITexture : public IReferenceCounted {};
class CMaterial : public IReferenceCounted {};
}

inline void intrusive_ptr_release(IReferenceCounted* object)
{
    object->drop();
}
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

namespace boost {
template<class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            ++*reinterpret_cast<int*>(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            glitch::intrusive_ptr_release(px);
    }
    intrusive_ptr& operator=(const intrusive_ptr& rhs);
    intrusive_ptr& operator=(T* rhs)
    {
        intrusive_ptr(rhs).swap(*this);
        return *this;
    }
    T* get() const { return px; }
    void swap(intrusive_ptr& rhs)
    {
        T* tmp = px;
        px = rhs.px;
        rhs.px = tmp;
    }
    // Drops the held reference and clears the pointer (scene-node release order).
    void clear()
    {
        T* old = px;
        px = 0;
        if (old)
            old->drop();
    }

private:
    T* px;
};

// Material handles are released out of line (the retail copy lives in another TU).
template<> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
} // namespace boost

namespace glitch {
namespace scene {
class ISceneNode;

class ITimelineController {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void setCurrentTime(int time);                     // +0x0c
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
    virtual int getCurrentClipIndex();                         // +0x38
    virtual void slot15();
    virtual void setLoop(bool loop);                           // +0x40
    virtual void slot17();
    virtual void setSpeed(float speed);                        // +0x48

    int unknown4;                                              // +0x04
    void (*callback)(ITimelineController*, void*);             // +0x08
    void* userData;                                            // +0x0c
    int startTime;                                             // +0x10
    int endTime;                                               // +0x14
};

class ISceneNodeAnimator : public virtual IReferenceCounted {
public:
    virtual void animateNode(ISceneNode* node, unsigned int timeMs);
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4(int, int);                              // +0x10
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void setAnimationClip(int index);                  // +0x30
    virtual void slot13();
    virtual int getAnimationClipIndex(const char* name);       // +0x38
    virtual void slot15();
    virtual void slot16();
    virtual ITimelineController* getTimelineCtrl();            // +0x44
};

typedef core::list<ISceneNodeAnimator*> ISceneNodeAnimatorList;

class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned int time);
    virtual void onUpdateTime(unsigned int time);
    virtual void render(void*);
    virtual unsigned int getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const void* getBoundingBox() const;
    virtual const core::aabbox3d<float>& getTransformedBoundingBox() const;   // +0x34
    virtual const core::matrix4& getAbsoluteTransformation() const;          // +0x38
    virtual void setAbsoluteTransformation(core::matrix4&);
    virtual core::matrix4 getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::matrix4&);
    virtual void setVisible(bool visible);                                   // +0x48
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char* getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(ISceneNode* child);                                // +0x5c
    virtual bool removeChild(ISceneNode* child);                             // +0x60
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void removeAnimator(ISceneNodeAnimator* animator);               // +0x70
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);   // +0x84
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void setRotation(const core::quaternion& rotation);              // +0x9c
    virtual const core::vector3d<float>& getPosition() const;                // +0xa0
    virtual void setPosition(const core::vector3d<float>& position);         // +0xa4
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46(int);
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void setRenderingLayer(int layer);                               // +0xd4
    virtual void slot54();
    virtual void slot55();
    virtual void resetTransform(bool recursive);                             // +0xe0

    core::vector3d<float> getAbsolutePosition() const;
    const ISceneNodeAnimatorList& getAnimators() const;
    ISceneNode* getSceneNodeFromUID(const char* uid);

    unsigned char unobserved4[0x11c - 4];
    unsigned int flags;                                                      // +0x11c, bit 0 visible
};
} // namespace scene

namespace collada {
class CColladaFactory;
class CMeshSceneNode;

class CAnimator : public scene::ISceneNodeAnimator {};

class CColladaDatabase {
public:
    static CAnimator* constructAnimator(const char* name, CColladaFactory* factory);
    static CColladaFactory DefaultFactory;
};

class CSkinnedMeshSceneNode : public scene::ISceneNode {
public:
    void setIsSkinningEnabled(bool enabled);
};
} // namespace collada
} // namespace glitch

typedef glitch::core::vector3d<float> Vector3;
typedef glitch::scene::ISceneNode SceneNode;

// ---------------------------------------------------------------------------
// STLport vector and the game's custom vector (destructor and clear only).

namespace std {
template<class T> class allocator {
public:
    void deallocate(T* pointer, unsigned int count);
};

template<class T> class vector {
public:
    ~vector()
    {
        if (start)
            storage.deallocate(start, storage.data - start);
    }

    bool empty() const { return start == finish; }
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int n) { return start[n]; }
    void clear()
    {
        if (start != finish)
            finish = start;
    }

private:
    struct Proxy : public allocator<T> {
        T* data;
    };

    T* start;
    T* finish;
    Proxy storage;
};
} // namespace std

template<class T> class CustomVector {
public:
    ~CustomVector()
    {
        if (start)
            CustomFree(start, 0);
    }

    void clear()
    {
        if (start != finish)
            finish = start;
    }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};

// ---------------------------------------------------------------------------
// Box2D (partial).

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x_, float y_) : x(x_), y(y_) {}
    void SetZero() { x = 0.0f; y = 0.0f; }
    void Set(float x_, float y_)
    {
        x = x_;
        y = y_;
    }
    b2Vec2 operator-() const
    {
        b2Vec2 v;
        v.Set(-x, -y);
        return v;
    }
    void operator+=(const b2Vec2& v)
    {
        x += v.x;
        y += v.y;
    }
    void operator*=(float a)
    {
        x *= a;
        y *= a;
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
inline b2Vec2 operator*(float s, const b2Vec2& a)
{
    b2Vec2 v;
    v.Set(s * a.x, s * a.y);
    return v;
}
template<class T>
inline T b2Min(T a, T b) { return a < b ? a : b; }
template<class T>
inline T b2Max(T a, T b) { return a > b ? a : b; }
template<class T>
inline T b2Clamp(T a, T low, T high) { return b2Max(low, b2Min(a, high)); }
inline float b2Dot(const b2Vec2& a, const b2Vec2& b) { return a.x * b.x + a.y * b.y; }
inline float b2Cross(const b2Vec2& a, const b2Vec2& b) { return a.x * b.y - a.y * b.x; }
inline b2Vec2 b2Cross(float s, const b2Vec2& a)
{
    b2Vec2 v;
    v.Set(-s * a.y, s * a.x);
    return v;
}

struct b2Mat22 {
    b2Mat22() {}
    b2Mat22(const b2Vec2& c1, const b2Vec2& c2) : col1(c1), col2(c2) {}
    b2Mat22(float a11, float a12, float a21, float a22) : col1(a11, a21), col2(a12, a22) {}
    explicit b2Mat22(float angle) { Set(angle); }
    void Set(const b2Vec2& c1, const b2Vec2& c2) { col1 = c1; col2 = c2; }
    void Set(float angle)
    {
        const float c = cosf(angle);
        const float s = sinf(angle);
        col1.x = c; col2.x = -s;
        col1.y = s; col2.y = c;
    }
    void SetIdentity()
    {
        col1.x = 1.0f; col2.x = 0.0f;
        col1.y = 0.0f; col2.y = 1.0f;
    }
    void SetZero()
    {
        col1.x = 0.0f; col2.x = 0.0f;
        col1.y = 0.0f; col2.y = 0.0f;
    }
    b2Mat22 Invert() const
    {
        const float a = col1.x, b = col2.x, c = col1.y, d = col2.y;
        b2Mat22 B;
        float det = a * d - b * c;
        det = 1.0f / det;
        B.col1.x = det * d; B.col2.x = -det * b;
        B.col1.y = -det * c; B.col2.y = det * a;
        return B;
    }

    b2Vec2 col1;
    b2Vec2 col2;
};

struct b2XForm {
    b2XForm() {}
    b2XForm(const b2Vec2& position_, const b2Mat22& R_) : position(position_), R(R_) {}
    void SetIdentity() { position.SetZero(); R.SetIdentity(); }

    b2Vec2 position;
    b2Mat22 R;
};

inline b2Vec2 b2Mul(const b2Mat22& A, const b2Vec2& v)
{
    b2Vec2 u;
    u.Set(A.col1.x * v.x + A.col2.x * v.y, A.col1.y * v.x + A.col2.y * v.y);
    return u;
}
inline b2Vec2 b2MulT(const b2Mat22& A, const b2Vec2& v)
{
    b2Vec2 u;
    u.Set(b2Dot(v, A.col1), b2Dot(v, A.col2));
    return u;
}
inline b2Mat22 b2Mul(const b2Mat22& A, const b2Mat22& B)
{
    b2Mat22 C;
    C.Set(b2Mul(A, B.col1), b2Mul(A, B.col2));
    return C;
}
inline b2Mat22 b2MulT(const b2Mat22& A, const b2Mat22& B)
{
    const b2Vec2 c1(b2Dot(A.col1, B.col1), b2Dot(A.col2, B.col1));
    const b2Vec2 c2(b2Dot(A.col1, B.col2), b2Dot(A.col2, B.col2));
    b2Mat22 C;
    C.Set(c1, c2);
    return C;
}
inline b2Vec2 b2Mul(const b2XForm& T, const b2Vec2& v) { return T.position + b2Mul(T.R, v); }
inline b2Vec2 b2MulT(const b2XForm& T, const b2Vec2& v) { return b2MulT(T.R, v - T.position); }

struct b2MassData {
    float mass;    // +0
    b2Vec2 center; // +4
    float I;       // +12
};

struct b2FilterData {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

class b2Body;

class b2Shape {
public:
    b2Body* GetBody() { return m_body; }

    unsigned char unknown0[8];
    b2Shape* next;           // +0x08
    b2Body* m_body;          // +0x0c
    unsigned char unknown10[0x22 - 0x10];
    b2FilterData filter;     // +0x22
};

class b2Body {
public:
    enum { e_sleepFlag = 0x0008 };
    void SetMass(const b2MassData* massData);
    void SetXForm(const b2Vec2& position, float angle);
    void WakeUp()
    {
        m_flags &= ~e_sleepFlag;
        m_sleepTime = 0.0f;
    }
    void* GetUserData() { return userData; }
    bool IsSleeping() const { return (m_flags & e_sleepFlag) != 0; }
    const b2Vec2& GetLinearVelocity() const { return linearVelocity; }
    void SetLinearVelocity(const b2Vec2& v) { linearVelocity = v; }
    float GetAngularVelocity() const { return angularVelocity; }
    void SetAngularVelocity(float w) { angularVelocity = w; }
    b2Vec2 GetLinearVelocityFromWorldPoint(const b2Vec2& worldPoint) const
    {
        return linearVelocity + b2Cross(angularVelocity, worldPoint - m_center);
    }
    void ApplyForce(const b2Vec2& force, const b2Vec2& point)
    {
        if (IsSleeping())
            WakeUp();
        m_force += force;
        m_torque += b2Cross(point - m_center, force);
    }
    void ApplyImpulse(const b2Vec2& impulse, const b2Vec2& point)
    {
        if (IsSleeping())
            WakeUp();
        linearVelocity += m_invMass * impulse;
        angularVelocity += m_invI * b2Cross(point - m_center, impulse);
    }

    unsigned short m_flags;           // +0x00
    unsigned char unknown2[2];
    b2Vec2 position;                  // +0x04
    b2Mat22 R;                        // +0x0c, m_xf.R
    unsigned char unknown1c[0x2c - 0x1c];
    b2Vec2 m_center;                  // +0x2c, m_sweep.c
    unsigned char unknown34[0x38 - 0x34];
    float m_angle;                    // +0x38
    unsigned char unknown3c[4];
    b2Vec2 linearVelocity;            // +0x40
    float angularVelocity;            // +0x48
    b2Vec2 m_force;                   // +0x4c
    float m_torque;                   // +0x54
    unsigned char unknown58[0x64 - 0x58];
    b2Shape* shapeList;               // +0x64
    unsigned char unknown68[0x78 - 0x68];
    float m_invMass;                  // +0x78
    float m_I;                        // +0x7c
    float m_invI;                     // +0x80
    unsigned char unknown84[0x8c - 0x84];
    float m_sleepTime;                // +0x8c
    void* userData;                   // +0x90
};

class b2World {
public:
    void DestroyBody(b2Body* body);
    void Refilter(b2Shape* shape);
};

// Raw b2Body component access: the retail code reads these floats without a
// visible member structure (linear velocity +64/+68, rotation column +12/+16).
static inline float bodyFloat(const b2Body* body, unsigned int offset)
{
    return *reinterpret_cast<const float*>(reinterpret_cast<const unsigned char*>(body) + offset);
}
static inline void setBodyFloat(b2Body* body, unsigned int offset, float value)
{
    *reinterpret_cast<float*>(reinterpret_cast<unsigned char*>(body) + offset) = value;
}

// ---------------------------------------------------------------------------
// Game services (partial interfaces).

class LevelObject;
class Character;
class Vehicle;
class Trail;
class TireSmoke;
class IMesh;
class Box2DUserInfo;
namespace Structs {
struct Vehicle;
struct Boat {
    unsigned char unobserved0[0xec];
    bool fieldEC;       // +0xec
    unsigned char unobservedED[0xf0 - 0xed];
    int fieldF0;        // +0xf0, converted to float on load
};
}

struct PhysicMaterial {
    unsigned short type;
    unsigned short triangle; // +0x02
    unsigned char unobserved4[0x28 - 4];
    Vector3 normal;       // +0x28, ground normal
    unsigned char unobserved34[0x98 - 0x34];
    Vector3 wallNormal;   // +0x98
    unsigned char unobservedA4[0xd0 - 0xa4];
};

class Trail {
public:
    unsigned char unobserved0[0x44];
    bool restart;         // +0x44
};

class PhysicAttributes {
public:
    ~PhysicAttributes();
    float GetWaterHeight(const Vector3& position);
    float GetHeight(const Vector3& position, float height, int slot, bool flag);
    float GetHeightFrom(int from, float height, const Vector3& position, int slot);

    static b2World* s_world;
    static int MATERIAL_TYPE_WATER;
    static int MATERIAL_TYPE_CLIFF;

    unsigned char unknown0[0x2c];
    bool blocked;             // +0x2c
    const PhysicMaterial& getMaterial(int slot) const { return material[slot]; }
    bool isBlocked() const { return blocked; }

    PhysicMaterial* material; // +0x30
};

class Box2DUserInfo {
public:
    ~Box2DUserInfo();
    static void Free(void* storage);
    static void operator delete(void* p) { Free(p); }
};

class CollisionMesh {
public:
    ~CollisionMesh();
    const glitch::core::aabbox3d<float>& getAABB() const;
    void transform(const glitch::core::CMatrix4<float>& matrix);

    void* mesh;
};

struct CarSoundParameters {
    ~CarSoundParameters();

    int mode;           // +0x00
    bool trigger;       // +0x04
    unsigned char unknown5[3];
    int rpm;            // +0x08
    int load;           // +0x0c
    unsigned int gear;  // +0x10
    float scale;        // +0x14
    int rpmCopyA;       // +0x18
    int rpmCopyB;       // +0x1c
};

struct CarSoundCallbacks {
    CarSoundCallbacks();
    ~CarSoundCallbacks();

    bool (*isSoundPlaying)(int, int);
    void (*playSound)(int, bool, float, float);
    void (*stopSound)(int, int);
    void (*setPitch)(int, int, float);
    void (*setVolume)(int, int, float);
};

// Layout follows src/game/audio/CarSoundsInit.cpp; the filter fields sit at +0x2e8/+0x2ec.
struct CarSoundSettings
{
    CarSoundSettings();
    ~CarSoundSettings();

    int maximumRpm;
    int initialRpm;
    int initialLoad;
    unsigned int initialGear;
    unsigned int unknownGear16;
    unsigned int unknownGear20;
    unsigned char unobserved24[324];

    int onEngineCount;
    int onEngineIds[8];
    float onEngineGain;
    int onEngineReferenceRpm[8];
    int onEngineLowerRpm[8];
    int onEngineUpperRpm[8];

    int offEngineCount;
    int offEngineIds[8];
    float offEngineGain;
    int offEngineReferenceRpm[8];
    int offEngineLowerRpm[8];
    int offEngineUpperRpm[8];

    bool rumbleEnabled;
    bool rumbleOffThrottleOnly;
    bool rumbleVariablePitch;
    unsigned char unobserved623;
    int rumbleSoundId;
    float rumbleVolume;
    int rumbleReferenceRpm;
    int rumbleRampEndRpm;
    int rumbleMinimumRpm;
    int rumbleMaximumRpm;

    bool startupEnabled;
    unsigned char unobserved649[3];
    int startupSound;
    float startupGain;

    bool clutchEnabled;
    unsigned char unobserved661[3];
    int clutchSoundId;
    float clutchVolume;

    bool turboEnabled;
    bool useRpmCopyB;
    unsigned char unobserved674[2];
    int turboInitialRpm;
    bool useRpmCopyA;
    unsigned char unobserved681[3];
    int secondaryTurboInitialRpm;
    int turboSoundId;
    float turboBasePitch;
    int turboReferenceRpm;
    float turboGain;
    int turboMaximumRpm;
    int turboMinimumRpm;
    int secondaryTurboSoundId;
    float secondaryTurboGain;
    int secondaryTurboMaximumRpm;
    int secondaryTurboMinimumRpm;
    int auxiliaryTurboCount;
    int* auxiliaryTurboIds;
    int* auxiliaryTurboThresholds;
    float auxiliaryTurboGain;
    bool filterRpm;
    unsigned char unobserved745[3];
    float filterFrequency;
};

class CarSounds {
public:
    ~CarSounds();
    void Init(CarSoundSettings* settings);
    void Update(CarSoundParameters* parameters);
    static void RegisterCallbacks(const CarSoundCallbacks& callbacks);
    static void UnregisterCallbacks();
};

class CCarMorphingMesh {
public:
    float getFrontWeight();
    float getBackWeight();
    void setFrontWeight(float weight);
    void setBackWeight(float weight);
};

class TrailMgr {
public:
    void SetSegmentWidth(float width);
    void FreeTrail(Trail* trail);
};

enum E_CUSTOM_MATERIAL_TYPE { E_CUSTOM_MATERIAL_TYPE_FORCE_INT = 0x7fffffff };

class GS3DStuff {
public:
    enum eColorType { Color0 };
    static void draw3DLineBuffered(const Vector3& start, const Vector3& end, glitch::video::SColor color);
    static void SetVisibility(glitch::scene::ISceneNode* node, bool visible);
    static void forceDespawn(LevelObject* object);
    static TrailMgr* GetTrailMgr();
    static void SetAlpha(glitch::scene::ISceneNode* node, unsigned char alpha, eColorType type);
    static void ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial>& material,
                                      boost::intrusive_ptr<glitch::video::ITexture>& texture);
    static unsigned int CreateMaterialRenderer(const char* name, E_CUSTOM_MATERIAL_TYPE type);
    static void ChangeMaterialType(glitch::collada::CMeshSceneNode* node, int material, unsigned int type);
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stop(int sound, int handle, float fade);
    void setSourcePos(int id, int handle, const Vector3& position);
    void playRadio(int station);
    void stopRadio();
    void fireAndForget(int id, const Vector3* position, bool loop, int flags);
    void fireAndForget(int sound, const Vector3& position)
    {
        fireAndForget(sound, &position, false, 0);
    }
    int playEx(int id, const Vector3* position, bool, float volume, int fadeMs, bool, float pitch,
               void (*callback)());
    bool isSoundPlaying(int id, int channel);
    static bool isSoundPlayingCallback(int, int);
    static void playSoundCallback(int, bool, float, float);
    static void stopSoundCallback(int, int);
    static void setPitchCallback(int, int, float);
    static void setVolumeCallback(int, int, float);
    float getSfxVolume() const;
    void setVolume(int id, int handle, float volume);
    void setPitch(int id, int handle, float pitch);
    int play(int id, bool loop, int fadeMs, bool restricted)
    {
        positionalOverride = true;
        const int handle = playEx(id, 0, loop, 1.0f, fadeMs, restricted, 1.0f, 0);
        positionalOverride = false;
        return handle;
    }

    unsigned char unknown0[0x22c];
    int radioStation;           // +0x22c
    unsigned char unknown230[0x27c - 0x230];
    bool positionalOverride;    // +0x27c
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void setLockedVehicle(Vehicle* vehicle);
    bool isInCinematic() const;
    bool areBlockingCommandsSkipped() const;

    unsigned char unknown0[0x328];
    Vehicle* lockedVehicle;     // +0x328
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    static void displayOnMinimap(LevelObject* object, bool show, bool force);
    void hide();
    void show();
};

class DayTime {
public:
    static DayTime s_dayTime;
    int getHour() const;
};

class IEvent {
public:
    explicit IEvent(int id) : eventID(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

private:
    int eventID;
};

class EvVehicleDestroyed : public IEvent {
public:
    explicit EvVehicleDestroyed(Vehicle* destroyed) : IEvent(21), vehicle(destroyed) {}

private:
    Vehicle* vehicle;
};

class EvVehicleDeactivated : public IEvent {
public:
    explicit EvVehicleDeactivated(Vehicle* deactivated) : IEvent(22), vehicle(deactivated) {}

private:
    Vehicle* vehicle;
};

class EventManager {
public:
    void raise(const IEvent& event);
    static EventManager* s_eventManager;
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    bool drop(int pool, glitch::scene::ISceneNode* node);
    bool manage(int poolID, LevelObject* owner, int category);
    glitch::scene::ISceneNode* grab(int pool, LevelObject* owner, int, void*** data);
    int findOrCreatePool(const char* file, int count, glitch::collada::CColladaFactory* factory);
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    LevelObject* GetFirst(int list);
    static bool isVehicle(const LevelObject* object);
    static bool isBoat(LevelObject* object);
    static bool isCharacter(const LevelObject* object);
    static bool isCop(LevelObject* object);
};

class Lock {
public:
    static Lock* getInstance();
    void setTarget(LevelObject* target);

    void* unobserved0;
    LevelObject* target;    // +4
};

class FactionsManager {
public:
    static FactionsManager* getInstance();
    bool isFriendly(int a, int b);
};

class ITimer {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual int getTime(); // +0x10
};

struct SceneManager {
    int unobserved0;
    glitch::scene::ISceneNode* root;    // +4
};

struct Device {
    unsigned char unobserved0[28];
    SceneManager* sceneManager;         // +28
    ITimer* timer;                      // +32
};

class Application {
public:
    static Application* GetInstance();
    Device* GetDevice() { return device; }

    unsigned char unobserved0[0x179bc];
    Device* device;                     // +0x179bc
};

struct FlickerInterval {
    int enabled;        // 0x00
    int offTime;        // 0x04
    int flicker;        // 0x08
    int onTime;         // 0x0c
};

extern FlickerInterval gFlickerIntervals[];

// ---------------------------------------------------------------------------
// LevelObject: the retail 52-slot vtable (WCH declaration order) and the fields
// the Vehicle code reads (44 bytes).

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);       // 0
    virtual void dropSceneNode();
    virtual int setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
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
    virtual int getTargetingOffset() const;                               // 15
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();                                           // 20
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vector3 GetPosition() const;                                  // 23 (+0x5c)
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vector3 GetRight() const;                                     // 25
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3&);
    virtual void SetRotation(const Vector3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);                                    // 30
    virtual b2Body* getBody() const;
    virtual int getMaxHealth() const;                                     // 32 (+0x80)
    virtual int getHealth() const;
    virtual bool isDead() const;                                          // 34 (+0x88)
    virtual float getSpeed() const;                                       // 35
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual const glitch::core::aabbox3d<float>& getBoundingBox();
    virtual void Update(int);                                             // 40
    virtual void Stop();                                                  // 41 (+0xa4)
    virtual void enable();
    virtual void disable();
    virtual void init();                                                  // 44 (+0xb0)
    virtual void clean();                                                 // 45
    virtual void applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);                     // 50
    virtual void playSFX(int);                                            // 51 (+0xcc)

    // Retail callers test the full 32-bit result; the original type is unknown.
    int isEnabled() const;
    bool TestRay(const Vector3& from, const Vector3& to, bool a, bool b, bool c, Vector3* hitPoint,
                 Vector3* hitNormal, b2Shape** hitShape, Vector3* hitOther);
    void showHighlight(int highlight);
    int GetMetatype();
    int GetMetatype() const;
    bool hasSceneNodePool() const { return s_nodePoolID[objectType] != 255; }

    static unsigned char s_nodePoolID[256];
    static signed char s_type[];

    unsigned short flags4;                          // +0x04
    unsigned char unobserved6[0x0c - 0x06];
    LevelObject* next;                              // +0x0c
    union {
        glitch::scene::ISceneNode* sceneNode;       // +0x10
        IMesh* mesh;
    };
    unsigned char unobserved14[0x18 - 0x14];
    PhysicAttributes* physics;                      // +0x18
    unsigned char unobserved1c[0x24 - 0x1c];
    unsigned char objectType;                       // +0x24, index into s_nodePoolID / s_type
    unsigned char unobserved25[0x2c - 0x25];
};

// ---------------------------------------------------------------------------
// Character (partial): slots 66/67 vehicle link, 87/88 show/hide.

class Character : public LevelObject {
public:
    virtual void c52();
    virtual void c53();
    virtual void c54();
    virtual void c55();
    virtual void c56();
    virtual void c57();
    virtual void c58();
    virtual void c59();
    virtual void c60();
    virtual void c61();
    virtual void c62();
    virtual void c63();
    virtual void c64();
    virtual void c65();
    virtual void setVehicle(Vehicle* vehicle);      // 66 (+0x108)
    virtual Vehicle* getVehicle();                  // 67 (+0x10c)
    virtual void c68();
    virtual void c69();
    virtual void c70();
    virtual void c71();
    virtual void c72();
    virtual void c73();
    virtual void c74();
    virtual void c75();
    virtual void c76();
    virtual void c77();
    virtual void c78();
    virtual void c79();
    virtual void c80();
    virtual void c81();
    virtual void c82();
    virtual void c83();
    virtual void c84();
    virtual void c85();
    virtual void c86();
    virtual void show(bool force = false);          // 87 (+0x15c)
    virtual void hide();                            // 88 (+0x160)

    bool isVisible() const { return sceneNode && (sceneNode->flags & 1); }
    bool isCurrentPlayer() const;
    bool isInAVehicle() const;
    void reparentToWorld();

    unsigned char unobserved2c[0x454 - 0x2c];
    bool canDriveAway;                              // +0x454
    unsigned char unobserved455[0x560 - 0x455];
    Vehicle* lastHitVehicle;                        // +0x560
    unsigned char unobserved564[0x598 - 0x564];
    int faction;                                    // +0x598
    unsigned char unobserved59c[0x64c - 0x59c];
    Vehicle* chaseVehicle;                          // +0x64c
};

// Secondary base at +44 holding only getMarkerType (Player has the same base as its
// primary). Its real name is not recovered.
class MarkerInterface {
public:
    virtual int getMarkerType() = 0;
};

class Player : public MarkerInterface, public Character {
public:
    virtual ~Player();
    virtual void Load();
    virtual void enable();
    virtual bool isInSnipingHUD();
    virtual void leaveCombat();
    virtual void Update(int);
    virtual void Stop();
    virtual void setVehicle(Vehicle*);
    virtual void move(float, float);
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual void show(bool);
    virtual void hide();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void startDriving();
    virtual Vehicle* getVehicle() const;

    void stopDriving(bool);
    void setLastUsedVehicle(Vehicle*);
    void initMoveTo(const Vehicle*);

    Vehicle* getMoveTarget() const { return moveTarget; }

    void addDistanceTravelled(float distance, int kind);
    void addCurrentDriftDistance(float distance);
    void addCurrentJumpDistance(float distance);
    void jumpFinished();

    static Player* s_player;

    unsigned char unobserved654[0x704 - 0x654];
    int drivingState;                   // +0x704
    unsigned char unobserved708[8];
    Vehicle* moveTarget;                // +0x710
};

// ---------------------------------------------------------------------------
// Vehicle.

struct VehicleWheel {
    VehicleWheel()
        : node(0), tireNode(0), touching(false),
          position(0.0f, 0.0f, 0.0f), offset(0.0f, 0.0f, 0.0f), squishHeight(0.0f),
          field28(0.0f), field2c(0.0f), field30(0.0f),
          onGround(false), field38(0.0f), field3c(0.0f), field40(0.0f), trail(0)
    {
    }

    void reset()
    {
        node = 0;
        tireNode = 0;
        touching = false;
        position.X = 0.0f; position.Y = 0.0f; position.Z = 0.0f;
        offset.X = 0.0f; offset.Y = 0.0f; offset.Z = 0.0f;
        squishHeight = 0.0f; field28 = 0.0f; field2c = 0.0f; field30 = 0.0f;
        onGround = false;
        field40 = 0.0f;
        field3c = 0.0f;
        field38 = 0.0f;
        trail = 0;
    }

    glitch::scene::ISceneNode* node;            // +0x00
    union {
        glitch::scene::ISceneNode* tireNode;    // +0x04
        TireSmoke* tireSmoke;
    };
    bool touching;                              // +0x08
    Vector3 position;                           // +0x0c (+0x14 is the wheel height)
    Vector3 offset;                             // +0x18
    float squishHeight;                         // +0x24
    float field28;                              // +0x28
    float field2c;                              // +0x2c
    float field30;                              // +0x30
    bool onGround;                              // +0x34
    float field38;                              // +0x38
    float field3c;                              // +0x3c
    float field40;                              // +0x40
    Trail* trail;                               // +0x44
};

class Vehicle : public LevelObject, public MarkerInterface {
public:
    // Declared first: the key function. Its uncredited stand-in below makes this file
    // emit _ZTV7Vehicle (retail keeps it at 0x64fe30).
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    Vehicle();
    virtual ~Vehicle();
    virtual void setProperty(int, int);
    // LevelObject overrides that retail _ZTV7Vehicle holds. Several are retail-WEAK
    // copies kept from other translation units; they are declared out of line here so
    // this file does not emit them.
    virtual int setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual void aiSetDestination(LevelObject* object) { destination = object; }
    virtual LevelObject* aiGetDestination() const { return destination; }
    virtual int getProperty(int) const;
    virtual int getTargetingOffset() const { return 100; }
    virtual void setSpawnType(int type) { spawnType = type; }
    virtual int getSpawnType() { return spawnType; }
    virtual void SetPosition(const Vector3&);
    virtual b2Body* getBody() const { return body; }
    virtual int getMaxHealth() const { return maxHealth; }
    virtual int getHealth() const { return health; }
    virtual bool isDead() const { return health <= 0; }
    virtual float getSpeed() const { return speed / 1000.0f * 3600.0f; }
    virtual Vector3 getLinearVelocity() const
    {
        return Vector3(getBody()->linearVelocity.x, getBody()->linearVelocity.y, 0.0f);
    }
    virtual float getHeight() const { return GetPosition().Z - groundOffset; }
    virtual void* getSkinMesh();
    virtual const glitch::core::aabbox3d<float>& getBoundingBox()
    {
        if (collisionMeshData)
            return collisionMesh.getAABB();
        if (skinMesh)
            return skinMesh->getTransformedBoundingBox();
        return skinNode->getTransformedBoundingBox();
    }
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

    // Vehicle's own slots, retail order from 52 (+0xd0).
    virtual void UpdateCarSounds();                         // 52
    virtual int getSmallImpactSound();
    virtual int getMediumImpactSound();
    virtual int getHardImpactSound();                       // 55
    virtual void menuCleanup();
    virtual void Load(const Structs::Vehicle&);
    virtual void loadExtraNodeElements() {}
    virtual int getClosestEntryPoint(const Character&);
    virtual void startDriving();                            // 60
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int) {}
    virtual int getLeftEnterAnimation() const = 0;
    virtual int getRightEnterAnimation() const = 0;
    virtual int getLeftExitAnimation() const = 0;           // 65
    virtual int getRightExitAnimation() const = 0;
    virtual void spinWheels(float) {}
    virtual void turn(bool left, float amount);
    virtual void motionPitch(float value) { pitch = value; }
    virtual void step() {}                                  // 70
    virtual void stepPhysic() {}
    virtual void CreateWheels(Box2DUserInfo*) {}
    virtual void DestroyWheels();
    virtual void ResetBodyPosition() {}
    virtual bool isDoorClear(bool leftDoor, b2Body* body);  // 75
    virtual void cleanTargets();
    virtual bool hasDoors() const = 0;
    virtual bool hasWheels() const;
    virtual bool shouldOverrideCharacterTurn() const { return false; }
    virtual bool shouldOverrideCharacterLean() const { return false; }  // 80
    virtual float getTurnIntensity() const { return turnAmount; }
    virtual float turningRight() const { return turnLeft; }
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
    virtual int getMarkerType() { return -1; }
    virtual bool isDoorOpened(bool left) const;             // 95
    virtual bool isDoorOpening(bool left) const;
    virtual void collision(Vector3, int, Vehicle*);
    virtual int getImpactSound(float force, int material, Vehicle* other);
    virtual void respondToCollision(const Vector3&, float) = 0;
    virtual float getMaxSpeed() const { return maxSpeed2a0; }  // 100

    struct LightNodeInfo {
        LightNodeInfo();
        bool HasDummies();
        void SetVisible(bool visible);
        void SetVisible(bool first, bool second);
        bool IsVisible() const;
        void UpdateVisible(int dt, float health);
        void ResetAnim();
        void StartAnim(bool loop);

        int pool;                                   // +0x00
        glitch::scene::ISceneNode* firstNode;       // +0x04
        glitch::scene::ISceneNode* secondNode;      // +0x08
        glitch::scene::ISceneNode* firstDummy;      // +0x0c
        glitch::scene::ISceneNode* secondDummy;     // +0x10
        // +0x14: flicker state, constructed before the constructor body runs.
        struct AnimState {
            AnimState() : flickerOff(false), on(true), timer(0), side(-1), shift(4) {}
            bool flickerOff;                        // +0x14
            bool on;                                // +0x15
            int timer;                              // +0x18
            int side;                               // +0x1c
            int shift;                              // +0x20
        } state;
    };

    static bool s_radioOn;
    static float getSpawnInitialSpeed(int spawnType);

    void _shiftWeight(Vector3& weight, float amount);
    IMesh* getMesh();
    void removePassenger(Character* passenger);
    void accelerate(float amount);
    void brake(float amount);
    void reverse(float amount);
    float _calculatePercentSkid(float amount);
    void _adjustTraction(b2Body* body, float amount);
    bool isStopped() const;
    void toggleInterior(bool visible);
    void removeWheelCollisions();
    void showOccupants();
    void hideOccupants();
    void startAnim(glitch::scene::ISceneNodeAnimator* animator, bool loop);
    bool isLeftDoor(const glitch::scene::ISceneNode* node) const;
    bool isLeftDoor(int door) const;
    bool isLowVehicle() const;
    bool isHiVehicle() const;
    bool isDoorClosed(bool left) const;
    void setDoorAnim(const char* name, bool left);
    void closeDoor(bool left);
    void closeAllDoors();
    bool isDoorAnim(const char* name, bool left) const;
    void enableBackfaceCulling(bool enable);
    int getLeftCloseDoorFromInsideAnimation();
    int getRightCloseDoorFromInsideAnimation();
    int getLeftEjectAnimation();
    int getRightEjectAnimation();
    bool isAirborne() const;
    bool isCompletelyGrounded() const;
    bool hasAWheelDown() const;
    VehicleWheel* getWheel(int index);
    bool isOnWater() const;
    Character* getDriver() const { return driver; }
    void adjustPosForSquishedPedestrian(const glitch::core::aabbox3d<float>& box);
    void setDriver(Character* driver);
    void initializeDriver();
    void AddTurboSounds();
    void Init4CylTurboSounds();
    void resetPreviousPos();
    void setHasBeenStolen();
    bool getHasBeenStolen();
    void playHorn();
    int getUniqueId();
    int getcarAchievementID();
    float _accelerateVelocity(float current, float target, float rate, float dt) const;
    void _resetLights();
    int getOpenedDoors() const;
    glitch::scene::ISceneNode* getDoorDummy(int door) const;
    void stopChase();
    bool canBeEntered(Character* character);
    Vector3 getDoorPosition(int door) const;
    glitch::scene::ISceneNode* getNearestDoorDummy(Vector3 point);
    void rent(bool rented);
    void tagForKill(bool tagged);
    void UnRegisterCarSoundsCallbacks();
    bool isCurrentAnim(const char* name);
    glitch::scene::ITimelineController* getTimeline(glitch::scene::ISceneNode* node);
    void playCurAnimFromStart();
    void setTransitionCallback(glitch::scene::ISceneNode* node);
    void setAnim(const char* name, bool loop, float scale);
    bool isInWater() const;
    void immobilize();
    void mobilize();
    void loadExplosion(const char* animation);
    void showWheels();
    void hideWheels();
    void postExplosion();
    void persistCollision(int flags);
    void setFireSwitch(bool enabled);
    void resetCollisions();
    void enableSkinning(bool enabled);
    void _yaw(float radians);
    void _setYaw(float radians);
    void _roll(float radians);
    void _setRoll(float radians);
    void _pitch(float radians);
    void _setPitch(float radians);
    Vector3 getDoorFront(int door) const;
    void InitRUFSounds();
    void InitF450Sounds();
    void InitV8Z06Sounds();
    void InitV6TurboSounds();
    void InitV6naSounds();
    void InitV12LamborghiniSounds();
    void InitSuperbikeSounds();
    void InitHeliSounds();
    void InitSwampBoatSounds();
    void InitSpeedBoatSounds();
    void InitBoatSounds();
    void Init4CylNaSounds();
    void startChase(LevelObject* target);
    void onCameraEnter();
    static void RegisterCarSoundsCallbacks();
    void _cleanupSounds(bool all);
    void stopSiren();
    void clearOnAlert();
    void onDoorClosed();
    void openDoorFromInside(bool left);
    void openDoor(bool left);
    int getVelDirec();
    void playSiren();
    void repair(bool silent);
    void explode(bool force, bool silent);
    void HandleLights(float dt);

    // Defined in other units.
    void CreateBody();
    void SetUv(bool enable);
    void _adjustEnginePitch(unsigned int);
    void getCollisionRect(Vector3* corners, float margin);
    void notifyCharactersOfDespawn();
    void setSpeed();
    void setTargetSpeed(float speed)
    {
        if (!(flags & 0x20000000))
            targetSpeed29c = speed;
        flags |= 0x1000;
    }

    unsigned char unobserved30[0x3c - 0x30];
    Vector3 basisY;                                 // +0x3c
    Vector3 basisX;                                 // +0x48
    Vector3 basisZ;                                 // +0x54
    unsigned char unobserved60[0x64 - 0x60];
    int driveState;                                 // +0x64, control mode / drive state
    unsigned char unobserved68[0x6c - 0x68];
    bool isPlayerVehicle;                           // +0x6c
    unsigned char unobserved6d[0x74 - 0x6d];
    LevelObject* aiTarget;                          // +0x74
    float rotationZ;                                // +0x78
    float rotationX;                                // +0x7c
    float rotationY;                                // +0x80
    int wheelCount;                                 // +0x84
    VehicleWheel* wheels;                           // +0x88
    unsigned char unobserved8c[0x90 - 0x8c];
    float forwardForce;                             // +0x90 (also the reverse speed base)
    float reverseForce;                             // +0x94
    unsigned int mass;                              // +0x98
    float skidThreshold;                            // +0x9c
    float steeringLimit;                            // +0xa0, degrees
    unsigned char unobservedA4[0xac - 0xa4];
    float dragFactor;                               // +0xac
    unsigned char unobservedB0[0xb8 - 0xb0];
    float floatHeight;                              // +0xb8
    unsigned char unobservedBc[0xc8 - 0xbc];
    int radioStation;                               // +0xc8
    int engineSound;                                // +0xcc
    int engineSound2;                               // +0xd0
    int engineHandle;                               // +0xd4
    int engineHandle2;                              // +0xd8
    unsigned char unobservedDC[0xe4 - 0xdc];
    bool engineLoadFlag;                            // +0xe4
    unsigned char unobservedE5[0xf0 - 0xe5];
    float springHigh;                               // +0xf0
    float springLow;                                // +0xf4
    unsigned int trailWidth;                        // +0xf8
    unsigned int wheelSpacing;                      // +0xfc
    int fireStartTime;                              // +0x100
    int fireTime;                                   // +0x104
    float steeringSpeedFactor;                      // +0x108
    float steeringScale;                            // +0x10c
    unsigned char unobserved110[0x114 - 0x110];
    int field114;                                   // +0x114
    unsigned char unobserved118[0x120 - 0x118];
    int defaultRadioStation;                        // +0x120
    bool boatFlag;                                  // +0x124
    bool field125;                                  // +0x125
    bool lowVehicle;                                // +0x126
    unsigned char unobserved127[0x128 - 0x127];
    Vector3 previousVelocity;                       // +0x128
    Vector3 velocity;                               // +0x134
    unsigned char unobserved140[0x14c - 0x140];
    float doorAnimSpeed;                            // +0x14c
    glitch::scene::ISceneNode* leftDoorDummy;       // +0x150
    glitch::scene::ISceneNode* rightDoorDummy;      // +0x154
    glitch::scene::ISceneNode* node158;             // +0x158
    glitch::scene::ISceneNode* node15c;             // +0x15c
    glitch::collada::CSkinnedMeshSceneNode* skinMesh;   // +0x160
    glitch::scene::ISceneNode* interior;            // +0x164
    b2Vec2 driveForce;                              // +0x168
    unsigned char unobserved170[0x174 - 0x170];
    bool turnLeft;                                  // +0x174
    unsigned char unobserved175[0x178 - 0x175];
    float turnAmount;                               // +0x178
    float pitch;                                    // +0x17c
    unsigned int flags;                             // +0x180
    unsigned char unobserved184[0x18c - 0x184];
    float accelerationAmount;                       // +0x18c
    float brakeAmount;                              // +0x190, also brake/reverse scale
    int gear;                                       // +0x194
    unsigned char unobserved198[0x1a8 - 0x198];
    bool field1a8;                                  // +0x1a8
    bool field1a9;                                  // +0x1a9
    unsigned char unobserved1aa[0x1ac - 0x1aa];
    float targetSpeed;                              // +0x1ac
    float minBrakeSpeed;                            // +0x1b0
    unsigned char unobserved1b4[0x1bc - 0x1b4];
    boost::intrusive_ptr<glitch::video::ITexture> repairTexture;     // +0x1bc
    boost::intrusive_ptr<glitch::video::ITexture> damagedTexture;   // +0x1c0
    glitch::scene::ISceneNode* repairMaterialNode;  // +0x1c4
    bool repairMaterialPending;                     // +0x1c8
    bool explosionFlag;                             // +0x1c9
    unsigned char unobserved1ca[0x1cc - 0x1ca];
    int vehicleIndex;                               // +0x1cc
    CarSounds* carSounds;                           // +0x1d0
    CarSoundParameters* carSoundParameters;         // +0x1d4
    int maxRpm;                                     // +0x1d8
    unsigned char unobserved1dc[0x1e0 - 0x1dc];
    int rpm;                                        // +0x1e0
    int carSoundMode;                               // +0x1e4
    bool carSoundTrigger;                           // +0x1e8
    unsigned char unobserved1e9[0x1ec - 0x1e9];
    int idleRpm;                                    // +0x1ec
    int rpmRange;                                   // +0x1f0
    unsigned char unobserved1f4[0x1f8 - 0x1f4];
    float enginePitchSpeed;                         // +0x1f8
    float soundMaximumSpeed;                        // +0x1fc
    int load;                                       // +0x200
    int loadDuration;                               // +0x204
    int loadCountdown;                              // +0x208
    float gearFloat;                                // +0x20c
    Vector3 previousPosition;                       // +0x210
    bool hasBeenStolen;                             // +0x21c
    bool jumping;                                   // +0x21d
    unsigned char unobserved21e[0x220 - 0x21e];
    LevelObject* destination;                       // +0x220
    bool wasAirborne;                               // +0x224
    union {
        bool field225;                              // +0x225
        unsigned char state225;
        struct {
            unsigned char keepEngine : 1;
            unsigned char unobserved225 : 7;
        };
    };
    unsigned char collisionFlags;                   // +0x226
    unsigned char unobserved227[0x228 - 0x227];
    int collisionTime;                              // +0x228
    unsigned char unobserved22c[0x238 - 0x22c];
    Vector3 bodyOffset;                             // +0x238
    Vector3 transformedOffset;                      // +0x244
    b2Body* body;                                   // +0x250
    b2MassData savedMass;                           // +0x254
    float field264;                                 // +0x264
    float steeringAngle;                            // +0x268
    float groundOffset;                             // +0x26c
    glitch::scene::ISceneNode* enabledSceneNode;    // +0x270
    unsigned char unobserved274[0x278 - 0x274];
    glitch::scene::ISceneNode* skinNode;            // +0x278
    glitch::scene::ISceneNode* beaconNode;          // +0x27c
    Character* driver;                              // +0x280
    unsigned char unobserved284[0x28c - 0x284];
    glitch::scene::ISceneNodeAnimator* leftDoorAnimator;    // +0x28c
    glitch::scene::ISceneNodeAnimator* rightDoorAnimator;   // +0x290
    unsigned char* enterAnim;                       // +0x294
    unsigned char* exitAnim;                        // +0x298
    float targetSpeed29c;                           // +0x29c
    float maxSpeed2a0;                              // +0x2a0
    int field2a4;                                   // +0x2a4
    int spawnType;                                  // +0x2a8
    bool hornPlaying;                               // +0x2ac
    unsigned char unobserved2ad[0x2b0 - 0x2ad];
    int skidHandle;                                 // +0x2b0
    bool skidPlaying;                               // +0x2b4
    unsigned char unobserved2b5[0x2b8 - 0x2b5];
    int firstPool;                                  // +0x2b8
    glitch::scene::ISceneNode* firstPooledNode;     // +0x2bc (damage node A)
    int field2c0;                                   // +0x2c0
    int secondPool;                                 // +0x2c4
    glitch::scene::ISceneNode* secondPooledNode;    // +0x2c8 (damage node B)
    // brake +0x2cc, head +0x2f0, reverse +0x314
    LightNodeInfo lights[3];                        // +0x2cc
    CustomVector<int> customVector;                 // +0x338
    void* collisionMeshData;                        // +0x344
    CollisionMesh collisionMesh;                    // +0x348
    unsigned char unobserved34c[0x384 - 0x34c];
    bool exploding;                                 // +0x384
    bool explosionFinished;                         // +0x385
    bool fireSwitch;                                // +0x386
    unsigned char unobserved387[0x388 - 0x387];
    int doorSoundSuppression;                       // +0x388
    CCarMorphingMesh* morphingMesh;                 // +0x38c
    bool field390;                                  // +0x390
    bool field391;                                  // +0x391
    unsigned char unobserved392[0x398 - 0x392];
    int maxHealth;                                  // +0x398
    int health;                                     // +0x39c
    int achievementId;                              // +0x3a0
    int field3a4;                                   // +0x3a4
    unsigned char unobserved3a8[0x3ac - 0x3a8];
    int sirenChannel;                               // +0x3ac
    unsigned char unobserved3b0[0x3c4 - 0x3b0];
    glitch::scene::ISceneNodeAnimator* explosionAnimator;   // +0x3c4
    glitch::scene::ITimelineController* explosionTimeline;  // +0x3c8
    int field3cc;                                   // +0x3cc
    int animationClipIndex;                         // +0x3d0
    float speed;                                    // +0x3d4
    float spinAngle;                                // +0x3d8
    union {
        float field3dc;                             // +0x3dc
        int field3dcWord;
    };
    union {
        float field3e0;                             // +0x3e0
        int field3e0Word;
    };
    float field3e4;                                 // +0x3e4
    int field3e8;                                   // +0x3e8
    bool sceneDropped;                              // +0x3ec
    unsigned char unobserved3ed;
    b2FilterData collisionFilter;                   // +0x3ee
    union {
        bool doorClosed[2];                         // +0x3f4
        struct {
            bool leftDoorClosed;
            bool rightDoorClosed;
        };
    };
    union {
        bool doorClosing[2];                        // +0x3f6
        struct {
            bool leftDoorClosing;
            bool rightDoorClosing;
        };
    };
    union {
        bool doorOpening[2];                        // +0x3f8
        struct {
            bool leftDoorOpening;
            bool rightDoorOpening;
        };
    };
    bool field3fa;                                  // +0x3fa
    bool immobilized;                               // +0x3fb
    float resetDistance;                            // +0x3fc
    unsigned char unobserved400[0x410 - 0x400];
    std::vector<Character*> passengers;             // +0x410
};

// ---------------------------------------------------------------------------
// Boat.

class Boat : public Vehicle {
public:
    // Declared first: Boat's key function, defined below, so this file emits _ZTV4Boat
    // (retail keeps it at 0x64f748 in this translation unit).
    virtual glitch::scene::ISceneNode* grabSceneNode(int type, void*** data);
    virtual void dropSceneNode();
    virtual int setupSceneNode(int model, glitch::scene::ISceneNode* root, int flags, void** cache);
    virtual ~Boat();
    virtual int getProperty(int) const;
    virtual void WarmUp();
    virtual void* getSkinMesh() { return skinNode; }
    virtual void init();
    virtual int getSmallImpactSound() { return s_boatSmallImpactSounds[rand() % 3]; }
    virtual int getMediumImpactSound() { return s_boatMediumImpactSounds[rand() % 3]; }
    virtual int getHardImpactSound() { return s_boatHardImpactSounds[rand() % 3]; }
    virtual void loadExtraNodeElements();
    virtual void startDriving();
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int gear);
    virtual int getLeftEnterAnimation() const;
    virtual int getRightEnterAnimation() const;
    virtual int getLeftExitAnimation() const;
    virtual int getRightExitAnimation() const;
    virtual void spinWheels(float dt);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateWheels(Box2DUserInfo* info);
    virtual void ResetBodyPosition();
    virtual bool isDoorClear(bool, b2Body*) { return true; }
    virtual bool hasDoors() const { return false; }
    virtual bool hasWheels() const { return false; }
    virtual void _handleDestruction(int dt);
    virtual void loadExplosion()
    {
        explosionAnimator = 0;
        explosionTimeline = 0;
    }
    virtual void UpdatePhysic(float);
    virtual bool isDoorOpened(bool) const { return true; }
    virtual bool isDoorOpening(bool) const { return false; }
    virtual void respondToCollision(const Vector3& normal, float force);
    virtual void Load(const Structs::Boat& data);

    Boat();
    void initDynamicHeight();
    void _updateWaterSound();
    // Inferred helper: with the comparison written out in _updateWaterSound, GCC emits its
    // operands in the opposite order from retail.
    bool isDrivenByPlayer() const { return getDriver() == Player::s_player; }
    void getPropellerRatio(float& ratio) const
    {
        switch (propellerState) {
        case 1:
            ratio = propellerSpeed / propellerMaxSpeed;
            break;
        case 3:
            ratio = 0.0f;
            break;
        }
    }

    static const int s_boatSmallImpactSounds[3];
    static const int s_boatMediumImpactSounds[3];
    static const int s_boatHardImpactSounds[3];

    glitch::scene::ISceneNode* hullNode;            // +0x41c
    glitch::scene::ISceneNode* waterNode;           // +0x420
    glitch::scene::ISceneNode* propellerNode;       // +0x424
    glitch::scene::ISceneNode* wakeParents[2];      // +0x428
    glitch::scene::ISceneNode* wakeNodes[2];        // +0x430
    int wakePool;                                   // +0x438
    bool field43c;                                  // +0x43c
    unsigned char unobserved43d[0x440 - 0x43d];
    float leanRate;                                 // +0x440
    float propellerMaxSpeed;                        // +0x444
    int propellerState;                             // +0x448
    float propellerSpeed;                           // +0x44c
    int waterSound;                                 // +0x450, handle of sound 1639 or -1
    int copPool;                                    // +0x454
    float field458;                                 // +0x458
};

// Per-model scene node cache filled by setupSceneNode (offsets in bytes).
struct BoatSceneNodeCache {
    unsigned char unobserved0[44];
    glitch::scene::ISceneNode* bodyMorpher;    // 44
    unsigned char unobserved48[20];
    glitch::scene::ISceneNode* wheelFront;     // 68
    glitch::scene::ISceneNode* wheelBack;      // 72
    glitch::scene::ISceneNode* body;           // 76
    glitch::scene::ISceneNode* waterClipping;  // 80
    glitch::scene::ISceneNode* propeller;      // 84
    glitch::scene::ISceneNode* wakeDummyA;     // 88
    glitch::scene::ISceneNode* wakeDummyB;     // 92
    int wakePool;                              // 96
    int policeLightPool;                       // 100
};

// ---------------------------------------------------------------------------
// Definitions, in reverse retail address order: GCC 4.4 emits these functions (and
// their string literals) in reverse source order, so this order reproduces the retail
// layout of the TU's .rodata.str1.4.

static inline void startEffect(glitch::scene::ISceneNode*& node)
{
    node->setVisible(true);
    glitch::scene::ITimelineController* timeline = node->getAnimators().front()->getTimelineCtrl();
    if (timeline) {
        timeline->setCurrentTime((int)((float)(timeline->startTime + timeline->endTime) * 0.5f));
        timeline->setSpeed(1.0f);
    }
}

static inline void stopEffect(glitch::scene::ISceneNode*& node)
{
    glitch::scene::ITimelineController* timeline = node->getAnimators().front()->getTimelineCtrl();
    if (timeline) {
        timeline->setCurrentTime(timeline->startTime);
        timeline->setSpeed(0.0f);
    }
}

void Boat::ResetBodyPosition()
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
        frontLeft.offset = glitch::core::vector3df(50.0f, front.Y, 30.0f);
        frontRight.offset = glitch::core::vector3df(-50.0f, front.Y, 30.0f);
        const glitch::core::vector3df rear = wheels[2].node->getPosition();
        rearLeft.offset = glitch::core::vector3df(50.0f, rear.Y, 30.0f);
        rearRight.offset = glitch::core::vector3df(-50.0f, rear.Y, 30.0f);
        bodyOffset = (frontLeft.offset + frontRight.offset + rearLeft.offset + rearRight.offset)
            / static_cast<float>(wheelCount);
    }
    resetDistance = 1000.0f;
}

void Boat::CreateWheels(Box2DUserInfo*)
{
    VehicleWheel* wheel = wheels;
    if (wheel[0].node) {
        VehicleWheel& frontLeft = wheel[0];
        VehicleWheel& frontRight = wheel[1];
        VehicleWheel& rearLeft = wheel[2];
        VehicleWheel& rearRight = wheel[3];
        const glitch::core::vector3df front = frontLeft.node->getPosition();
        frontLeft.offset = glitch::core::vector3df(50.0f, front.Y, 30.0f);
        frontRight.offset = glitch::core::vector3df(-50.0f, front.Y, 30.0f);
        const glitch::core::vector3df rear = wheels[2].node->getPosition();
        rearLeft.offset = glitch::core::vector3df(50.0f, rear.Y, 30.0f);
        rearRight.offset = glitch::core::vector3df(-50.0f, rear.Y, 30.0f);
        bodyOffset = (frontLeft.offset + frontRight.offset + rearLeft.offset + rearRight.offset)
            / static_cast<float>(wheelCount);
    }
}

static inline float degToRad(float degrees) { return degrees * glitch::core::DEGTORAD; }

// Response curve of the player's steering input.
static inline float steeringCurve(float amount)
{
    if (amount == 0.0f)
        return 0.0f;
    if (amount == 1.0f)
        return 1.0f;
    return powf(amount, 1.618034f);
}

// Moves the boat for one physics step. Adapted from West Coast Hustle's Vehicle::UpdatePhysic: contact
// points, side friction at both ends of the hull, the driving force, steering, and one spring per
// contact point that follows the water or ground height.
void Boat::UpdatePhysic(float dt)
{
    leanRate = dt;
    if (!((wheels[0].field2c < 0.0f && wheels[3].field2c < 0.0f && wheels[1].field2c > 0.0f && wheels[2].field2c > 0.0f)
            || (wheels[1].field2c < 0.0f && wheels[2].field2c < 0.0f && wheels[0].field2c > 0.0f && wheels[3].field2c > 0.0f)
            || (wheels[0].field2c < 0.0f && wheels[2].field2c < 0.0f && wheels[3].field2c > 0.0f && wheels[1].field2c > 0.0f)
            || (wheels[1].field2c < 0.0f && wheels[3].field2c < 0.0f && wheels[2].field2c > 0.0f && wheels[0].field2c > 0.0f)
            || !(speed > 0.01f))
        || resetDistance > 0.0f) {
        resetDistance += dt * -1000.0f;
        if (resetDistance < 0.0f)
            resetDistance = 0.0f;
        for (int i = 0; i < wheelCount; ++i)
            sceneNode->getAbsoluteTransformation().transformVect(wheels[i].position, wheels[i].offset);
    }
    if (!driver) {
        accelerationAmount = 0.0f;
        turnAmount = 0.0f;
        brakeAmount = 0.0f;
        pitch = 0.0f;
    }
    if (propellerNode) {
        const int state = propellerState;
        if (state == 1 || state == 3) {
            float ratio;
            getPropellerRatio(ratio);
            turnAmount *= ratio;
            accelerationAmount *= ratio;
        }
    }

    const float frontAngle = steeringAngle * 0.3f;
    b2Vec2 frontImpulse(cosf(frontAngle), sinf(frontAngle));
    const float rearAngle = steeringAngle * -0.7f;
    b2Vec2 rearImpulse(cosf(rearAngle), sinf(rearAngle));
    frontImpulse = b2Mul(body->R, frontImpulse);
    rearImpulse = b2Mul(body->R, rearImpulse);
    const b2Vec2 frontVelocity = body->GetLinearVelocityFromWorldPoint(
        b2Vec2((wheels[0].position.X + wheels[1].position.X) * 0.5f / 100.0f,
               (wheels[0].position.Y + wheels[1].position.Y) * 0.5f / 100.0f));
    const b2Vec2 rearVelocity = body->GetLinearVelocityFromWorldPoint(
        b2Vec2((wheels[2].position.X + wheels[3].position.X) * 0.5f / 100.0f,
               (wheels[2].position.Y + wheels[3].position.Y) * 0.5f / 100.0f));
    if (driver && !driver->isCurrentPlayer()) {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 0.5f * mass * 0.15f;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 0.5f * mass * 0.15f;
    } else {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 1.2f * mass * 0.15f;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 1.2f * mass * 0.15f;
    }

    b2Vec2 drag;
    // Inferred: retail loads the body before the test, so both ways to the zero drag share one block.
    b2Body* const hull = body;
    if (!field1a9 || !(speed > 0.5f)) {
        drag.SetZero();
    } else {
        drag = hull->GetLinearVelocityFromWorldPoint(
            b2Vec2((wheels[2].position.X + wheels[3].position.X) * 0.5f / 100.0f,
                   (wheels[2].position.Y + wheels[3].position.Y) * 0.5f / 100.0f));
        const float length = drag.Length();
        if (length != 0.0f)
            drag *= dragFactor / length;
    }
    driveForce = -body->R.col2;
    driveForce *= 2.0f * targetSpeed;

    Vector3 normal = (physics->material[1].normal + physics->material[2].normal
        + physics->material[3].normal + physics->material[4].normal) / 4.0f;
    normal.normalize();
    const float weight = normal.dotProduct(Vector3(0.0f, 0.0f, mass * 9.8f));
    normal = normal * weight;

    if (!(state225 & 1) && !(flags & 0x20)) {
        const Vector3 center = (wheels[2].position + wheels[3].position) * 0.5f;
        const float level = center.Z;
        const bool afloat = physics->GetWaterHeight(center) > level
            && physics->material->type == PhysicAttributes::MATERIAL_TYPE_WATER;
        if (hasAWheelDown() || afloat) {
            const float healthRatio = (float)health / (float)maxHealth;
            float maximum;
            if (healthRatio > 0.3f)
                maximum = maxSpeed2a0;
            else if (healthRatio < 0.15f)
                maximum = maxSpeed2a0 * 0.15f * 2.0f;
            else
                maximum = healthRatio * maxSpeed2a0 * 2.0f;
            if ((flags & 0x10000000) && Player::s_player->getVehicle()) {
                maximum = (float)((double)maximum * ((double)turnAmount * -0.7 + 1.0));
                const Vector3 difference = Player::s_player->getVehicle()->GetPosition() - GetPosition();
                maximum += maximum * glitch::core::clamp(difference.dotProduct(GetFront()) / 4500.0f, -1.0f, 1.0f) * 0.67f;
            }
            const b2Vec2 rearPoint((wheels[2].position.X + wheels[3].position.X) * 0.5f / 100.0f,
                (wheels[2].position.Y + wheels[3].position.Y) * 0.5f / 100.0f);
            const b2Vec2 frontPoint((wheels[0].position.X + wheels[1].position.X) * 0.5f / 100.0f,
                (wheels[0].position.Y + wheels[1].position.Y) * 0.5f / 100.0f);
            if (physics->material->type == PhysicAttributes::MATERIAL_TYPE_WATER || afloat || field43c) {
                // In the water the engine keeps its full force.
            } else {
                // Aground: a weaker rudder, a strong drag and no engine force.
                turnAmount *= 0.75f;
                drag = body->GetLinearVelocityFromWorldPoint(rearPoint);
                const float length = drag.Length();
                if (length > 0.0f)
                    drag *= dragFactor * 5.0f / length * 0.75f;
                maximum = 0.0f;
            }
            if (physics && !physics->isBlocked()) {
                const b2Vec2 current = body->GetLinearVelocity();
                const float speedSQ = b2Dot(current, current);
                const float limitSQ = targetSpeed29c * targetSpeed29c;
                if (speedSQ > limitSQ)
                    body->SetLinearVelocity(limitSQ / speedSQ * body->GetLinearVelocity());
                else if (speedSQ != limitSQ) {
                    b2Vec2 force;
                    if (speed < maximum)
                        force = driveForce;
                    else
                        force.SetZero();
                    body->ApplyForce(force - drag, rearPoint);
                }
                body->ApplyImpulse(rearImpulse, rearPoint);
                body->ApplyImpulse(frontImpulse, frontPoint);
            } else {
                // Against a wall: only a force that leads away from it is applied.
                Vector3 wall = -physics->material->wallNormal;
                if (physics->material->normal.Z < -wall.Z)
                    wall = physics->material->normal;
                const Vector3 force(driveForce.x, driveForce.y, 0.0f);
                const Vector3 motion(body->GetLinearVelocity().x, body->GetLinearVelocity().y, 0.0f);
                wall.Z = 0.0f;
                wall.normalize();
                if (!(force.dotProduct(wall) < 0.0f || motion.dotProduct(wall) < 0.0f)) {
                    body->ApplyForce(b2Vec2(force.X, force.Y), rearPoint);
                } else {
                    body->SetLinearVelocity(b2Vec2(0.0f, 0.0f));
                    body->SetAngularVelocity(0.0f);
                    for (int i = 0; i < wheelCount; ++i)
                        wheels[i].field30 = 0.0f;
                    velocity.set(0.0f, 0.0f, 0.0f);
                    previousVelocity.set(0.0f, 0.0f, 0.0f);
                }
                physics->blocked = false;
            }
        }
    }

    if (state225 & 1) {
        int contacts = 0;
        for (int i = 0; i < wheelCount; ++i) {
            if (wheels[i].onGround || wheels[i].squishHeight < 0.0f)
                ++contacts;
        }
        const float grip = contacts * 0.25f;
        const float linearFactor = b2Clamp(1.0f - dt * grip * 1.5f, 0.0f, 1.0f);
        const float angularFactor = b2Clamp(1.0f - dt * grip * 1.5f, 0.0f, 1.0f);
        const b2Vec2 current = body->GetLinearVelocity();
        body->SetLinearVelocity(linearFactor * current);
        body->SetAngularVelocity(body->GetAngularVelocity() * angularFactor);
        if (b2Dot(body->GetLinearVelocity(), body->GetLinearVelocity()) + body->GetAngularVelocity() < 0.001f) {
            Stop();
            field225 = false;
        }
    }

    for (int i = 0; i < wheelCount; ++i) {
        const PhysicMaterial& surface = physics->getMaterial(i + 1);
        if (surface.type == PhysicAttributes::MATERIAL_TYPE_CLIFF && wheels[i].onGround) {
            const b2Vec2 push(surface.normal.X, surface.normal.Y);
            const b2Vec2 motion = body->GetLinearVelocity();
            body->SetLinearVelocity(push + motion);
        }
    }

    if (!(state225 & 1)) {
        // The player's input follows a curve and loses effect with the speed.
        const float steer = turnAmount;
        float angle;
        if (driver && driver->isCurrentPlayer()) {
            angle = steeringCurve(turnAmount) * degToRad(steeringLimit) * (turnLeft ? 1.0f : -1.0f)
                * (1.0f - speed / maxSpeed2a0 * steeringSpeedFactor) * steeringScale;
        } else {
            const float limit = steeringLimit * glitch::core::DEGTORAD;
            angle = limit * steer * (turnLeft ? 1.0f : -1.0f) * steeringScale;
        }
        steeringAngle = -angle;
    }

    const Vector3 delta = velocity - previousVelocity;
    float slope = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        if (physics)
            slope = delta.dotProduct(-physics->getMaterial(i + 1).normal) * 100.0f * dt;
        const float acceleration = dt * -1961.33f + slope;
        const float height = wheels[i].position.Z;
        const float water = physics->GetWaterHeight(wheels[i].position);
        float lift;
        if (field1a8) {
            wheels[i].position.Z = water + floatHeight;
            wheels[i].field30 = 0.0f;
            lift = -acceleration;
        } else if (height < water) {
            lift = -acceleration * (height - water) / floatHeight;
            if (__builtin_fabsf(wheels[i].field30) > 0.0f) {
                const float damping = dt * 600.0f;
                if (wheels[i].field30 > 0.0f)
                    wheels[i].field30 -= damping;
                else
                    wheels[i].field30 += damping;
            }
        } else {
            lift = 0.0f;
        }
        wheels[i].field30 += acceleration + lift;
    }
    if ((wheels[0].field28 < 0.0f && wheels[3].field28 < 0.0f && wheels[1].field28 > 0.0f && wheels[2].field28 > 0.0f)
        || (wheels[1].field28 < 0.0f && wheels[2].field28 < 0.0f && wheels[0].field28 > 0.0f && wheels[3].field28 > 0.0f)) {
        for (int i = 0; i < wheelCount; ++i)
            wheels[i].field30 = 0.0f;
    }
    if (wheels[0].field28 < 0.0f && wheels[2].field28 < 0.0f && wheels[3].field28 > 0.0f && wheels[1].field28 > 0.0f) {
        wheels[3].field30 = wheels[1].field30 = 0.0f;
    }
    if (wheels[1].field28 < 0.0f && wheels[3].field28 < 0.0f && wheels[2].field28 > 0.0f && wheels[0].field28 > 0.0f) {
        wheels[2].field30 = wheels[0].field30 = 0.0f;
    }

    groundOffset = physics->GetHeight(GetPosition(), getBoundingBox().getExtent().Z, 0, false);
    float rise = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        float extra;
        float low;
        switch (i) {
        case 0:
        case 1:
            extra = 100.0f;
            low = 0.0f;
            break;
        default:
            extra = 0.0f;
            low = springLow;
            break;
        }
        VehicleWheel& wheel = wheels[i];
        wheel.squishHeight = wheel.onGround && physics->getMaterial(i + 1).triangle != 0x5ffd
            ? physics->GetHeight(wheel.position, getBoundingBox().getExtent().Z, i + 1, false)
            : physics->GetHeightFrom(0, getBoundingBox().getExtent().Z, wheel.position, i + 1);
        wheel.field28 = (wheel.squishHeight - wheel.position.Z) * physics->getMaterial(i + 1).normal.Z;
        wheel.field28 = glitch::core::clamp(wheel.field28, -low, extra + springHigh);
        wheel.onGround = false;
        wheel.position.Z += dt * wheel.field30;
        if (wheel.position.Z < wheel.squishHeight) {
            wheel.position.Z = wheel.squishHeight;
            if (physics)
                rise = (-physics->getMaterial(i + 1).normal).dotProduct(velocity) * 100.0f;
            wheel.field30 = rise;
        }
        if (wheel.squishHeight + 1.0f >= wheel.position.Z)
            wheel.onGround = true;
        wheel.field2c = wheel.field28;
    }

    if (isAirborne() && !isInWater()) {
        jumping = true;
    } else if (jumping) {
        jumping = false;
        if (getDriver() == Player::s_player)
            Player::s_player->jumpFinished();
    }
    // The trails restart when the boat does not skid or a rear contact point is off the ground.
    if ((!(flags & 2) && field264 <= 0.0f) || !wheels[2].onGround || !wheels[3].onGround) {
        for (int i = 0; i < wheelCount; ++i) {
            if (wheels[i].trail)
                wheels[i].trail->restart = true;
        }
    }
    HandleLights(dt);
    if (accelerationAmount == 0.0f && brakeAmount == 0.0f && turnAmount == 0.0f)
        body->angularVelocity = _accelerateVelocity(body->angularVelocity, 0.0f, 0.2f, dt);
    field1a8 = false;
}

// Places the scene node after a physics step, as Car::stepPhysic does. The hull also leans against its
// sideways motion, and both tilt angles are limited to 45 degrees.
void Boat::stepPhysic()
{
    const VehicleWheel& wheel0 = wheels[0];
    const VehicleWheel& wheel1 = wheels[1];
    const VehicleWheel& wheel2 = wheels[2];
    const VehicleWheel& wheel3 = wheels[3];
    sceneNode->getAbsoluteTransformation().rotateVect(transformedOffset, bodyOffset);
    Vector3 position(body->position.x * 100.0f, body->position.y * 100.0f,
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
    if (!field43c) {
        const Vector3 motion = velocity;
        const float speedSQ = motion.getLengthSQ();
        if (speedSQ != 0.0f) {
            const float sideways = motion.dotProduct(flatRight);
            const float slip = speedSQ > 0.01f ? sideways * sideways / speedSQ : 0.0f;
            const float ratio = speed / maxSpeed2a0;
            const float target = glitch::core::clamp(
                (turnLeft ? 1.0f : -1.0f) * (1.0f - slip) * 0.35f * turnAmount * ratio, -1.25f, 1.25f);
            rotationY = glitch::core::clamp(
                rotationY + leanRate * ((target - rotationY) / 0.75f), -0.225f, 0.225f);
        } else {
            rotationY = 0.0f;
        }
    }
    if (Vector3(0.0f, 0.0f, 1.0f).dotProduct(right) > 0.0f)
        rightAngle = -rightAngle;
    if (Vector3(0.0f, 0.0f, 1.0f).dotProduct(forward) < 0.0f)
        forwardAngle = -forwardAngle;
    const float roll = glitch::core::clamp(rightAngle, -glitch::core::PI / 4.0f, glitch::core::PI / 4.0f);
    const float pitch = glitch::core::clamp(forwardAngle, -glitch::core::PI / 4.0f, glitch::core::PI / 4.0f);
    if (forwardAngle != pitch || rightAngle != roll) {
        for (int i = 0; i < wheelCount; ++i)
            wheels[i].field30 = 0.0f;
    }
    glitch::core::quaternion yawRotation;
    glitch::core::quaternion pitchRotation;
    glitch::core::quaternion rollRotation;
    yawRotation.fromAngleAxis(rotationZ * glitch::core::DEGTORAD, Vector3(0.0f, 0.0f, 1.0f));
    pitchRotation.fromAngleAxis(pitch, Vector3(1.0f, 0.0f, 0.0f));
    rollRotation.fromAngleAxis(roll, Vector3(0.0f, 1.0f, 0.0f));
    sceneNode->setRotation(yawRotation * pitchRotation * rollRotation);
    sceneNode->setPosition(position);
    sceneNode->slot46(0);
    if (getDriver() == Player::s_player) {
        const float distance = position.getDistanceFrom(previousPosition);
        if (GetMetatype() == 96 && !isInWater() && !isOnWater())
            Player::s_player->addDistanceTravelled(distance, 1);
        else
            Player::s_player->addDistanceTravelled(distance, 3);
        if (field264 > 0.0f)
            Player::s_player->addCurrentDriftDistance(distance);
        if (jumping)
            Player::s_player->addCurrentJumpDistance(distance);
    }
    previousPosition = position;
}

void Boat::respondToCollision(const Vector3& normal, float force)
{
    const Vector3 forwardVector = GetFront();
    const float forward = (normal / force).dotProduct(forwardVector);
    const Vector3 sideVector = GetRight();
    const float side = (normal / force).dotProduct(sideVector);
    {
        VehicleWheel& wheel = wheels[0];
        const float spin = wheel.field30;
        wheel.field30 = spin + glitch::core::clamp((side - forward) * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel& wheel = wheels[1];
        const float spin = wheel.field30;
        wheel.field30 = spin + glitch::core::clamp((-forward - side) * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel& wheel = wheels[2];
        const float spin = wheel.field30;
        wheel.field30 = spin + glitch::core::clamp((forward + side) * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel& wheel = wheels[3];
        const float spin = wheel.field30;
        wheel.field30 = spin + glitch::core::clamp((forward - side) * force * 15.0f, 0.0f, 700.0f);
    }
    wheels[0].onGround = false;
    wheels[1].onGround = false;
    wheels[2].onGround = false;
    wheels[3].onGround = false;
}

// One physics step: keeps the last velocity, drives the two wake effects from the speed over water,
// tilts the hull and wheel nodes, and lays the enabled-node (shadow) on the ground normal.
void Boat::step()
{
    if (!isEnabled())
        return;
    if (driver && driver->isCurrentPlayer())
        UpdateCarTireTrails(1, 192);
    flags &= ~15u;
    turnLeft = false;
    turnAmount = 0.0f;
    previousVelocity = velocity;
    velocity = Vector3(body->linearVelocity.x, body->linearVelocity.y, velocity.Z);

    const Vector3 position = GetPosition();
    const float wakeSpeed = maxSpeed2a0 * 0.2;
    const float excess = speed - wakeSpeed;
    const float ratio = excess / (maxSpeed2a0 - wakeSpeed);
    const bool onWater = physics->material->type == PhysicAttributes::MATERIAL_TYPE_WATER;
    if (wakeParents[0]) {
        wakeNodes[0]->setVisible(true);
        glitch::scene::ITimelineController* timeline = wakeNodes[0]->getAnimators().front()->getTimelineCtrl();
        if (timeline) {
            if (position.Z < 0.0f && excess > 0.0f && onWater) {
                timeline->setCurrentTime((int)((float)(timeline->startTime + timeline->endTime) * 0.5f * ratio));
            } else {
                timeline->setCurrentTime(timeline->startTime);
                wakeNodes[0]->getAnimators().front()->slot4(0, 0);
            }
        }
    }
    if (wakeParents[1]) {
        wakeNodes[1]->setVisible(true);
        glitch::scene::ITimelineController* timeline = wakeNodes[1]->getAnimators().front()->getTimelineCtrl();
        if (timeline) {
            if (position.Z < 0.0f && excess > 0.0f && onWater)
                timeline->setCurrentTime((int)((float)(timeline->startTime + timeline->endTime) * 0.5f * ratio));
            else
                timeline->setCurrentTime(timeline->startTime);
        }
    }
    _updateWaterSound();
    rotationZ = body->m_angle * -glitch::core::RADTODEG;
    _setYaw(rotationZ * glitch::core::DEGTORAD);

    if (!field43c) {
        if (!isDead()) {
            hullNode->setPosition(Vector3(0.0f, 0.0f,
                (wheels[0].field3c + wheels[1].field3c + wheels[2].field3c + wheels[3].field3c) / 4.0f));
            hullNode->setRotation(glitch::core::quaternion(Vector3(0.0f, rotationY, 0.0f)));
        } else {
            hullNode->setPosition(Vector3(0.0f, 0.0f, 0.0f));
            hullNode->setRotation(glitch::core::quaternion(0.0f, 0.0f, 0.0f));
        }
    }
    for (int i = 0; i < wheelCount; i += 2) {
        const Vector3 left = wheels[i].offset + Vector3(0.0f, 0.0f, wheelSpacing + wheels[i].field28);
        const Vector3 right = wheels[i + 1].offset + Vector3(0.0f, 0.0f, wheelSpacing + wheels[i + 1].field28);
        wheels[i].node->setPosition((left + right) * 0.5f);
    }
    if (enabledSceneNode) {
        Vector3 ground = GetPosition();
        ground.Z = groundOffset + 3.0f;
        enabledSceneNode->setPosition(ground);
        const Vector3 normal = physics->material->normal;
        glitch::core::quaternion yaw;
        glitch::core::quaternion tilt;
        if (normal.dotProduct(Vector3(0.0f, 0.0f, 1.0f)) <= -1.0f)
            tilt.fromAngleAxis(glitch::core::PI, Vector3(0.0f, 0.0f, 1.0f));
        else
            tilt.rotationFromTo(physics->material->normal, Vector3(0.0f, 0.0f, 1.0f));
        yaw.fromAngleAxis(rotationZ * glitch::core::DEGTORAD, Vector3(0.0f, 0.0f, 1.0f));
        enabledSceneNode->setRotation(tilt * yaw);
    }
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].squishHeight = 0.0f;
}

Boat::Boat()
{
    propellerMaxSpeed = 0.03f;
    propellerState = 0;
    propellerSpeed = 0.0f;
    waterSound = -1;
    isPlayerVehicle = false;
    wheelCount = 4;
    wheels = new (CustomAlloc(wheelCount * sizeof(VehicleWheel),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Boat.cpp", 52, 2)) VehicleWheel[wheelCount];
    for (int i = 0; i < wheelCount; i++)
        wheels[i].reset();
    field125 = true;
}

Boat::~Boat()
{
}

// Loops the water sound while the player drives this boat faster than 2 on water. Volume and
// pitch follow the speed.
void Boat::_updateWaterSound()
{
    SoundManager* sound = SoundManager::getInstance();
    const unsigned short material = physics->material->type;
    const int water = PhysicAttributes::MATERIAL_TYPE_WATER;
    const float height = GetPosition().Z;
    if (speed > 2.0f && isDrivenByPlayer() && material == water && height < 0.0f) {
        const float excess = speed - 2.0f;
        float volume = excess * 0.0625f;
        // Written out: glitch::core::clamp gives the same code except for the operand order of
        // the product with getSfxVolume() below.
        volume = volume < 0.0f ? 0.0f : volume;
        volume = volume < 1.0f ? volume : 1.0f;
        float pitch;
        if (volume == 1.0f)
            pitch = 1.1f;
        else if (volume < 0.5f)
            pitch = excess * 0.3f * 0.125f + 0.7f;
        else
            pitch = (excess - 8.0f) * (1.1f - 1.0f) * 0.125f + 1.0f;
        if (waterSound == -1)
            waterSound = SoundManager::getInstance()->play(1639, true, 0, true);
        sound->setVolume(1639, waterSound, volume * sound->getSfxVolume());
        sound->setPitch(1639, waterSound, pitch);
    } else if (waterSound != -1) {
        sound->stop(1639, waterSound, 0.0f);
        waterSound = -1;
    }
}

void Boat::WarmUp()
{
    LevelObject::WarmUp();
    if (s_nodePoolID[objectType] != 0xff) {
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        manager->manage(s_nodePoolID[objectType], this, 26);
    }
}

glitch::scene::ISceneNode* Boat::grabSceneNode(int type, void***)
{
    void** info;
    glitch::scene::ISceneNode* const result = Vehicle::grabSceneNode(type ? type : 26, &info);
    wheels[0].node = (glitch::scene::ISceneNode*)info[17];
    wheels[2].node = (glitch::scene::ISceneNode*)info[18];
    hullNode = (glitch::scene::ISceneNode*)info[19];
    propellerNode = (glitch::scene::ISceneNode*)info[21];
    wakeParents[0] = (glitch::scene::ISceneNode*)info[22];
    wakeParents[1] = (glitch::scene::ISceneNode*)info[23];
    SceneNodeManager* manager = SceneNodeManager::getInstance();
    if (GameObjectManager::isCop(this)) {
        copPool = (int)info[25];
        beaconNode = manager->grab(copPool, 0, 0, 0);
        beaconNode->setVisible(false);
        hullNode->addChild(beaconNode);
    }
    if (wakeParents[0] || wakeParents[1]) {
        wakePool = (int)info[24];
        if (wakeParents[0]) {
            wakeNodes[0] = manager->grab(wakePool, 0, 0, 0);
            wakeNodes[0]->setVisible(false);
            glitch::scene::ITimelineController* timeline =
                wakeNodes[0]->getAnimators().front()->getTimelineCtrl();
            if (timeline)
                timeline->setSpeed(0.0f);
            wakeParents[0]->addChild(wakeNodes[0]);
        }
        if (wakeParents[1]) {
            wakeNodes[1] = manager->grab(wakePool, 0, 0, 0);
            wakeNodes[1]->setVisible(false);
            glitch::scene::ITimelineController* timeline =
                wakeNodes[1]->getAnimators().front()->getTimelineCtrl();
            if (timeline)
                timeline->setSpeed(0.0f);
            wakeParents[1]->addChild(wakeNodes[1]);
        }
    }
    waterNode = (glitch::scene::ISceneNode*)info[20];
    const unsigned int material =
        GS3DStuff::CreateMaterialRenderer("UNLIT_NON_TEXTURED_NO_COLORMASK", (E_CUSTOM_MATERIAL_TYPE)22);
    GS3DStuff::ChangeMaterialType((glitch::collada::CMeshSceneNode*)waterNode, 0, material);
    waterNode->setRenderingLayer(145);
    skinNode->setRenderingLayer(200);
    enableBackfaceCulling(true);
    if (flags4 & 1)
        CreateBody();
    return result;
}

void Boat::dropSceneNode()
{
    Vehicle::dropSceneNode();
    hullNode = 0;
    waterNode = 0;
    propellerNode = 0;
    SceneNodeManager* manager = SceneNodeManager::getInstance();
    if (wakeParents[0])
        manager->drop(wakePool, wakeNodes[0]);
    if (wakeParents[1])
        manager->drop(wakePool, wakeNodes[1]);
    if (beaconNode)
        manager->drop(copPool, beaconNode);
    wakeParents[0] = 0;
    wakeParents[1] = 0;
    beaconNode = 0;
    wakeNodes[0] = 0;
    wakeNodes[1] = 0;
}

int Boat::setupSceneNode(int model, glitch::scene::ISceneNode* root, int flags, void** cache)
{
    int result = Vehicle::setupSceneNode(model, root, flags, cache);
    BoatSceneNodeCache* nodes = reinterpret_cast<BoatSceneNodeCache*>(cache);
    Application::GetInstance();
    nodes->wheelFront = root->getSceneNodeFromUID("wheel_front-node");
    nodes->wheelBack = root->getSceneNodeFromUID("wheel_back-node");
    nodes->bodyMorpher = root->getSceneNodeFromUID("car_body-mesh-morpher");
    nodes->body = root->getSceneNodeFromUID("car_body-node");
    nodes->propeller = root->getSceneNodeFromUID("propellor-mesh");
    nodes->waterClipping = root->getSceneNodeFromUID("water_clipping-mesh");
    nodes->wakeDummyA = root->getSceneNodeFromUID("dummy_p_water_boat_00-node");
    nodes->wakeDummyB = root->getSceneNodeFromUID("dummy_p_water_boat_01-node");
    if (nodes->wakeDummyA || nodes->wakeDummyB)
        nodes->wakePool = SceneNodeManager::getInstance()->findOrCreatePool("./p_water_boat_00.bdae", 32, 0);
    if (GameObjectManager::isCop(this))
        nodes->policeLightPool =
            SceneNodeManager::getInstance()->findOrCreatePool("./light_boat_speedboat_police.bdae", 8, 0);
    return result;
}

void Boat::loadExtraNodeElements()
{
    Application::GetInstance();
    wheels[0].node = sceneNode->getSceneNodeFromUID("wheel_front-node");
    wheels[2].node = sceneNode->getSceneNodeFromUID("wheel_back-node");
    skinNode = sceneNode->getSceneNodeFromUID("car_body-mesh-morpher");
    hullNode = sceneNode->getSceneNodeFromUID("car_body-node");
    propellerNode = sceneNode->getSceneNodeFromUID("propellor-mesh");
    waterNode = sceneNode->getSceneNodeFromUID("water_clipping-mesh");
    wakeParents[0] = sceneNode->getSceneNodeFromUID("dummy_p_water_boat_00-node");
    wakeParents[1] = sceneNode->getSceneNodeFromUID("dummy_p_water_boat_01-node");
    SceneNodeManager* manager = SceneNodeManager::getInstance();
    if (wakeParents[0] || wakeParents[1]) {
        wakePool = SceneNodeManager::getInstance()->findOrCreatePool("./p_water_boat_00.bdae", 8, 0);
        if (wakeParents[0]) {
            wakeNodes[0] = manager->grab(wakePool, 0, 0, 0);
            wakeNodes[0]->setVisible(false);
            glitch::scene::ITimelineController* timeline =
                wakeNodes[0]->getAnimators().front()->getTimelineCtrl();
            if (timeline)
                timeline->setLoop(false);
            wakeParents[0]->addChild(wakeNodes[0]);
        }
        if (wakeParents[1]) {
            wakeNodes[1] = manager->grab(wakePool, 0, 0, 0);
            wakeNodes[1]->setVisible(false);
            glitch::scene::ITimelineController* timeline =
                wakeNodes[1]->getAnimators().front()->getTimelineCtrl();
            if (timeline)
                timeline->setLoop(false);
            wakeParents[1]->addChild(wakeNodes[1]);
        }
    }
    const unsigned int material =
        GS3DStuff::CreateMaterialRenderer("UNLIT_NON_TEXTURED_NO_COLORMASK", (E_CUSTOM_MATERIAL_TYPE)22);
    GS3DStuff::ChangeMaterialType((glitch::collada::CMeshSceneNode*)waterNode, 0, material);
    waterNode->setRenderingLayer(145);
    skinNode->setRenderingLayer(200);
}

void Boat::init()
{
    Vehicle::init();
    field125 = true;
}

void Boat::initDynamicHeight()
{
    float total = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        wheels[i].position.Z = physics->GetWaterHeight(wheels[i].position);
        total += wheels[i].position.Z;
    }
    Vector3 position = GetPosition();
    position.Z = total / wheelCount;
    SetPosition(position);
}

void Boat::playDriveSfx(unsigned int gear)
{
    if (!(flags & 0x10))
        return;
    Character* current = driver;
    if (Player::s_player != current)
        return;
    if (isAirborne() && !field1a8)
        wasAirborne = true;
    if (wasAirborne && hasAWheelDown()) {
        wasAirborne = false;
        SoundManager::getInstance()->fireAndForget(getSmallImpactSound(), GetPosition());
    }
    if (gear > 1)
        _adjustEnginePitch(gear);
}

void Boat::spinWheels(float dt)
{
    if (!propellerNode || !propellerState)
        return;
    SoundManager::getInstance();
    switch (propellerState) {
    case 1:
        propellerSpeed += dt * propellerMaxSpeed / 1000.0f * 0.5f;
        if (propellerSpeed >= propellerMaxSpeed) {
            propellerSpeed = propellerMaxSpeed;
            propellerState = 2;
        }
        break;
    case 3:
        propellerSpeed -= dt / 1000.0f * propellerMaxSpeed * 0.5f;
        if (propellerSpeed <= 0.0f) {
            propellerSpeed = 0.0f;
            propellerState = 0;
        }
        break;
    }
    spinAngle += dt * propellerSpeed;
    glitch::core::quaternion rotation;
    rotation.fromAngleAxis(spinAngle, glitch::core::vector3df(0.0f, 1.0f, 0.0f));
    propellerNode->setRotation(rotation);
}

void Boat::startDriving()
{
    if (propellerNode)
        propellerState = 1;
    Vehicle::startDriving();
}

void Boat::stopDriving()
{
    if (propellerNode)
        propellerState = 3;
    Vehicle::stopDriving();
}

// The burning-boat effects: a destroyed boat with a fire node burns for six seconds
// before it explodes, with the fire and smoke effects and the looping fire sound; a
// damaged boat below 30% health smokes; otherwise the effects and the sound stop.
// Below 30% health the hull material switches once to the damaged texture.
void Boat::_handleDestruction(int dt)
{
    if (secondPooledNode && isDead()) {
        field3a4 += dt;
        if (field3a4 > 5999) {
            field3a4 = 0;
            if (this == Lock::getInstance()->target)
                Lock::getInstance()->setTarget(0);
            explode(true, true);
        }
        startEffect(secondPooledNode);
        if (!skidPlaying && !explosionFlag) {
            SoundManager* sound = SoundManager::getInstance();
            const Vector3& position = GetPosition();
            sound->positionalOverride = true;
            const int handle = sound->playEx(288, &position, true, 1.0f, 0, true, 1.0f, 0);
            sound->positionalOverride = false;
            skidHandle = handle;
            if (handle != -1)
                skidPlaying = true;
        } else if (skidPlaying) {
            SoundManager::getInstance()->setSourcePos(288, skidHandle, GetPosition());
        }
        startEffect(firstPooledNode);
    } else {
        float ratio;
        if (firstPooledNode && (ratio = (float)health / (float)maxHealth) < 0.3 && ratio > 0.0f) {
            startEffect(firstPooledNode);
        } else {
            stopEffect(firstPooledNode);
            stopEffect(secondPooledNode);
            if (skidPlaying) {
                SoundManager::getInstance()->stop(288, skidHandle, 0.0f);
                skidHandle = -1;
                skidPlaying = false;
            }
        }
    }

    if (!repairMaterialPending && (float)health / (float)maxHealth < 0.3) {
        boost::intrusive_ptr<glitch::video::CMaterial> material;
        if (repairMaterialNode)
            material = repairMaterialNode->getMaterial(0).get();
        else
            material = skinNode->getMaterial(0).get();
        GS3DStuff::ChangeMaterialTexture(material, damagedTexture);
        repairMaterialPending = true;
    }
}

int Boat::getProperty(int property) const
{
    if (property == 149)
        return GetMetatype() != 96 && physics->material->type != PhysicAttributes::MATERIAL_TYPE_WATER
            && getSpeed() <= 1.0f;
    return Vehicle::getProperty(property);
}

void Boat::Load(const Structs::Boat& data)
{
    Vehicle::Load(reinterpret_cast<const Structs::Vehicle&>(data));
    field43c = data.fieldEC;
    field458 = data.fieldF0;
}

int Boat::getRightExitAnimation() const
{
    return -1;
}

int Boat::getLeftExitAnimation() const
{
    return -1;
}

int Boat::getRightEnterAnimation() const
{
    return -1;
}

int Boat::getLeftEnterAnimation() const
{
    return -1;
}

// Impact sound ids. The section names only place each table on its own, for the verifier.
const int Boat::s_boatSmallImpactSounds[3] __attribute__((section(".rodata._ZN4Boat23s_boatSmallImpactSoundsE"))) = { 279, 280, 281 };
const int Boat::s_boatMediumImpactSounds[3] __attribute__((section(".rodata._ZN4Boat24s_boatMediumImpactSoundsE"))) = { 276, 277, 278 };
const int Boat::s_boatHardImpactSounds[3] __attribute__((section(".rodata._ZN4Boat22s_boatHardImpactSoundsE"))) = { 273, 274, 275 };
