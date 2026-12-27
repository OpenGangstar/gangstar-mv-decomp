// Helicopter.cpp: one source for the retail translation unit Helicopter.cpp (STT_FILE #13840,
// retail path Game/Gangstar/Vehicle/Helicopter.cpp), verified in got-tools per-TU mode
// (miami_tu_v1). It merges the former per-function units Helicopter.cpp (members),
// HelicopterCreateWheels.cpp, HelicopterPointInPoly.cpp, HelicopterApplyStopCondition.cpp,
// HelicopterResetBodyPosition.cpp, HelicopterSetupSceneNode.cpp, HelicopterGrabSceneNode.cpp,
// HelicopterDestructors.cpp, HelicopterSpinWheels.cpp, HelicopterStartDriving.cpp,
// HelicopterStopDriving.cpp, HelicopterConstructors.cpp and the Helicopter parts of
// VehicleSubclassCollision.cpp, VehicleSubclassLoadExplosion.cpp, VehicleSubclassWarmUp.cpp and
// VehicleSubclassImpactSound.cpp on one class view. Functions appear in retail address order.
// loadExtraNodeElements is folded in from the vehicles pool worker. stepPhysic follows the
// matched Car, Boat and Moto bodies.
//
// Reconstructed from Miami retail assembly; no WCH counterpart exists for most bodies.
// CreateWheels, ResetBodyPosition and the WarmUp override adapt gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984 (Vehicle::CreateWheels, Vehicle::ResetBodyPosition,
// src/game/vehicles/Vehicle.cpp:665) and the LevelObject declarations follow the same commit;
// see src/game/world/WCH-LICENSE.txt. The Box2D shape definitions follow
// src/game/characters/CharacterInitPhysic.cpp. Partial Miami ABI view: offsets follow the
// retail loads and stores, and field and sound names are inferred from use.
//
// Virtual slot order follows the retail _ZTV10Helicopter vtable (428 bytes: 102 primary slots
// and the secondary marker base at +44). loadExtraNodeElements is declared first in Helicopter,
// so this source emits the vtable, as retail does. hasWheels, hasDoors, _processAccel,
// _processBrake, UpdateCarSounds and loadExplosion are header-inline overrides, WEAK in retail;
// the vtable references them.
// SoundManager::play(int, bool, int, bool) is header-inline; every call fixes its last argument
// to true, so GCC emits a local IPA clone, as retail does (.clone.1 at 0x340b2c).
// The unit compiles with -finline-limit=40 (every size matches retail for limits 38 to 46). With
// the default limit GCC inlines the first play call of startDriving; retail calls the clone
// there. setupRenderLayer is always_inline so the limit does not outline it.

void* CustomAlloc(unsigned int size, const char* file, int line, int category);
void operator delete(void*) throw();
inline void* operator new[](unsigned int, void* where) { return where; }
extern "C" long lrand48();
extern "C" double sqrt(double);
extern "C" float acosf(float);
extern "C" float sinf(float);
extern "C" float cosf(float);

static inline int rand()
{
    return (int)lrand48();
}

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
    T X;
    T Y;
    T Z;

    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator+(const vector3d& other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d operator*(const T v) const { return vector3d(X * v, Y * v, Z * v); }
    vector3d& operator+=(const vector3d& other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d& operator*=(const T v)
    {
        X *= v;
        Y *= v;
        Z *= v;
        return *this;
    }
    vector3d operator/(const T v) const
    {
        T i = (T)1.0 / v;
        return vector3d(X * i, Y * i, Z * i);
    }
    T dotProduct(const vector3d& other) const
    {
        return X * other.X + Y * other.Y + Z * other.Z;
    }
    vector3d crossProduct(const vector3d& other) const
    {
        return vector3d(-other.Y * Z + other.Z * Y, -other.Z * X + Z * other.X, Y * -other.X + other.Y * X);
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return (T)sqrt((double)(X * X + Y * Y + Z * Z)); }
    __attribute__((always_inline)) T getDistanceFrom(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLength();
    }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    vector3d& normalize();
    void rotateYZBy(double degrees, const vector3d& center = vector3d());
    void rotateXYBy(double degrees, const vector3d& center = vector3d());
};
typedef vector3d<float> vector3df;

const float PI = 3.14159265359f;
const float DEGTORAD = PI / 180.0f;
const float RADTODEG = 180.0f / PI;

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion(const vector3d<float>& vec) { set(vec.X, vec.Y, vec.Z); }
    quaternion& set(float x, float y, float z);
    quaternion operator*(const quaternion& other) const;
    vector3d<float> operator*(const vector3d<float>& v) const;
    quaternion& fromAngleAxis(float angle, const vector3d<float>& axis);
    quaternion& rotationFromTo(const vector3d<float>& from, const vector3d<float>& to);
    void toEulerDegree(vector3d<float>& euler) const;

    float X;
    float Y;
    float Z;
    float W;
};

template<class T> class CMatrix4 {
public:
    const T& operator[](unsigned int index) const { return M[index]; }
    // always_inline: the unit's inline limit would outline it, retail does not.
    __attribute__((always_inline)) void rotateVect(vector3d<float>& out, const vector3d<float>& in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10];
    }
    __attribute__((always_inline)) void transformVect(vector3d<float>& out, const vector3d<float>& in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8] + M[12];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9] + M[13];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10] + M[14];
    }

    T M[16];
    bool definitelyIdentityMatrix;
};

template<class T>
class line3d {
public:
    line3d(const vector3d<T>& start_, const vector3d<T>& end_) : start(start_), end(end_) {}

    vector3d<T> start;
    vector3d<T> end;
};

template<class T>
class plane3d {
public:
    plane3d(const vector3d<T>& point, const vector3d<T>& normal) : Normal(normal)
    {
        recalculateD(point);
    }
    void recalculateD(const vector3d<T>& point) { D = -point.dotProduct(Normal); }
    bool getIntersectionWithLimitedLine(const vector3d<T>& linePoint1,
        const vector3d<T>& linePoint2, vector3d<T>& outIntersection) const;

    vector3d<T> Normal;
    T D;
};

template<class T>
class aabbox3d {
public:
    bool intersectsWithSegment(const line3d<T>& line, T& outStart, T& outEnd) const;
    vector3d<T> getExtent() const { return MaxEdge - MinEdge; }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}
namespace video { class IVideoDriver; }
namespace io { class IAttributes; class SAttributeReadWriteOptions; }
namespace scene {
class IMesh : public IReferenceCounted {
};

class ISceneNodeAnimator;
class ITriangleSelector;

class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned);
    virtual void onUpdateTime(unsigned);
    virtual void render(void*);
    virtual unsigned getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const core::aabbox3d<float>& getBoundingBox() const;            // +0x30
    virtual const void* getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool visible);                                  // +0x48
    virtual int getID() const;
    virtual void setID(int);
    virtual const char* getUID() const;
    virtual unsigned getScopeID() const;
    virtual void addChild(ISceneNode* child);                               // +0x5c
    virtual bool removeChild(ISceneNode*);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(ISceneNodeAnimator*);
    virtual void removeAnimator(ISceneNodeAnimator*);
    virtual void removeAnimators();
    virtual void addBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimators();
    virtual void* getMaterial(unsigned) const;
    virtual unsigned getMaterialCount() const;
    virtual void notifyMaterialChanged();
    virtual const core::vector3df& getScale() const;
    virtual void setScale(const core::vector3df&);
    virtual const core::quaternion& getRotation() const;                    // +0x98
    virtual void setRotation(const core::quaternion& rotation);             // +0x9c
    virtual const core::vector3df& getPosition() const;                     // +0xa0
    virtual void setPosition(const core::vector3df& position);              // +0xa4
    virtual void* getUserProperty() const;
    virtual const char* getUserPropertyStr() const;
    virtual ITriangleSelector* getTriangleSelector() const;
    virtual void setTriangleSelector(ITriangleSelector*);
    virtual void updateAbsolutePosition(bool);                              // +0xb8
    virtual int getType() const;
    virtual ISceneNode* clone();
    virtual void setGameData(void*);
    virtual void* getGameData() const;
    virtual void setCameraOffset(float);
    virtual float getCameraOffset() const;
    virtual void setRenderingLayer(int layer);                              // +0xd4

    ISceneNode* getSceneNodeFromUID(const char* uid);
    core::vector3df getAbsolutePosition() const;
};
}
}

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
template<class T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px != 0)
            px->drop();
    }
    T* px;
};
}

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x_, float y_) : x(x_), y(y_) {}
    void SetZero() { x = 0.0f; y = 0.0f; }
    void Set(float x_, float y_) { x = x_; y = y_; }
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
    float Normalize();
    float x;
    float y;
};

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
inline float b2Dot(const b2Vec2& a, const b2Vec2& b) { return a.x * b.x + a.y * b.y; }
inline float b2Cross(const b2Vec2& a, const b2Vec2& b) { return a.x * b.y - a.y * b.x; }

// The matrix part of Box2D's b2Math.h. Nothing here is called from this file, but the number of declarations in front of
// Helicopter::UpdatePhysic decides the order in which GCC names its merged values, and with it two operand orders there.
inline b2Vec2 b2Cross(const b2Vec2& a, float s)
{
    b2Vec2 v;
    v.Set(s * a.y, -s * a.x);
    return v;
}
inline b2Vec2 b2Cross(float s, const b2Vec2& a)
{
    b2Vec2 v;
    v.Set(-s * a.y, s * a.x);
    return v;
}
inline bool operator==(const b2Vec2& a, const b2Vec2& b) { return a.x == b.x && a.y == b.y; }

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

struct b2FilterData {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

enum b2ShapeType { e_unknownShape = -1, e_circleShape, e_polygonShape };

struct b2ShapeDef {
    b2ShapeDef()
    {
        type = e_unknownShape;
        userData = 0;
        friction = 0.2f;
        restitution = 0.0f;
        density = 0.0f;
        filter.categoryBits = 0x0001;
        filter.maskBits = 0xFFFF;
        filter.groupIndex = 0;
        isSensor = false;
    }
    virtual ~b2ShapeDef() {}
    b2ShapeType type;
    void* userData;
    float friction;
    float restitution;
    float density;
    bool isSensor;
    b2FilterData filter;
};

struct b2CircleDef : public b2ShapeDef {
    b2CircleDef()
    {
        type = e_circleShape;
        localPosition.SetZero();
        radius = 1.0f;
    }
    b2Vec2 localPosition;
    float radius;
};

class b2Body;

class b2Shape {
public:
    virtual ~b2Shape();

    b2ShapeType m_type;              // +0x04
    b2Shape* m_next;                 // +0x08
    b2Body* m_body;                  // +0x0c
    unsigned char unknown10[0x30 - 0x10];
};

class b2CircleShape : public b2Shape {
public:
    b2Vec2 m_localPosition;          // +0x30
    float m_radius;                  // +0x38
};

class b2PolygonShape : public b2Shape {
public:
    unsigned char unknown30[0x58 - 0x30];
    b2Vec2 m_vertices[4];            // +0x58
    unsigned char unknown78[0xb8 - 0x78];
    int m_vertexCount;               // +0xb8
};

class b2Body {
public:
    void SetXForm(const b2Vec2& position, float angle);
    void* CreateShape(b2ShapeDef* def);
    enum { e_sleepFlag = 0x0008 };
    bool IsSleeping() const { return (flags & e_sleepFlag) != 0; }
    void WakeUp()
    {
        flags &= ~e_sleepFlag;
        sleepTime = 0.0f;
    }
    const b2Vec2& GetPosition() const { return position; }
    const b2Vec2& GetLinearVelocity() const { return linearVelocity; }
    void SetLinearVelocity(const b2Vec2& v) { linearVelocity = v; }
    float GetAngularVelocity() const { return angularVelocity; }
    void SetAngularVelocity(float w) { angularVelocity = w; }
    __attribute__((always_inline)) void ApplyForce(const b2Vec2& amount, const b2Vec2& point)
    {
        if (IsSleeping())
            WakeUp();
        force += amount;
        torque += b2Cross(point - center, amount);
    }

    unsigned short flags;            // +0x00
    b2Vec2 position;                 // +0x04
    unsigned char unknown0c[0x2c - 0x0c];
    b2Vec2 center;                   // +0x2c
    unsigned char unknown34[0x38 - 0x34];
    float angle;                     // +0x38
    unsigned char unknown3c[0x40 - 0x3c];
    b2Vec2 linearVelocity;           // +0x40
    float angularVelocity;           // +0x48
    b2Vec2 force;                    // +0x4c
    float torque;                    // +0x54
    unsigned char unknown58[0x8c - 0x58];
    float sleepTime;                 // +0x8c
    void* userData;                  // +0x90
};

class Application {
public:
    static Application* GetInstance();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    int playEx(int id, const glitch::core::vector3d<float>* position, bool loop, float volume,
               int fadeMs, bool, float pitch, void (*callback)());
    void stop(int id, int handle, float fadeMs);
    int play(int id, bool loop, int fadeMs, bool restricted)
    {
        m_playing = true;
        const int handle = playEx(id, 0, loop, 1.0f, fadeMs, restricted, 1.0f, 0);
        m_playing = false;
        return handle;
    }

    unsigned char m_pad0[0x27c];
    bool m_playing;                     // 0x27c
};

enum {
    HELICOPTER_ENGINE_START_SOUND = 0x6c6,
    HELICOPTER_ENGINE_SOUND = 0x6c7,
    HELICOPTER_WIND_DOWN_SOUND = 0x6c8,
};

enum {
    HELICOPTER_ENGINE_OFF = 0,
    HELICOPTER_ENGINE_STARTING = 1,
    HELICOPTER_ENGINE_RUNNING = 2,
    HELICOPTER_ENGINE_STOPPED = 3,
};

class StoryManager {
public:
    static StoryManager* getInstance();

    unsigned int m_flags;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void setTutorialIds(int title, int text);
    int getDepth() const;
    void popAll(bool animate);
    void showTutorial();
};

class LevelObject;

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    bool manage(int poolID, LevelObject* owner, int category);
};

// Collision mesh owner reached through grab data slot 27; only slot 62 is used.
class CollisionMeshSource {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15(); virtual void slot16(); virtual void slot17();
    virtual void slot18(); virtual void slot19(); virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27(); virtual void slot28(); virtual void slot29();
    virtual void slot30(); virtual void slot31(); virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39(); virtual void slot40(); virtual void slot41();
    virtual void slot42(); virtual void slot43(); virtual void slot44(); virtual void slot45(); virtual void slot46(); virtual void slot47();
    virtual void slot48(); virtual void slot49(); virtual void slot50(); virtual void slot51(); virtual void slot52(); virtual void slot53();
    virtual void slot54(); virtual void slot55(); virtual void slot56(); virtual void slot57(); virtual void slot58(); virtual void slot59();
    virtual void slot60(); virtual void slot61();
    virtual boost::intrusive_ptr<glitch::scene::IMesh> getCollisionMesh(); // +0xf8
};

class CollisionMesh {
public:
    void setMesh(boost::intrusive_ptr<glitch::scene::IMesh> mesh);
    void* mesh;
};

// 72-byte wheel record.
struct WheelInfo
{
    WheelInfo()
        : node(0), skidNode(0), touching(false),
          position(), offset(),
          groundHeight(0.0f), height(0.0f), previousHeight(0.0f), spin(0.0f),
          onGround(false), f38(0.0f), f3c(0.0f), f40(0.0f), surface(0)
    {
    }

    void reset()
    {
        node = 0;
        skidNode = 0;
        touching = false;
        position.X = 0.0f; position.Y = 0.0f; position.Z = 0.0f; offset.X = 0.0f; offset.Y = 0.0f;
        offset.Z = 0.0f; groundHeight = 0.0f; height = 0.0f; previousHeight = 0.0f; spin = 0.0f;
        onGround = false;
        f40 = 0.0f;
        f3c = 0.0f;
        f38 = 0.0f;
        surface = 0;
    }

    glitch::scene::ISceneNode* node;        // 0x00
    glitch::scene::ISceneNode* skidNode;    // 0x04
    bool touching;                          // 0x08
    Vector3 position;                       // 0x0c: wheel position, ground height in Z
    Vector3 offset;                         // 0x18: node offset in the body plane
    float groundHeight;                     // 0x24
    float height;                           // 0x28
    float previousHeight;                   // 0x2c
    float spin;                             // 0x30
    bool onGround;                          // 0x34
    float f38, f3c, f40;
    int surface;                            // 0x44
};

// 208 bytes; record 0 belongs to the body, 1 to 4 to the wheels.
struct PhysicMaterial {
    unsigned short type;
    unsigned short triangle;         // +0x02
    unsigned char unknown04[0x28 - 0x04];
    Vector3 normal;                  // +0x28, ground normal
    unsigned char unknown34[0x94 - 0x34];
    float ceiling;                   // +0x94, inferred from Helicopter::UpdatePhysic
    unsigned char unknown98[0xd0 - 0x98];
};

class PhysicAttributes {
public:
    float GetWaterHeight(const Vector3& position);
    float GetHeight(const Vector3& position, float height, int slot, bool flag);
    float GetHeightFrom(int from, float height, const Vector3& position, int slot);
    const PhysicMaterial& getMaterial(int slot) const { return material[slot]; }
    bool isOnWater() const { return material->type == MATERIAL_TYPE_WATER; }

    static int MATERIAL_TYPE_WATER;

    unsigned char unknown00[0x30];
    PhysicMaterial* material;        // +0x30
};

namespace Structs { struct Vehicle; struct Boat; struct Helicopter; struct Moto; }
class Character;
class LevelObject;

class Box2DUserInfo {
public:
    LevelObject* object;                // +0x00
};

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual int setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vector3 getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vector3 GetPosition() const;                            // +0x5c
    virtual const glitch::core::quaternion& GetRotation() const;    // +0x60
    virtual Vector3 GetRight() const;                               // +0x64
    virtual Vector3 GetFront() const;                               // +0x68
    virtual void SetPosition(const Vector3&);
    virtual void SetRotation(const Vector3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual const glitch::core::aabbox3d<float>& getBoundingBox();
    virtual void Update(int);
    virtual void Stop();                                            // +0xa4
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual void clean();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void playSFX(int);

    bool isEnabled() const;

    static unsigned char s_nodePoolID[256];

    unsigned short objectFlags;         // +0x04, bit 0 = has physics body
    unsigned char unknown06[0x10 - 0x06];
    glitch::scene::ISceneNode* sceneNode;   // +0x10
    unsigned char unknown14[0x18 - 0x14];
    PhysicAttributes* physics;          // +0x18
    unsigned char unknown1c[0x24 - 0x1c];
    unsigned char objectType;           // +0x24
    unsigned char unknown25[0x2c - 0x25];
};

// Secondary base at +44 holding only getMarkerType (Player has the same base as its
// primary). Its real name is not recovered.
class MarkerInterface {
public:
    virtual int getMarkerType() = 0;
};

class Character : public LevelObject {
};

class Player : public MarkerInterface, public Character {
public:
    void addDistanceTravelled(float distance, int kind);

    static Player* s_player;
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
    static bool isCharacter(const LevelObject* object);
};

// Vehicle's own virtual slots in retail _ZTV7Vehicle order (216..408); parameter
// lists simplified.
class Vehicle : public LevelObject, public MarkerInterface {
public:
    Vehicle();
    virtual ~Vehicle();
    virtual void UpdateCarSounds();
    virtual int getSmallImpactSound();
    virtual int getMediumImpactSound();
    virtual int getHardImpactSound();
    virtual void menuCleanup();
    virtual void Load(const Structs::Vehicle&);
    virtual void loadExtraNodeElements();
    virtual int getClosestEntryPoint(const Character&);
    virtual void startDriving();
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int);
    virtual int getLeftEnterAnimation() const;
    virtual int getRightEnterAnimation() const;
    virtual int getLeftExitAnimation() const;
    virtual int getRightExitAnimation() const;
    virtual void spinWheels(float);
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateWheels(Box2DUserInfo*);
    virtual void DestroyWheels();
    virtual void ResetBodyPosition();
    virtual bool isDoorClear(bool, b2Body*);
    virtual void cleanTargets();
    virtual bool hasDoors() const;
    virtual bool hasWheels() const;
    virtual bool shouldOverrideCharacterTurn() const;
    virtual bool shouldOverrideCharacterLean() const;
    virtual float getTurnIntensity() const;
    virtual bool turningRight() const;
    virtual void _processAccel(int);
    virtual void _processBrake(int);
    virtual void _processReverse(int);
    virtual void _applyStopCondition();
    virtual void _handleDestruction(int);
    virtual void _setFire(int);
    virtual void loadExplosion();
    virtual void UpdatePhysic(float);
    virtual void UpdateCarTireTrails(int, int);
    virtual void* getTrails() const;
    virtual void* getTireSmoke() const;
    virtual int getMarkerType();
    virtual bool isDoorOpened(bool) const;
    virtual bool isDoorOpening(bool) const;
    virtual void collision(Vector3, int, Vehicle*);
    virtual int getImpactSound(float, int, Vehicle*);
    virtual void respondToCollision(const Vector3&, float);
    virtual float getMaxSpeed() const;

    // LevelObject overrides that retail _ZTV7Vehicle holds.
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual int setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vector3 getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual void SetPosition(const Vector3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual const glitch::core::aabbox3d<float>& getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual void clean();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void debug(glitch::video::IVideoDriver*);

    void loadExplosion(const char* animation);
    void _adjustEnginePitch(unsigned int);
    void _setYaw(float yaw);
    void resetPreviousPos();
    void enableSkinning(bool enabled);
    void enableBackfaceCulling(bool enabled);
    void toggleInterior(bool visible);
    void CreateBody();
    glitch::scene::ISceneNode* getMesh();
    bool isAirborne() const;
    float _accelerateVelocity(float current, float target, float rate, float dt) const;
    Character* getDriver() const { return driver; }

    unsigned char unknown30[0x6c - 0x30];
    bool m_hasWheels;                           // +0x6c
    unsigned char unknown6d[0x78 - 0x6d];
    float rotationZ;                            // +0x78
    float rotationX;                            // +0x7c
    float rotationY;                            // +0x80
    int wheelCount;                             // +0x84
    WheelInfo* wheels;                          // +0x88
    unsigned char unknown8c[0x98 - 0x8c];
    unsigned int mass;                          // +0x98
    unsigned char unknown9c[0xac - 0x9c];
    float dragFactor;                           // +0xac
    unsigned char unknownb0[0xb8 - 0xb0];
    float floatHeight;                          // +0xb8
    bool m_xbc;                                 // +0xbc
    unsigned char unknownbd[0xf0 - 0xbd];
    float suspensionUp;                         // +0xf0
    float suspensionDown;                       // +0xf4
    unsigned char unknownf8[0x124 - 0xf8];
    bool sunk;                                  // +0x124, inferred from Vehicle::canBeEntered
    unsigned char unknown125[0x128 - 0x125];
    Vector3 previousVelocity;                   // +0x128
    Vector3 velocity;                           // +0x134
    unsigned char unknown140[0x160 - 0x140];
    glitch::scene::ISceneNode* lodNode;         // +0x160
    glitch::scene::ISceneNode* interiorNode;    // +0x164
    unsigned char unknown168[0x174 - 0x168];
    bool turnLeft;                              // +0x174
    float turnAmount;                           // +0x178
    unsigned char unknown17c[0x180 - 0x17c];
    unsigned int motionFlags;                   // +0x180
    unsigned char unknown184[0x18c - 0x184];
    float accelerationAmount;                   // +0x18c
    float brakeAmount;                          // +0x190
    unsigned char unknown194[0x1a9 - 0x194];
    bool m_engineOn;                            // +0x1a9
    unsigned char unknown1aa[0x210 - 0x1aa];
    Vector3 previousPosition;                   // +0x210
    unsigned char unknown21c[0x225 - 0x21c];
    unsigned char m_keepEngine : 1;             // +0x225
    unsigned char unknown226[0x238 - 0x226];
    Vector3 bodyOffset;                         // +0x238
    Vector3 transformedOffset;                  // +0x244
    b2Body* body;                               // +0x250
    unsigned char unknown254[0x26c - 0x254];
    float groundOffset;                         // +0x26c, ground height below the body
    glitch::scene::ISceneNode* enabledSceneNode; // +0x270
    unsigned char unknown274[0x278 - 0x274];
    glitch::scene::ISceneNode* bodyNode;        // +0x278
    unsigned char unknown27c[0x280 - 0x27c];
    Character* driver;                          // +0x280
    float distanceSQ;                           // +0x284
    float accelerationSQ;                       // +0x288
    unsigned char unknown28c[0x2a0 - 0x28c];
    float maxSpeed2a0;                          // +0x2a0
    unsigned char unknown2a4[0x344 - 0x2a4];
    CollisionMeshSource* collisionSource;       // +0x344
    CollisionMesh collisionMesh;                // +0x348
    unsigned char unknown34c[0x3d4 - 0x34c];
    float m_speed3d4;                           // +0x3d4
    float rotorAngle;                           // +0x3d8
    unsigned char unknown3dc[0x3e4 - 0x3dc];
    float m_x3e4;                               // +0x3e4
    float m_x3e8;                               // +0x3e8
    unsigned char unknown3ec[0x3fb - 0x3ec];
    bool rotorSoundDisabled;                    // +0x3fb
    float resetDistance;                        // +0x3fc
    unsigned char unknown400[0x41c - 0x400];
};

// This unit is built without per-object data sections, as in retail, so the default section name of
// a string that has its own .rodata row is spelled out.
static const char helicopterExplosionAnimation[] __attribute__((section(".rodata._ZL28helicopterExplosionAnimation"))) = "./anim_heli_explode.bdae";

class Helicopter : public Vehicle {
public:
    // Declared first: the key function.
    virtual void loadExtraNodeElements();
    Helicopter();
    virtual ~Helicopter();
    virtual void Load(const Structs::Helicopter&);

    virtual bool hasWheels() const { return false; }
    virtual bool hasDoors() const { return true; }
    virtual void _processAccel(int) {}
    virtual void _processBrake(int) {}
    virtual void UpdateCarSounds() {}
    virtual void loadExplosion()
    {
        Vehicle::loadExplosion(helicopterExplosionAnimation);
    }

    virtual void CreateWheels(Box2DUserInfo* info);
    virtual void _applyStopCondition();
    virtual void playDriveSfx(unsigned int);
    virtual void respondToCollision(const Vector3& normal, float force);
    virtual int getLeftEnterAnimation() const;
    virtual int getRightEnterAnimation() const;
    virtual int getLeftExitAnimation() const;
    virtual int getRightExitAnimation() const;
    virtual int getProperty(int property) const;
    virtual void Stop();
    virtual void ResetBodyPosition();
    virtual void init();
    virtual int setupSceneNode(int type, glitch::scene::ISceneNode* node, int pool, void** data);
    virtual glitch::scene::ISceneNode* grabSceneNode(int type, void*** data);
    virtual void WarmUp();
    virtual void spinWheels(float dt);
    virtual void startDriving();
    virtual void stopDriving();
    virtual int getImpactSound(float force, int material, Vehicle* other);

    virtual void stepPhysic();

    virtual void step();
    virtual void UpdatePhysic(float dt);

    // Share of the full rotor speed while the rotor starts (1) or stops (3).
    void getSpoolRatio(float& ratio) const
    {
        switch (engineState) {
        case 1:
            ratio = rotorSpeed / maxRotorSpeed;
            break;
        case 3:
            ratio = 0.0f;
            break;
        }
    }
    void tipRotorBlades(float pitch, float roll);
    bool isPointInB2Poly(const b2Vec2* vertices, int count, const b2Vec2& point);
    void cleanupRotorCollision();
    void handleRotorCollision(LevelObject* object, b2Vec2 point, b2Shape* shape);

    static bool s_helicopterTutorial;
    static const int s_heliImpactSounds[3];
    static const int s_pedImpactSounds[3];

    float tiltRate;                                     // +0x41c
    float m_x420;                                       // +0x420
    glitch::scene::ISceneNode* rotorMeshes[2];          // +0x424: main rotor, tail rotor base
    glitch::scene::ISceneNode* rotorAlphaMeshes[2];     // +0x42c: tail rotor, tail rotor blur
    float rotorPitch;                                   // +0x434
    float rotorRoll;                                    // +0x438
    float m_x43c;                                       // +0x43c
    int engineState;                                    // +0x440
    float rotorSpeed;                                   // +0x444
    int engineChannel;                                  // +0x448
    int windDownChannel;                                // +0x44c
    int rotorChannel;                                   // +0x450
    float maxRotorSpeed;                                // +0x454
    float rotorRadius;                                  // +0x458
};

static const char k_Helis_00_mesh[] __attribute__((section(".rodata._ZL15k_Helis_00_mesh"))) = "Helis_00-mesh";
static const char k_Helis_01_mesh[] __attribute__((section(".rodata._ZL15k_Helis_01_mesh"))) = "Helis_01-mesh";
static const char k_Helis_00_alpha_mesh[] __attribute__((section(".rodata._ZL21k_Helis_00_alpha_mesh"))) = "Helis_00_alpha-mesh";
static const char k_Helis_01_alpha_mesh[] __attribute__((section(".rodata._ZL21k_Helis_01_alpha_mesh"))) = "Helis_01_alpha-mesh";
// These seven UID strings were pooled by the retail linker into the .rodata of Car.cpp
// (wheel, interior, morpher skin and collision names) and Boat.cpp (car_body-node).
static const char k_wheel_front_left_node[] __attribute__((section(".rodata._ZL23k_wheel_front_left_node"))) = "wheel_front_left-node";
static const char k_wheel_front_right_node[] __attribute__((section(".rodata._ZL24k_wheel_front_right_node"))) = "wheel_front_right-node";
static const char k_wheel_back_left_node[] __attribute__((section(".rodata._ZL22k_wheel_back_left_node"))) = "wheel_back_left-node";
static const char k_wheel_back_right_node[] __attribute__((section(".rodata._ZL23k_wheel_back_right_node"))) = "wheel_back_right-node";
static const char k_interior_node[] __attribute__((section(".rodata._ZL15k_interior_node"))) = "interior-node";
static const char k_car_body_node[] __attribute__((section(".rodata._ZL15k_car_body_node"))) = "car_body-node";
static const char k_car_body_mesh_morpher_skin[] __attribute__((section(".rodata._ZL28k_car_body_mesh_morpher_skin"))) = "car_body-mesh-morpher-skin";
static const char k_collision_mesh[] __attribute__((section(".rodata._ZL16k_collision_mesh"))) = "collision-mesh";

void Helicopter::CreateWheels(Box2DUserInfo*)
{
    if (wheels[1].node) {
        wheels[0].offset = Vector3(wheels[0].node->getPosition());
        wheels[0].offset.Z = 0.0f;
        wheels[1].offset = Vector3(wheels[1].node->getPosition());
        wheels[1].offset.Z = 0.0f;
        wheels[2].offset = Vector3(wheels[2].node->getPosition());
        wheels[2].offset.Z = 0.0f;
        wheels[3].offset = Vector3(wheels[3].node->getPosition());
        wheels[3].offset.Z = 0.0f;
        bodyOffset = (wheels[0].offset + wheels[1].offset + wheels[2].offset + wheels[3].offset)
            / static_cast<float>(wheelCount);
    }
}

void Helicopter::tipRotorBlades(float pitch, float roll)
{
    rotorPitch = pitch;
    rotorRoll = roll;
}

bool Helicopter::isPointInB2Poly(const b2Vec2* vertices, int count, const b2Vec2& point)
{
    b2Vec2 first = vertices[0];
    b2Vec2 second = vertices[1];
    b2Vec2 third = vertices[2];
    for (int i = 0; i < count; ++i) {
        float pointSide = point.y - first.y
            - (point.x - first.x) * (second.y - first.y) / (second.x - first.x);
        if (pointSide == 0.0f)
            continue;
        float vertexSide = third.y - first.y
            - (third.x - first.x) * (second.y - first.y) / (second.x - first.x);
        if (vertexSide < 0.0f && pointSide > 0.0f)
            return false;
        if (vertexSide > 0.0f && pointSide < 0.0f)
            return false;
    }
    return true;
}

void Helicopter::cleanupRotorCollision()
{
}

void Helicopter::_applyStopCondition()
{
    bool wheelActive = false;
    for (int i = 0; i < wheelCount; ++i) {
        if (wheels[i].spin != 0.0f) {
            wheelActive = true;
            break;
        }
    }
    if (!m_keepEngine && m_speed3d4 <= 0.05f && m_engineOn && !wheelActive)
        Stop();
}

void Helicopter::playDriveSfx(unsigned int)
{
}

void Helicopter::respondToCollision(const Vector3& normal, float force)
{
    const Vector3 forwardVector = GetFront();
    const float forward = (normal / force).dotProduct(forwardVector);
    {
        WheelInfo& wheel = wheels[0];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp(-forward * force * 15.0f, 0.0f, 700.0f);
    }
    {
        WheelInfo& wheel = wheels[1];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp(-forward * force * 15.0f, 0.0f, 700.0f);
    }
    {
        WheelInfo& wheel = wheels[2];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp(force * forward * 15.0f, 0.0f, 700.0f);
    }
    {
        WheelInfo& wheel = wheels[3];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp(force * forward * 15.0f, 0.0f, 700.0f);
    }
    wheels[0].onGround = false;
    wheels[1].onGround = false;
    wheels[2].onGround = false;
    wheels[3].onGround = false;
}

int Helicopter::getLeftEnterAnimation() const
{
    return 149;
}

int Helicopter::getRightEnterAnimation() const
{
    return 150;
}

int Helicopter::getLeftExitAnimation() const
{
    return 151;
}

int Helicopter::getRightExitAnimation() const
{
    return 152;
}

void Helicopter::Load(const Structs::Helicopter& data)
{
    Vehicle::Load(reinterpret_cast<const Structs::Vehicle&>(data));
}

int Helicopter::getProperty(int property) const
{
    return Vehicle::getProperty(property);
}

void Helicopter::Stop()
{
    if (isEnabled()) {
        LevelObject::Stop();
        motionFlags &= ~7u;
        velocity.X = 0;
        velocity.Y = 0;
        velocity.Z = 0;
        b2Body* const helicopterBody = body;
        helicopterBody->linearVelocity.y = 0;
        helicopterBody->linearVelocity.x = 0;
        _adjustEnginePitch(0);
        wheels[0].spin = 0;
        wheels[1].spin = 0;
        wheels[2].spin = 0;
        wheels[3].spin = 0;
    }
}

void Helicopter::ResetBodyPosition()
{
    if (!isEnabled())
        return;
    Vector3 rotation;
    GetRotation().toEulerDegree(rotation);
    body->SetXForm(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f),
        rotation.Z * -0.017453292f);
    resetPreviousPos();
    float height = GetPosition().Z;
    Vector3 sum;
    for (int i = 0; i < wheelCount; ++i) {
        WheelInfo& wheel = wheels[i];
        wheel.offset = Vector3(wheel.node->getPosition());
        wheel.offset.Z = 0.0f;
        wheel.position.Z = height;
        sum += wheel.offset;
    }
    bodyOffset = sum / static_cast<float>(wheelCount);
    resetDistance = 1000.0f;
}

void Helicopter::loadExtraNodeElements()
{
    Application::GetInstance();
    rotorMeshes[0] = sceneNode->getSceneNodeFromUID(k_Helis_00_mesh);
    rotorMeshes[1] = sceneNode->getSceneNodeFromUID(k_Helis_01_mesh);
    rotorAlphaMeshes[0] = sceneNode->getSceneNodeFromUID(k_Helis_00_alpha_mesh);
    rotorAlphaMeshes[1] = sceneNode->getSceneNodeFromUID(k_Helis_01_alpha_mesh);
    wheels[0].node = sceneNode->getSceneNodeFromUID(k_wheel_front_left_node);
    wheels[1].node = sceneNode->getSceneNodeFromUID(k_wheel_front_right_node);
    wheels[2].node = sceneNode->getSceneNodeFromUID(k_wheel_back_left_node);
    wheels[3].node = sceneNode->getSceneNodeFromUID(k_wheel_back_right_node);
    interiorNode = sceneNode->getSceneNodeFromUID(k_interior_node);
    bodyNode = sceneNode->getSceneNodeFromUID(k_car_body_node);
    lodNode = sceneNode->getSceneNodeFromUID(k_car_body_mesh_morpher_skin);
    toggleInterior(false);
}

// One physics step, after Boat::step: takes the velocity and heading of the body and lays the enabled node (shadow) on
// the ground normal. The normal of the wheel plane is computed but not used, as in retail.
void Helicopter::step()
{
    if (!isEnabled())
        return;
    motionFlags &= ~15u;
    previousVelocity = velocity;
    velocity = Vector3(body->linearVelocity.x, body->linearVelocity.y, velocity.Z);
    rotationZ = body->angle * -glitch::core::RADTODEG;
    _setYaw(rotationZ * glitch::core::DEGTORAD);

    Vector3 side = wheels[1].position - wheels[3].position;
    Vector3 front = wheels[1].position - wheels[0].position;
    side.normalize();
    front.normalize();
    Vector3 up = front.crossProduct(side);
    up.normalize();

    const Vector3 position = GetPosition();
    Vector3 ground = position;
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

    for (int i = 0; i < wheelCount; ++i)
        wheels[i].groundHeight = 0.0f;
    turnAmount = 0.0f;
    rotorPitch = 0.0f;
    rotorRoll = 0.0f;
    accelerationAmount = 0.0f;
    brakeAmount = 0.0f;
}

void Helicopter::stepPhysic()
{
    sceneNode->getAbsoluteTransformation().rotateVect(transformedOffset, bodyOffset);
    Vector3 position(body->position.x * 100.0f, body->position.y * 100.0f,
        (wheels[0].position.Z + wheels[1].position.Z + wheels[2].position.Z + wheels[3].position.Z) / (float)wheelCount
            - transformedOffset.Z);
    float pitch;
    float roll;
    if (sunk) {
        // On the water: only the roll that the wheel heights give.
        Vector3 right = (wheels[1].position + wheels[3].position) * 0.5f - (wheels[0].position + wheels[2].position) * 0.5f;
        right.normalize();
        Vector3 flatRight(right);
        flatRight.Z = 0.0f;
        flatRight.normalize();
        roll = acosf(glitch::core::clamp(flatRight.dotProduct(right), -1.0f, 1.0f));
        if (Vector3(0.0f, 0.0f, 1.0f).dotProduct(right) < 0.0f)
            roll = -roll;
        pitch = 0.0f;
    } else {
        // In the air: tilt towards the stick, relative to the heading.
        const float tilt = rotorRoll * (35.0f * glitch::core::DEGTORAD);
        Vector3 front = GetFront();
        front.Z = 0.0f;
        front.normalize();
        float heading = acosf(glitch::core::clamp(Vector3(0.0f, 1.0f, 0.0f).dotProduct(front), -1.0f, 1.0f));
        if (Vector3(1.0f, 0.0f, 0.0f).dotProduct(front) < 0.0f)
            heading = -heading;
        const float direction = heading - rotorPitch + glitch::core::PI / 2.0f;
        pitch = sinf(direction) * tilt;
        roll = cosf(direction) * tilt;
    }
    const float rollStep = (roll - rotationY) / 0.75f;
    const float pitchStep = (pitch - rotationX) / 0.75f;
    rotationY = tiltRate * rollStep + rotationY;
    rotationX = tiltRate * pitchStep + rotationX;
    glitch::core::quaternion tiltRotation(rotationX, rotationY, 0.0f);
    glitch::core::quaternion yawRotation;
    yawRotation.fromAngleAxis(rotationZ * glitch::core::DEGTORAD, Vector3(0.0f, 0.0f, 1.0f));
    sceneNode->setRotation(tiltRotation * yawRotation);
    sceneNode->setPosition(position);
    sceneNode->updateAbsolutePosition(false);
    if (getDriver() == Player::s_player) {
        const float distance = position.getDistanceFrom(previousPosition);
        Player::s_player->addDistanceTravelled(distance, 2);
    }
    previousPosition = position;
}

// One physics step: sinking in water, the lift and drag of the tilted rotor, the turn rate, and the
// height of the four contact points.
void Helicopter::UpdatePhysic(float dt)
{
    tiltRate = dt;
    float maxSpeed = maxSpeed2a0;
    sunk = false;
    float immersion = 0.0f;
    bool submerged = false;
    if (physics->isOnWater()) {
        const Vector3 center = GetPosition();
        const float waterHeight = physics->GetWaterHeight(center);
        const float bodyHeight = GetPosition().Z;
        if (waterHeight > center.Z) {
            const float depth = bodyHeight - waterHeight;
            sunk = true;
            if (depth < -37.5f) {
                submerged = true;
                if (engineState == 1 || engineState == 2)
                    engineState = 3;
            } else {
                submerged = false;
                if (engineState != 1 && engineState != 2 && driver && !rotorSoundDisabled)
                    engineState = 1;
            }
            immersion = depth < -150.0f ? 1.0f : depth / -150.0f;
            maxSpeed *= 1.0f - immersion;
        }
    }

    if (!m_xbc) {
        Vector3 stick(-m_x3e4, m_x3e8, 0.0f);
        const float amount = glitch::core::clamp(stick.getLength(), 0.0f, 1.0f);
        rotorRoll = ((1.0f - immersion) * 0.95f + 0.05f) * amount;
        if (stick.getLengthSQ() != 0.0f) {
            stick.normalize();
            rotorPitch = acosf(glitch::core::clamp(Vector3(0.0f, 1.0f, 0.0f).dotProduct(stick), -1.0f, 1.0f));
            if (Vector3(1.0f, 0.0f, 0.0f).dotProduct(stick) < 0.0f)
                rotorPitch = -rotorPitch;
        } else {
            rotorPitch = 0.0f;
        }
    }
    const int state = engineState;
    if (state == 1 || state == 3) {
        float ratio;
        getSpoolRatio(ratio);
        turnAmount *= ratio;
        rotorRoll *= ratio;
        accelerationAmount *= ratio;
    }
    // On the ground the tilt can only decrease.
    if (!isAirborne() && rotorRoll > m_x43c)
        rotorRoll = m_x43c;
    m_x43c = rotorRoll;

    resetDistance += dt * -1000.0f;
    if (resetDistance < 0.0f)
        resetDistance = 0.0f;
    for (int i = 0; i < wheelCount; ++i)
        sceneNode->getAbsoluteTransformation().transformVect(wheels[i].position, wheels[i].offset);

    // The lift follows the rotor axis: tilted by the stick, turned to the heading of the tilted body.
    Vector3 up(0.0f, 0.0f, 1.0f);
    const float lean = -rotorRoll;
    up.rotateYZBy(lean * 35.0f);
    Vector3 front = glitch::core::quaternion(rotationX, rotationY, 0.0f) * Vector3(0.0f, 0.0f, 1.0f);
    front.Z = 0.0f;
    front.normalize();
    float heading = 0.0f;
    if (front.getLengthSQ() > 0.0f)
        heading = acosf(glitch::core::clamp(Vector3(0.0f, -1.0f, 0.0f).dotProduct(front), -1.0f, 1.0f));
    if (Vector3(1.0f, 0.0f, 0.0f).dotProduct(front) > 0.0f)
        heading = -heading;
    up.rotateXYBy(heading * glitch::core::RADTODEG);
    up.normalize();
    const Vector3 direction = front;

    float power;
    if (!driver)
        power = 0.75f;
    else if (brakeAmount > 0.0f)
        power = (1.0f - brakeAmount) * 0.6f + 0.4f;
    else if (accelerationAmount > 0.0f)
        power = accelerationAmount * 100.0f / 100.0f + 1.0f;
    else
        power = 1.0f;
    const float lift = power * 1961.33f;
    const float thrust = lift + dragFactor;
    up.X *= thrust;
    up.Y *= thrust;
    up.Z *= lift;
    b2Vec2 rotorForce(up.X, -up.Y);
    rotorForce *= 3.0f;
    float climb = up.Z;
    if (submerged)
        climb = 0.0f;

    Vector3 normal = (physics->material[1].normal + physics->material[2].normal) * 0.5f;
    normal.normalize();
    const float weight = normal.dotProduct(Vector3(0.0f, 0.0f, mass * 9.8f));
    normal = normal * weight;
    groundOffset = physics->GetHeight(GetPosition(), getBoundingBox().getExtent().Z, 0, false);

    b2Vec2 motion;
    if (m_speed3d4 > 0.05f)
        motion = body->GetLinearVelocity();
    else
        motion.SetZero();
    const float speedSQ = b2Dot(motion, motion);
    motion.Normalize();
    const b2Vec2 airDrag = speedSQ * 6.0f * 3.0f * 0.45f * motion;
    float friction = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        if (wheels[i].onGround)
            friction += 6000.0f;
    }
    const b2Vec2 rotorDrag
        = (dragFactor * (rotorRoll > 0.0f ? rotorRoll * 35.0f / 90.0f : 1.0f) + friction) * motion;
    const b2Vec2 drag = airDrag + rotorDrag;
    body->ApplyForce((1.0f - immersion) * (rotorForce - drag), body->GetPosition());
    if (maxSpeed * maxSpeed < b2Dot(body->GetLinearVelocity(), body->GetLinearVelocity())) {
        b2Vec2 limited = body->GetLinearVelocity();
        limited.Normalize();
        limited *= maxSpeed;
        body->SetLinearVelocity(limited);
    }

    if (turnAmount > 0.0f) {
        float target = 0.0f;
        if (!submerged)
            target = (1.0f - immersion) * ((turnLeft ? -1.0f : 1.0f) * turnAmount) * 200.0f / 100.0f;
        body->SetAngularVelocity(_accelerateVelocity(body->GetAngularVelocity(), target, 3.0f, dt));
    } else if (!sunk) {
        // Without rudder the nose turns towards the side the helicopter leans to.
        Vector3 ahead = GetFront();
        ahead.Z = 0.0f;
        ahead.normalize();
        Vector3 right = GetRight();
        right.Z = 0.0f;
        right.normalize();
        float angle = 0.0f;
        if (direction.getLengthSQ() > 0.0f && direction.Z != 1.0f)
            angle = acosf(glitch::core::clamp(direction.dotProduct(ahead), -1.0f, 1.0f));
        if (direction.dotProduct(right) < 0.0f)
            angle = -angle;
        float amount;
        if (angle < glitch::core::PI / 2.0f && angle > -glitch::core::PI / 2.0f)
            amount = angle / (glitch::core::PI / 2.0f);
        else if (angle > 0.0f)
            amount = -((angle - glitch::core::PI / 2.0f) / (-glitch::core::PI / 2.0f) + 1.0f);
        else
            amount = (angle + glitch::core::PI / 2.0f) / (glitch::core::PI / 2.0f) + 1.0f;
        body->SetAngularVelocity(_accelerateVelocity(
            body->GetAngularVelocity(), (1.0f - immersion) * (-amount * rotorRoll) * 100.0f / 100.0f, 3.0f, dt));
    } else {
        body->SetAngularVelocity(0.0f);
    }

    const Vector3 delta = velocity - previousVelocity;
    float slope = 0.0f;
    float rise = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        WheelInfo& wheel = wheels[i];
        if (physics)
            slope = delta.dotProduct(-physics->getMaterial(i + 1).normal) * 100.0f * dt;
        float acceleration = dt * -1961.33f + slope;
        const float height = wheel.position.Z;
        float water;
        switch (i) {
        case 0:
        case 2:
            water = physics->GetWaterHeight(wheel.position) + 50.0f;
            break;
        default:
            water = physics->GetWaterHeight(wheel.position) - 50.0f;
            break;
        }
        float buoyancy;
        if (height < water && physics->isOnWater()) {
            buoyancy = -acceleration * (height - water) / floatHeight;
            if (__builtin_fabsf(wheels[i].spin) > 0.0f) {
                const float damping = dt * 600.0f;
                if (wheels[i].spin > 0.0f)
                    wheels[i].spin -= damping;
                else
                    wheels[i].spin += damping;
            }
        } else {
            buoyancy = 0.0f;
        }
        acceleration += buoyancy;
        const float climbStep = climb * (1.0f - immersion) * dt;
        wheels[i].spin += acceleration + climbStep;
        wheel.spin = glitch::core::clamp(wheel.spin, -1000.0f, 1000.0f);
        const bool aboveWater
            = height > water || physics->material->type != PhysicAttributes::MATERIAL_TYPE_WATER;
        if (aboveWater)
            wheel.spin = _accelerateVelocity(wheel.spin, 0.0f, 100.0f, dt);

        wheel.groundHeight = wheel.onGround && physics->getMaterial(i + 1).triangle != 0x5ffd
            ? physics->GetHeight(wheel.position, getBoundingBox().getExtent().Z, i + 1, false)
            : physics->GetHeightFrom(0, getBoundingBox().getExtent().Z, wheel.position, i + 1);
        wheel.height = (wheel.groundHeight - wheel.position.Z) * physics->getMaterial(i + 1).normal.Z;
        wheel.height = glitch::core::clamp(wheel.height, -suspensionDown, suspensionUp);
        if ((wheel.position.Z < 10000.0f && wheel.position.Z < physics->getMaterial(i + 1).ceiling)
            || wheel.spin < 0.0f) {
            wheel.position.Z += dt * wheel.spin;
        } else if (wheel.spin > 0.0f) {
            if (wheel.position.Z >= physics->getMaterial(i + 1).ceiling)
                wheel.position.Z = physics->getMaterial(i + 1).ceiling;
            else
                wheel.position.Z = 10000.0f;
            wheel.spin = 0.0f;
        }
        if (wheel.groundHeight > wheel.position.Z) {
            wheel.position.Z = wheel.groundHeight;
            if (physics)
                rise = (-physics->material->normal).dotProduct(velocity) * 100.0f;
            wheel.spin = rise;
        }
        wheel.onGround = false;
        if (wheel.position.Z <= wheel.groundHeight + 5.0f)
            wheel.onGround = true;
        wheel.previousHeight = wheel.height;
    }
}

void Helicopter::init()
{
    Vehicle::init();
    rotorPitch = 0;
    rotorRoll = 0;
    m_x43c = 0;
    engineState = 0;
    m_x420 = 0;
}

static inline __attribute__((always_inline)) void setupRenderLayer(glitch::scene::ISceneNode* root, const char* uid)
{
    if (root->getSceneNodeFromUID(uid))
        root->getSceneNodeFromUID(uid)->setRenderingLayer(151);
}

int Helicopter::setupSceneNode(int type, glitch::scene::ISceneNode* node, int pool, void** data)
{
    const int result = Vehicle::setupSceneNode(type, node, pool, data);
    Application::GetInstance();
    data[17] = node->getSceneNodeFromUID(k_Helis_00_mesh);
    data[19] = node->getSceneNodeFromUID(k_Helis_01_mesh);
    data[18] = node->getSceneNodeFromUID(k_Helis_00_alpha_mesh);
    data[20] = node->getSceneNodeFromUID(k_Helis_01_alpha_mesh);
    data[22] = node->getSceneNodeFromUID(k_wheel_front_left_node);
    data[23] = node->getSceneNodeFromUID(k_wheel_front_right_node);
    data[24] = node->getSceneNodeFromUID(k_wheel_back_left_node);
    data[25] = node->getSceneNodeFromUID(k_wheel_back_right_node);
    data[21] = node->getSceneNodeFromUID(k_interior_node);
    data[11] = node->getSceneNodeFromUID(k_car_body_node);
    data[26] = node->getSceneNodeFromUID(k_car_body_mesh_morpher_skin);
    setupRenderLayer(node, k_car_body_mesh_morpher_skin);
    setupRenderLayer(node, k_Helis_00_mesh);
    setupRenderLayer(node, k_Helis_01_mesh);
    data[27] = node->getSceneNodeFromUID(k_collision_mesh);
    if (glitch::scene::ISceneNode* collision = node->getSceneNodeFromUID(k_collision_mesh))
        collision->setVisible(false);
    return result;
}

glitch::scene::ISceneNode* Helicopter::grabSceneNode(int type, void***)
{
    void** info;
    glitch::scene::ISceneNode* const result = Vehicle::grabSceneNode(type ? type : 28, &info);
    wheels[0].node = (glitch::scene::ISceneNode*)info[22];
    wheels[1].node = (glitch::scene::ISceneNode*)info[23];
    wheels[2].node = (glitch::scene::ISceneNode*)info[24];
    wheels[3].node = (glitch::scene::ISceneNode*)info[25];
    rotorMeshes[0] = (glitch::scene::ISceneNode*)info[17];
    rotorMeshes[1] = (glitch::scene::ISceneNode*)info[19];
    rotorAlphaMeshes[0] = (glitch::scene::ISceneNode*)info[18];
    rotorAlphaMeshes[1] = (glitch::scene::ISceneNode*)info[20];
    interiorNode = (glitch::scene::ISceneNode*)info[21];
    rotorAlphaMeshes[0]->setVisible(false);
    rotorAlphaMeshes[1]->setVisible(false);
    lodNode = (glitch::scene::ISceneNode*)info[26];
    collisionSource = (CollisionMeshSource*)info[27];
    if (collisionSource)
        collisionMesh.setMesh(collisionSource->getCollisionMesh());
    enableSkinning(false);
    enableBackfaceCulling(true);
    toggleInterior(false);
    if (objectFlags & 1) {
        CreateBody();
        b2CircleDef def;
        def.isSensor = true;
        const glitch::core::aabbox3d<float>& box = rotorMeshes[0]->getBoundingBox();
        rotorRadius = box.MaxEdge.X;
        def.radius = box.MaxEdge.X / 100.0f;
        def.localPosition.Set(0.0f, rotorMeshes[0]->getPosition().Y / 100.0f);
        body->CreateShape(&def);
    }
    return result;
}

void Helicopter::WarmUp()
{
    LevelObject::WarmUp();
    if (s_nodePoolID[objectType] != 0xff) {
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        manager->manage(s_nodePoolID[objectType], this, 28);
    }
}

// Tests the rotor disc along the direction of a contact reported by the rotor sensor. The
// contact height comes from the plane of the scene node's up axis.
void Helicopter::handleRotorCollision(LevelObject* object, b2Vec2 point, b2Shape* shape)
{
    if (engineState == HELICOPTER_ENGINE_OFF)
        return;
    const Vector3 rotor = rotorMeshes[0]->getAbsolutePosition();
    Vector3 contact(point.x * 100.0f, point.y * 100.0f, 0.0f);
    const glitch::core::CMatrix4<float>& transform = sceneNode->getAbsoluteTransformation();
    contact.Z = rotor.Z - ((contact.X - rotor.X) * transform[8] + (contact.Y - rotor.Y) * transform[9]) / transform[10];
    Vector3 direction = contact - rotor;
    const float length = direction.getLength();
    if (rotorRadius < length)
        return;
    direction.normalize();
    glitch::core::line3d<float> blade(rotor, direction * rotorRadius + rotor);
    if (!object) {
        applyDamage(1, 2, 0);
    } else {
        const Vector3 objectPosition = object->GetPosition();
        if (GameObjectManager::isCharacter(object)) {
            float start;
            float end;
            LevelObject* target = static_cast<Box2DUserInfo*>(static_cast<const b2Body*>(object->getBody())->userData)->object;
            if (target->getBoundingBox().intersectsWithSegment(blade, start, end))
                object->applyDamage(0, 9, driver);
        } else if (GameObjectManager::isVehicle(object)) {
            const glitch::core::aabbox3d<float> box = static_cast<Vehicle*>(object)->getMesh()->getBoundingBox();
            const Vector3 position = object->GetPosition();
            const Vector3 maxEdge = box.MaxEdge + position;
            const Vector3 minEdge = box.MinEdge + position;
            bool hit;
            if ((blade.start.Z > maxEdge.Z && blade.end.Z > maxEdge.Z)
                || (blade.start.Z < minEdge.Z && blade.end.Z < minEdge.Z)) {
                hit = false;
            } else if (blade.start.Z < maxEdge.Z && blade.end.Z < maxEdge.Z
                && blade.start.Z > minEdge.Z && blade.end.Z > minEdge.Z) {
                hit = true;
            } else {
                hit = false;
                const glitch::core::plane3d<float> bottom(minEdge, Vector3(0.0f, 0.0f, 1.0f));
                const glitch::core::plane3d<float> top(maxEdge, Vector3(0.0f, 0.0f, 1.0f));
                Vector3 crossing;
                switch (shape->m_type) {
                case e_circleShape:
                    if (top.getIntersectionWithLimitedLine(blade.start, blade.end, crossing)) {
                        const Vector3 hitPoint(crossing);
                        const Vector3 centre(rotor);
                        const float x = hitPoint.X - centre.X;
                        const float y = hitPoint.Y - centre.Y;
                        const float radius = static_cast<b2CircleShape*>(shape)->m_radius * 100.0f;
                        if (radius * radius > x * x + y * y)
                            hit = true;
                    } else if (bottom.getIntersectionWithLimitedLine(blade.start, blade.end, crossing)) {
                        const Vector3 hitPoint(crossing);
                        const Vector3 centre(rotor);
                        const float x = hitPoint.X - centre.X;
                        const float y = hitPoint.Y - centre.Y;
                        const float radius = static_cast<b2CircleShape*>(shape)->m_radius * 100.0f;
                        if (radius * radius > x * x + y * y)
                            hit = true;
                    }
                    break;
                case e_polygonShape: {
                    b2PolygonShape* polygon = static_cast<b2PolygonShape*>(shape);
                    if (top.getIntersectionWithLimitedLine(blade.start, blade.end, crossing)) {
                        if (isPointInB2Poly(polygon->m_vertices, polygon->m_vertexCount,
                                b2Vec2(crossing.X / 100.0f, crossing.Y / 100.0f)))
                            hit = true;
                    } else if (bottom.getIntersectionWithLimitedLine(blade.start, blade.end, crossing)) {
                        if (isPointInB2Poly(polygon->m_vertices, polygon->m_vertexCount,
                                b2Vec2(crossing.X / 100.0f, crossing.Y / 100.0f)))
                            hit = true;
                    }
                    break;
                }
                default:
                    break;
                }
            }
            if (hit) {
                applyDamage(1, 2, 0);
                object->applyDamage(1, 2, driver);
            }
        }
    }
}

Helicopter::~Helicopter()
{
}

void Helicopter::spinWheels(float dt)
{
    if (engineState == HELICOPTER_ENGINE_OFF)
        return;

    SoundManager* sound = SoundManager::getInstance();
    switch (engineState) {
    case HELICOPTER_ENGINE_STARTING:
            rotorSpeed = dt * maxRotorSpeed / 1000.0f * 0.5f + rotorSpeed;
            if (rotorSpeed >= maxRotorSpeed && driver && !rotorSoundDisabled) {
                engineChannel = -1;
                if (rotorChannel == -1)
                    rotorChannel = sound->play(HELICOPTER_ENGINE_START_SOUND, true, 0, true);
                rotorSpeed = maxRotorSpeed;
                engineState = HELICOPTER_ENGINE_RUNNING;
            }
        break;
    case HELICOPTER_ENGINE_STOPPED:
            rotorSpeed = dt / 1000.0f * maxRotorSpeed * -0.5f + rotorSpeed;
            if (rotorSpeed <= 0.0f) {
                sound->stop(HELICOPTER_ENGINE_START_SOUND, rotorChannel, 0.0f);
                rotorChannel = -1;
                rotorSpeed = 0.0f;
                engineState = HELICOPTER_ENGINE_OFF;
            }
        break;
    }

    distanceSQ += velocity.getLengthSQ();
    accelerationSQ += velocity.getLengthSQ() - previousVelocity.getLengthSQ();

    Vector3 euler;
    rotorMeshes[1]->getRotation().toEulerDegree(euler);
    euler *= glitch::core::DEGTORAD;
    rotorMeshes[1]->setRotation(glitch::core::quaternion(euler + Vector3(rotorSpeed * 1.5f * dt, 0.0f, 0.0f)));
    rotorAlphaMeshes[1]->setRotation(glitch::core::quaternion(euler + Vector3(rotorSpeed * 1.5f * dt, 0.0f, 0.0f)));

    rotorAngle += dt * rotorSpeed;
    glitch::core::quaternion rotation;
    rotation.fromAngleAxis(rotorAngle, Vector3(0.0f, 0.0f, 1.0f));
    rotorMeshes[0]->setRotation(rotation);
    rotorAlphaMeshes[0]->setRotation(rotation);
}

void Helicopter::startDriving()
{
    engineState = HELICOPTER_ENGINE_STARTING;
    if (windDownChannel != -1)
    {
        SoundManager::getInstance()->stop(HELICOPTER_WIND_DOWN_SOUND, windDownChannel, 500.0f);
        windDownChannel = -1;
        engineChannel = SoundManager::getInstance()->play(HELICOPTER_ENGINE_SOUND, false, 500, true);
    }
    else if (engineChannel == -1)
    {
        engineChannel = SoundManager::getInstance()->play(HELICOPTER_ENGINE_SOUND, false, 0, true);
    }
    if ((StoryManager::getInstance()->m_flags & 1) && !s_helicopterTutorial
        && !ScriptManager::getInstance()->isInCinematic())
    {
        s_helicopterTutorial = true;
        MenuManager::getInstance()->setTutorialIds(0x3081, 0x3082);
        if (MenuManager::getInstance()->getDepth() > 0)
            MenuManager::getInstance()->popAll(false);
        MenuManager::getInstance()->showTutorial();
    }
    Vehicle::startDriving();
}

void Helicopter::stopDriving()
{
    m_x3e8 = 0.0f;
    m_x3e4 = 0.0f;
    if (rotorChannel != -1) {
        SoundManager::getInstance()->stop(HELICOPTER_ENGINE_START_SOUND, rotorChannel, 0.0f);
        rotorChannel = -1;
    }
    if (engineState) {
        if (engineChannel != -1) {
            SoundManager::getInstance()->stop(HELICOPTER_ENGINE_SOUND, engineChannel, 500.0f);
            engineChannel = -1;
            if (windDownChannel == -1)
                windDownChannel = SoundManager::getInstance()->play(HELICOPTER_WIND_DOWN_SOUND,
                                                                    false, 500, true);
        } else if (windDownChannel == -1) {
            windDownChannel = SoundManager::getInstance()->play(HELICOPTER_WIND_DOWN_SOUND,
                                                                false, 0, true);
        }
    }
    engineState = HELICOPTER_ENGINE_STOPPED;
    Vehicle::stopDriving();
}

Helicopter::Helicopter()
{
    tiltRate = 0.0f;
    m_x420 = 0.0f;
    rotorMeshes[0] = 0;
    rotorMeshes[1] = 0;
    rotorAlphaMeshes[0] = 0;
    rotorAlphaMeshes[1] = 0;
    rotorPitch = 0.0f;
    rotorRoll = 0.0f;
    m_x43c = 0.0f;
    engineState = 0;
    rotorSpeed = 0.0f;
    engineChannel = -1;
    windDownChannel = -1;
    rotorChannel = -1;
    maxRotorSpeed = 0.03f;
    m_xbc = false;
    m_hasWheels = true;
    wheelCount = 4;
    wheels = new (CustomAlloc(wheelCount * sizeof(WheelInfo),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Helicopter.cpp", 70, 2)) WheelInfo[wheelCount];
    for (int i = 0; i < wheelCount; i++)
        wheels[i].reset();
}

int Helicopter::getImpactSound(float, int material, Vehicle*)
{
    if (material == 8)
        return s_pedImpactSounds[rand() % 3];
    return s_heliImpactSounds[rand() % 3];
}

bool Helicopter::s_helicopterTutorial = false;

// Impact sound ids. The section names only place each table on its own, for the verifier.
const int Helicopter::s_heliImpactSounds[3] __attribute__((section(".rodata._ZN10Helicopter18s_heliImpactSoundsE"))) = { 300, 301, 302 };
const int Helicopter::s_pedImpactSounds[3] __attribute__((section(".rodata._ZN10Helicopter17s_pedImpactSoundsE"))) = { 221, 222, 223 };
