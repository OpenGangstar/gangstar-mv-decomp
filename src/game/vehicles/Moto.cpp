// Reconstructed from Miami retail assembly.
// Moto.cpp translation unit (retail file symbol index 13956): Moto, the
// motorbike Vehicle subclass. No WCH counterpart exists for most bodies.
// LevelObject and Vehicle virtual declarations adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984; see src/game/world/WCH-LICENSE.txt.
// ResetBodyPosition is adapted from WCH Vehicle::ResetBodyPosition; WarmUp from
// WCH Vehicle::WarmUp (src/game/vehicles/Vehicle.cpp:665).
// Partial Miami ABI view: slot and field names are provisional; offsets follow
// the retail loads and stores. Virtual slot order follows the retail _ZTV4Moto
// vtable (428 bytes: 102 primary slots, then the marker base at +44).

void* CustomAlloc(unsigned int size, const char* file, int line, int category);

inline void* operator new[](unsigned int, void* where) { return where; }

extern "C" long lrand48();
extern "C" float sqrtf(float value);
extern "C" double sqrt(double value);
extern "C" double cos(double value);
extern "C" double sin(double value);
extern "C" float acosf(float value);
extern "C" float cosf(float value);
extern "C" float sinf(float value);
extern "C" float powf(float base, float exponent);
extern "C" void* memset(void* destination, int value, unsigned int size);

// Bionic's rand() is lrand48().
static inline int rand()
{
    return (int)lrand48();
}

#define VSLOT(n) virtual void slot##n();
#define VSLOT10(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) VSLOT(n##4) \
    VSLOT(n##5) VSLOT(n##6) VSLOT(n##7) VSLOT(n##8) VSLOT(n##9)

namespace glitch {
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
    vector3d& operator*=(const T v)
    {
        X *= v;
        Y *= v;
        Z *= v;
        return *this;
    }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    vector3d operator*(const T v) const { return vector3d(X * v, Y * v, Z * v); }
    void set(const vector3d<T>& p)
    {
        X = p.X;
        Y = p.Y;
        Z = p.Z;
    }
    void set(const T x, const T y, const T z)
    {
        X = x;
        Y = y;
        Z = z;
    }
    vector3d operator+(const vector3d& other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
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
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return (T)sqrt((double)(X * X + Y * Y + Z * Z)); }
    T getDistanceFrom(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLength();
    }
    vector3d& normalize();
    void rotateXYBy(double degrees, const vector3d<T>& center);
};


template<class T> void vector3d<T>::rotateXYBy(double degrees, const vector3d<T>& center)
{
    degrees *= 0.017453292519943295;
    T cs = (T)cos(degrees);
    T sn = (T)sin(degrees);
    X -= center.X;
    Y -= center.Y;
    *this = vector3d<T>(X * cs - Y * sn, X * sn + Y * cs, Z);
    X += center.X;
    Y += center.Y;
}
typedef vector3d<float> vector3df;

template<class T> class vector2d {
public:
    vector2d() : X(0), Y(0) {}
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d& rotateBy(double degrees, const vector2d& center);

    T X;
    T Y;
};

template<class T> struct aabbox3d {
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
    vector3d<T> getExtent() const { return MaxEdge - MinEdge; }
};

template<class T> class CMatrix4 {
public:
    CMatrix4() : definitelyIdentityMatrix(false)
    {
        memset(M, 0, sizeof(M));
        M[0] = M[5] = M[10] = M[15] = (T)1;
        definitelyIdentityMatrix = true;
    }
    const T& operator[](unsigned int index) const { return M[index]; }
    T& operator[](unsigned int index)
    {
        definitelyIdentityMatrix = false;
        return M[index];
    }
    void rotateVect(vector3df& out, const vector3df& in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10];
    }
    void transformVect(vector3df& out, const vector3df& in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8] + M[12];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9] + M[13];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10] + M[14];
    }

private:
    T M[16];
    bool definitelyIdentityMatrix;
};
typedef CMatrix4<float> matrix4;

const float PI = 3.14159265359f;
const float RADTODEG = 180.0f / PI;
const float DEGTORAD = PI / 180.0f;

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion(const vector3df& vec) { set(vec.X, vec.Y, vec.Z); }
    explicit quaternion(const matrix4& matrix) { *this = matrix; }
    quaternion& operator=(const matrix4& matrix);
    quaternion operator*(const quaternion& other) const;
    quaternion& rotationFromTo(const vector3df& from, const vector3df& to);
    quaternion& set(float x, float y, float z);
    quaternion& fromAngleAxis(float angle, const vector3df& axis);
    void toEulerDegree(vector3df& euler) const;

    float X;
    float Y;
    float Z;
    float W;
};
}  // namespace core

namespace video { class IVideoDriver; }
namespace collada { class CColladaFactory; }

namespace scene {
class ISceneNodeAnimator {
public:
    VSLOT(0) VSLOT(1) VSLOT(2)
    virtual void setCurrentTime(int time);            // +0x0c
    VSLOT(4) VSLOT(5) VSLOT(6) VSLOT(7) VSLOT(8) VSLOT(9)
    VSLOT(10) VSLOT(11) VSLOT(12) VSLOT(13) VSLOT(14) VSLOT(15)
    virtual void setEnabled(int enabled);             // +0x40
    virtual ISceneNodeAnimator* getTimelineAnimator(); // +0x44
    virtual void setSpeed(float speed);               // +0x48

    unsigned char unknown4[0x10 - 0x4];
    int startTime;                                    // +0x10
    int endTime;                                      // +0x14
};

struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* prev;
    ISceneNodeAnimator* element;
};

struct AnimatorList {
    AnimatorListNode* first;
};

struct SceneNodeListHook {
    SceneNodeListHook* next;
    SceneNodeListHook* prev;
};

class ISceneNode;

struct ChildIterator {
    SceneNodeListHook* hook;

    ChildIterator(SceneNodeListHook* h) : hook(h) {}
    // As !(a == b), like boost::intrusive: with a plain comparison GCC copies the loop header.
    bool operator==(const ChildIterator& other) const { return hook == other.hook; }
    bool operator!=(const ChildIterator& other) const { return !(*this == other); }
    ChildIterator& operator++()
    {
        hook = hook->next;
        return *this;
    }
    ISceneNode* operator*() const;
};

class ISceneNode {
public:
    VSLOT10(0) VSLOT(10) VSLOT(11) VSLOT(12) VSLOT(13)
    virtual const core::matrix4& getAbsoluteTransformation() const;  // +0x38
    VSLOT(15) VSLOT(16) VSLOT(17)
    virtual void setVisible(bool visible);            // +0x48
    VSLOT(19) VSLOT(20) VSLOT(21) VSLOT(22)
    virtual void addChild(ISceneNode* child);         // +0x5c
    VSLOT(24) VSLOT(25) VSLOT(26) VSLOT(27) VSLOT(28) VSLOT(29)
    VSLOT(30) VSLOT(31) VSLOT(32) VSLOT(33) VSLOT(34) VSLOT(35) VSLOT(36) VSLOT(37)
    virtual const core::quaternion& getRotation() const;         // +0x98
    virtual void setRotation(const core::quaternion& rotation);  // +0x9c
    virtual const core::vector3df& getPosition() const;          // +0xa0
    virtual void setPosition(const core::vector3df& position);   // +0xa4
    VSLOT(42) VSLOT(43) VSLOT(44) VSLOT(45)
    virtual void setAutomaticCulling(int mode);       // +0xb8
    VSLOT(47) VSLOT(48) VSLOT(49) VSLOT(50) VSLOT(51) VSLOT(52)
    virtual void setRenderingLayer(int layer);        // +0xd4

    ISceneNode* getSceneNodeFromUID(const char* uid);
    const AnimatorList& getAnimators() const;
    core::vector3df getAbsolutePosition() const;
    ChildIterator childrenBegin() { return ChildIterator(children.next); }
    ChildIterator childrenEnd() { return ChildIterator(&children); }

    SceneNodeListHook siblingHook;                    // +0x4
    unsigned char unknownC[0xf4 - 0xc];
    SceneNodeListHook children;                       // +0xf4
};

inline ISceneNode* ChildIterator::operator*() const
{
    return hook ? reinterpret_cast<ISceneNode*>(reinterpret_cast<char*>(hook) - 4) : 0;
}
}  // namespace scene
}  // namespace glitch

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
    b2Vec2 col1;
    b2Vec2 col2;
};
inline b2Vec2 b2Mul(const b2Mat22& A, const b2Vec2& v)
{
    b2Vec2 u;
    u.Set(A.col1.x * v.x + A.col2.x * v.y, A.col1.y * v.x + A.col2.y * v.y);
    return u;
}

class b2Body {
public:
    enum { e_sleepFlag = 0x0008 };
    void SetXForm(const b2Vec2& position, float angle);
    void WakeUp()
    {
        m_flags &= ~e_sleepFlag;
        m_sleepTime = 0.0f;
    }
    bool IsSleeping() const { return (m_flags & e_sleepFlag) != 0; }
    b2Vec2 GetLinearVelocity() const { return m_linearVelocity; }
    void SetLinearVelocity(const b2Vec2& v) { m_linearVelocity = v; }
    float GetAngularVelocity() const { return m_angularVelocity; }
    void SetAngularVelocity(float w) { m_angularVelocity = w; }
    b2Vec2 GetLinearVelocityFromWorldPoint(const b2Vec2& worldPoint) const
    {
        return m_linearVelocity + b2Cross(m_angularVelocity, worldPoint - m_center);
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
        m_linearVelocity += m_invMass * impulse;
        m_angularVelocity += m_invI * b2Cross(point - m_center, impulse);
    }

    unsigned short m_flags;
    unsigned char unobserved2[4 - 2];
    b2Vec2 m_position;           // +4, m_xf.position
    b2Mat22 R;                   // +12, m_xf.R
    unsigned char unobserved28[44 - 28];
    b2Vec2 m_center;             // +44, m_sweep.c
    unsigned char unobserved52[56 - 52];
    float m_angle;               // +56, m_sweep.a
    unsigned char unobserved60[64 - 60];
    b2Vec2 m_linearVelocity;     // +64
    float m_angularVelocity;     // +72
    b2Vec2 m_force;              // +76
    float m_torque;              // +84
    unsigned char unobserved88[120 - 88];
    float m_invMass;             // +120
    float m_I;                   // +124
    float m_invI;                // +128
    unsigned char unobserved132[140 - 132];
    float m_sleepTime;           // +140
};

// The Box2D 2.0 joint definitions.
class b2Joint;
struct b2JointDef {
    b2JointDef()
    {
        type = 0;
        userData = 0;
        body1 = 0;
        body2 = 0;
        collideConnected = false;
    }
    int type;
    void* userData;
    b2Body* body1;
    b2Body* body2;
    bool collideConnected;
};
struct b2RevoluteJointDef : public b2JointDef {
    b2RevoluteJointDef()
    {
        type = 1;
        localAnchor1.Set(0.0f, 0.0f);
        localAnchor2.Set(0.0f, 0.0f);
        referenceAngle = 0.0f;
        lowerAngle = 0.0f;
        upperAngle = 0.0f;
        maxMotorTorque = 0.0f;
        motorSpeed = 0.0f;
        enableLimit = false;
        enableMotor = false;
    }
    void Initialize(b2Body* first, b2Body* second, const b2Vec2& anchor);

    b2Vec2 localAnchor1;
    b2Vec2 localAnchor2;
    float referenceAngle;
    bool enableLimit;
    float lowerAngle;
    float upperAngle;
    bool enableMotor;
    float motorSpeed;
    float maxMotorTorque;
};
class b2World {
public:
    b2Joint* CreateJoint(const b2JointDef* definition);
    void DestroyJoint(b2Joint* joint);
};

struct GS3DStuff {
    static unsigned int s_dt;
};

class AchievementManager {
public:
    void recordWheelie(int value);
    void recordStoppie(int value);

    static AchievementManager* s_achievementManager;
};

class Application {
public:
    static Application* GetInstance();
};

class LevelObject;

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    glitch::scene::ISceneNode* grab(int pool, LevelObject* owner, int flags, void*** userData);
    void drop(int pool, glitch::scene::ISceneNode* node);
    bool manage(int poolID, LevelObject* owner, int category);
    int findOrCreatePool(const char* asset, int count, glitch::collada::CColladaFactory* factory);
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

    unsigned char unknown0[0x27c];
    bool positionalOverride;        // +0x27c
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void setTutorialIds(int title, int text);
    int getDepth() const;
    void popAll(bool animate);
    void showTutorial();
};

extern int gNumPooledSmoke;

class Vehicle;
class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;

    unsigned char unknown0[4];
};

class Character {
public:
    VSLOT10(0) VSLOT10(1) VSLOT10(2)
    VSLOT(30) VSLOT(31) VSLOT(32) VSLOT(33)
    virtual bool isDead() const;                                                   // +0x88
    VSLOT(35) VSLOT(36) VSLOT(37) VSLOT(38) VSLOT(39)
    VSLOT10(4) VSLOT10(5) VSLOT10(6) VSLOT10(7) VSLOT10(8)
    VSLOT(90) VSLOT(91) VSLOT(92) VSLOT(93) VSLOT(94) VSLOT(95) VSLOT(96) VSLOT(97)
    virtual bool playAnimation(int anim, float speed, int a, int b, int c, int d); // +0x188

    bool isCurrentPlayer() const;
    void lean(float amount, float speed);

    unsigned char unknown4[0x2c - 4];
    CharacterAnimator animator;     // +0x2c
    unsigned char unknown30[0x478 - 0x30];
    float leanSpeed;                // +0x478
    unsigned char unknown47c[0x64c - 0x47c];
    Vehicle* chaseVehicle;          // +0x64c, set suppresses rider animations
};

class Vehicle;

class PlayerBase {
public:
    virtual void playerSlot0();
    virtual void playerSlot1();
    virtual void playerSlot2();
    virtual void playerSlot3();
    virtual void playerSlot4();
    virtual void playerSlot5();
    virtual void playerSlot6();
    virtual void playerSlot7();
    virtual void playerSlot8();
    virtual void playerSlot9();
    virtual void playerSlot10();
    virtual void playerSlot11();
    virtual void playerSlot12();
    virtual void playerSlot13();
    virtual void playerSlot14();
    virtual void playerSlot15();
    virtual void playerSlot16();
    virtual Vehicle* getVehicle() const;                    // +0x44
};

class Player : public PlayerBase, public Character {
public:
    static Player* s_player;

    void addDistanceTravelled(float distance, int kind);
    void addCurrentDriftDistance(float distance);
    void addCurrentJumpDistance(float distance);
    void driftFinished();
    void jumpFinished();
};

namespace Structs {
struct Vehicle;
struct Moto {
    unsigned char unknown0[0xec];
    int unknownEC; // +0xec
};
}

class Box2DUserInfo;

struct PhysicMaterial {
    unsigned short type;
    unsigned short triangle;                        // +0x02
    unsigned char unobserved4[0x28 - 4];
    Vector3 normal;                                 // +0x28, ground normal
    unsigned char unobserved34[0x98 - 0x34];
    Vector3 wallNormal;                             // +0x98
    unsigned char unobservedA4[0xd0 - 0xa4];
};

class Trail {
public:
    unsigned char unobserved0[0x44];
    bool restart;                                   // +0x44
};

class PhysicAttributes {
public:
    float GetWaterHeight(const Vector3& position);
    float GetHeight(const Vector3& position, float height, int slot, bool flag);
    float GetHeightFrom(int from, float height, const Vector3& position, int slot);
    const PhysicMaterial& getMaterial(int slot) const { return material[slot]; }
    bool isBlocked() const { return blocked; }

    static b2World* s_world;
    static b2Body* s_groundBody;
    static int MATERIAL_TYPE_WATER;
    static int MATERIAL_TYPE_CLIFF;

    unsigned char unobserved0[0x2c];
    bool blocked;                                   // +0x2c
    PhysicMaterial* material;                       // +0x30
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
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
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
    virtual void Stop();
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

    unsigned short objectFlags;                 // +0x4, bit 0 = has physics body
    unsigned char unknown6[0x10 - 0x6];
    glitch::scene::ISceneNode* sceneNode;       // +0x10
    unsigned char unknown14[0x18 - 0x14];
    PhysicAttributes* physics;                  // +0x18
    unsigned char unknown1c[0x24 - 0x1c];
    unsigned char objectType;                   // +0x24
    unsigned char unknown25[0x2c - 0x25];
};

// Secondary base at +44 holding only getMarkerType (Player has the same base as its
// primary). Its real name is not recovered.
class MarkerInterface {
public:
    virtual int getMarkerType() = 0;
};

// 72-byte wheel record.
struct WheelInfo {
    WheelInfo()
        : node(0), skidNode(0), touching(false),
          wheelPosition(0.0f, 0.0f, 0.0f), position(0.0f, 0.0f, 0.0f), groundHeight(0.0f),
          height(0.0f), previousHeight(0.0f), spin(0.0f),
          skidding(false), load(0.0f), suspension(0.0f), springVelocity(0.0f), surface(0)
    {
    }

    void reset()
    {
        node = 0;
        skidNode = 0;
        touching = false;
        wheelPosition.X = 0.0f; wheelPosition.Y = 0.0f; wheelPosition.Z = 0.0f;
        position.X = 0.0f; position.Y = 0.0f; position.Z = 0.0f;
        groundHeight = 0.0f; height = 0.0f; previousHeight = 0.0f; spin = 0.0f;
        skidding = false;
        springVelocity = 0.0f;
        suspension = 0.0f;
        load = 0.0f;
        surface = 0;
    }

    void setPosition(glitch::core::vector3df newPosition) { position = newPosition; }

    glitch::scene::ISceneNode* node;        // 0x00
    glitch::scene::ISceneNode* skidNode;    // 0x04
    bool touching;                          // 0x08
    glitch::core::vector3df wheelPosition;  // 0x0c, world position
    glitch::core::vector3df position;       // 0x18
    float groundHeight, height, previousHeight;
    float spin;                             // 0x30
    bool skidding;                          // 0x34
    float load, suspension, springVelocity;
    Trail* surface;                            // 0x44
};

struct CarSoundParameters {
    int mode;           // +0x00
    bool trigger;       // +0x04
    int rpm;            // +0x08
    int load;           // +0x0c
    unsigned int gear;  // +0x10
    float scale;        // +0x14
    int rpmCopyA;       // +0x18
    int rpmCopyB;       // +0x1c
};

class CarSounds {
public:
    void Update(CarSoundParameters* parameters);
};

class Vehicle : public LevelObject, public MarkerInterface {
public:
    Vehicle();

    // LevelObject overrides that appear as Vehicle:: in _ZTV4Moto.
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual int setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vector3 getTargetingOffset() const;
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
    virtual const glitch::core::aabbox3d<float>& getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual void clean();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void debug(glitch::video::IVideoDriver*);

    // Vehicle's own virtual slots in retail _ZTV7Vehicle order (216..408).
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

    Character* getDriver() const { return driver; }
    bool isEngineKept() const { return state225 & 1; }
    // Inferred: the handbrake as an amount and as a whole number. The conversion decides when GCC threads the test.
    float getHandbrakeAmount() const
    {
        if (controlMode == 1)
            return 1.0f;
        return 0.0f;
    }
    int getHandbrake() const
    {
        if (flags & 2)
            return (int)getHandbrakeAmount();
        return 0;
    }
    // Inferred: like PhysicAttributes::getMaterial(). It leaves no trace but the order of GCC's names.
    const WheelInfo& getWheel(int slot) const { return wheels[slot]; }
    // Inferred: the drag at a point, returned through two numbers.
    static void getDrag(b2Body* chassis, float pointX, float pointY, const float& factor, float& x, float& y)
    {
        b2Vec2 drag = chassis->GetLinearVelocityFromWorldPoint(b2Vec2(pointX, pointY));
        const float length = drag.Length();
        if (length != 0.0f) {
            drag *= factor / length;
            x = drag.x;
            y = drag.y;
            return;
        }
        x = drag.x;
        y = drag.y;
    }
    void loadExplosion(const char* animation);
    void enableBackfaceCulling(bool enabled);
    bool isAirborne() const;
    bool hasAWheelDown() const;
    bool isCompletelyGrounded() const;
    void _adjustEnginePitch(unsigned int gear);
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
    void CreateBody();
    void resetPreviousPos();
    void _setYaw(float radians);
    void HandleLights(float dt);
    float _accelerateVelocity(float current, float target, float rate, float dt) const;

    unsigned char unknown30[0x3c - 0x30];
    glitch::core::vector3df basisY;             // +0x3c
    unsigned char unknown48[0x64 - 0x48];
    int controlMode;                            // +0x64
    unsigned char unknown68[0x6c - 0x68];
    bool hasWheelsFlag;                         // +0x6c
    unsigned char unknown6d[0x78 - 0x6d];
    float rotationZ;                            // +0x78
    float pitchAngle;                           // +0x7c
    float leanAngle;                            // +0x80
    int wheelCount;                             // +0x84
    WheelInfo* wheels;                          // +0x88
    unsigned char unknown8c[0x90 - 0x8c];
    float brakeForwardForce;                    // +0x90
    float brakeReverseForce;                    // +0x94
    unsigned int mass;                          // +0x98
    float skidThreshold;                        // +0x9c
    float steeringLimit;                        // +0xa0, degrees
    unsigned char unknowna4[0xac - 0xa4];
    float dragFactor;                           // +0xac
    unsigned char unknownb0[0xb4 - 0xb0];
    float skidSpeed;                            // +0xb4
    unsigned char unknownb8[0xe8 - 0xb8];
    float springStiffness;                      // +0xe8
    float springDamping;                        // +0xec
    float suspensionUp;                         // +0xf0
    float suspensionDown;                       // +0xf4
    unsigned char unknownf8[0xfc - 0xf8];
    unsigned int wheelSpacing;                  // +0xfc
    unsigned char unknown100[0x108 - 0x100];
    float steeringSpeedFactor;                  // +0x108
    float steeringScale;                        // +0x10c
    unsigned char unknown110[0x124 - 0x110];
    bool floating;                              // +0x124
    glitch::core::vector3df previousVelocity;   // +0x128
    glitch::core::vector3df velocity;           // +0x134
    unsigned char unknown140[0x174 - 0x140];
    bool turnLeft;                              // +0x174
    unsigned char unknown175[0x178 - 0x175];
    float turnAmount;                           // +0x178
    float pitch;                                // +0x17c
    unsigned int flags;                         // +0x180
    unsigned char unknown184[0x18c - 0x184];
    float accelerationAmount;                   // +0x18c
    float brakeScale;                           // +0x190
    int gear;                                   // +0x194, -1 = held rpm
    unsigned char unknown198[0x1a8 - 0x198];
    bool noLandingSound;                        // +0x1a8
    bool engineOn;                              // +0x1a9
    unsigned char unknown1aa[0x1ac - 0x1aa];
    float brakeForce;                           // +0x1ac
    float minBrakeSpeed;                        // +0x1b0
    unsigned char unknown1b4[0x1d0 - 0x1b4];
    CarSounds* carSounds;                       // +0x1d0
    CarSoundParameters* carSoundParameters;     // +0x1d4
    int idleSoundRpm;                           // +0x1d8
    unsigned char unknown1dc[0x1e0 - 0x1dc];
    int previousSoundRpm;                       // +0x1e0
    int carSoundMode;                           // +0x1e4
    bool carSoundTrigger;                       // +0x1e8
    int soundMinimumRpm;                        // +0x1ec
    int soundRpmRange;                          // +0x1f0
    unsigned char unknown1f4[0x1f8 - 0x1f4];
    float enginePitchSpeed;                     // +0x1f8
    float soundMaximumSpeed;                    // +0x1fc
    int previousSoundLoad;                      // +0x200
    int soundLoadDuration;                      // +0x204
    int soundLoadCountdown;                     // +0x208
    float previousSoundGear;                    // +0x20c
    glitch::core::vector3df previousPosition;   // +0x210
    unsigned char unknown21c;
    bool jumping;                               // +0x21d
    unsigned char unknown21e[0x224 - 0x21e];
    bool wasAirborne;                           // +0x224
    union {
        struct {
            unsigned char keepEngine : 1;       // +0x225 bit 0
            unsigned char unknown225rest : 7;
        };
        bool field225;
        unsigned char state225;
    };
    unsigned char unknown226[0x238 - 0x226];
    glitch::core::vector3df wheelCentre;        // +0x238
    glitch::core::vector3df transformedCentre;  // +0x244
    b2Body* body;                               // +0x250
    unsigned char unknown254[0x264 - 0x254];
    float driftAmount;                          // +0x264
    float steeringAngle;                        // +0x268
    float groundHeight;                         // +0x26c
    glitch::scene::ISceneNode* enabledSceneNode; // +0x270
    unsigned char unknown274[0x278 - 0x274];
    glitch::scene::ISceneNode* bodyMorpher;     // +0x278
    unsigned char unknown27c[0x280 - 0x27c];
    Character* driver;                          // +0x280
    float distanceSQ;                           // +0x284
    float accelerationSQ;                       // +0x288
    unsigned char unknown28c[0x29c - 0x28c];
    float targetSpeed29c;                       // +0x29c
    float maxSpeed;                             // +0x2a0
    unsigned char unknown2a4[0x390 - 0x2a4];
    bool skidSoundStopping;                     // +0x390
    bool wheelieSoundStopping;                  // +0x391
    unsigned char unknown392[0x398 - 0x392];
    int maxHealth;                              // +0x398
    int health;                                 // +0x39c
    unsigned char unknown3a0[0x3d4 - 0x3a0];
    float speed;                                // +0x3d4
    float spinAngle;                            // +0x3d8
    unsigned char unknown3dc[0x3fc - 0x3dc];
    float resetDistance;                        // +0x3fc
    unsigned char unknown400[0x41c - 0x400];
};

// Retail UID strings that the linker merged into other TUs' string pools.
static const char k_wheel_front_node[] __attribute__((section(".rodata._ZL18k_wheel_front_node"))) = "wheel_front-node";
static const char k_wheel_back_node[] __attribute__((section(".rodata._ZL17k_wheel_back_node"))) = "wheel_back-node";
static const char k_car_body_mesh_morpher[] __attribute__((section(".rodata._ZL23k_car_body_mesh_morpher"))) = "car_body-mesh-morpher";
static const char k_car_body_mesh_morpher_skin[] __attribute__((section(".rodata._ZL28k_car_body_mesh_morpher_skin"))) = "car_body-mesh-morpher-skin";
static const char k_p_smoke_01[] __attribute__((section(".rodata._ZL12k_p_smoke_01"))) = "./p_smoke_01.bdae";
static const char k_car_body_node[] __attribute__((section(".rodata._ZL15k_car_body_node"))) = "car_body-node";
static const char motoExplosionAnimation[] __attribute__((section(".rodata._ZL22motoExplosionAnimation"))) = "./anim_bike_explode.bdae";

class Moto : public Vehicle {
public:
    Moto();

    // Key function: grabSceneNode is the first non-inline virtual, so this
    // TU emits _ZTV4Moto.
    virtual glitch::scene::ISceneNode* grabSceneNode(int type, void*** data);
    virtual void dropSceneNode();
    virtual int setupSceneNode(int type, glitch::scene::ISceneNode* node, int pool, void** data);
    virtual ~Moto();
    virtual int getProperty(int property) const;
    virtual void WarmUp();
    virtual void* getSkinMesh() { return bodyMorpher; }
    virtual void Stop();
    virtual void UpdateCarSounds();
    virtual void loadExtraNodeElements();
    virtual void startDriving();
    virtual void playDriveSfx(unsigned int);
    virtual int getLeftEnterAnimation() const;
    virtual int getRightEnterAnimation() const;
    virtual int getLeftExitAnimation() const;
    virtual int getRightExitAnimation() const;
    virtual void spinWheels(float);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateWheels(Box2DUserInfo* info);
    virtual void ResetBodyPosition();
    virtual bool hasDoors() const;
    virtual bool shouldOverrideCharacterTurn() const;
    virtual void _processAccel(int value);
    virtual void _processBrake(int time);
    virtual void _processReverse(int);
    virtual void _applyStopCondition();
    virtual void loadExplosion() { Vehicle::loadExplosion(motoExplosionAnimation); }
    virtual void UpdatePhysic(float);
    virtual bool isDoorOpened(bool) const { return true; }
    virtual bool isDoorOpening(bool) const { return false; }
    virtual void collision(Vector3 point, int value, Vehicle* other);
    virtual int getImpactSound(float force, int material, Vehicle* other);
    virtual void respondToCollision(const Vector3& normal, float force);
    virtual void Load(const Structs::Moto& data);

    int getBurnoutAnimation() const;
    bool wantsBurnout() const;
    void updateRiderAnimation();

    static bool s_motoTutorial;
    static const int s_motoImpactSounds[3];

    float m_x41c;                               // +0x41c
    float m_x420;                               // +0x420
    glitch::scene::ISceneNode* bodyNode;        // +0x424
    float m_x428;                               // +0x428
    float m_x42c;                               // +0x42c
    unsigned char unknown430[0x434 - 0x430];
    float m_x434;                               // +0x434
    float m_x438;                               // +0x438
    unsigned char unknown43c[0x444 - 0x43c];
    float m_x444;                               // +0x444
    float m_x448;                               // +0x448
    float m_x44c;                               // +0x44c
    bool unknown450;                            // +0x450
    int wheelPool;                              // +0x454
    bool riderAccelerating;                     // +0x458
    int unknown45c;                             // +0x45c
    b2Joint* joint;                                 // +0x460
};

void operator delete(void*) throw();

// Limits a value and returns a reference to the value or to the limit, unlike glitch::core::clamp.
template<class T>
inline const T& limit(const T& value, const T& low, const T& high)
{
    return value < low ? low : value < high ? value : high;
}

// Every call passes layer 151, so GCC folds it into a clone (0x344098).
static void setupRenderLayer(glitch::scene::ISceneNode* node, int layer)
{
    node->setRenderingLayer(layer);
    for (glitch::scene::ChildIterator it = node->childrenBegin(); it != node->childrenEnd(); ++it)
        setupRenderLayer(*it, layer);
}

void Moto::CreateWheels(Box2DUserInfo*)
{
    if (!wheels[0].node)
        return;
    wheels[0].setPosition(wheels[0].node->getPosition());
    wheels[0].position.Z = 0.0f;
    wheels[1].setPosition(wheels[1].node->getPosition());
    wheels[1].position.Z = 0.0f;
    const glitch::core::vector3df centre =
        (wheels[0].position + wheels[1].position) / (float)wheelCount;
    wheelCentre = centre;
}

void Moto::respondToCollision(const Vector3& normal, float force)
{
    const Vector3 forwardVector = GetFront();
    const float forward = (normal / force).dotProduct(forwardVector);
    {
        WheelInfo& wheel = wheels[0];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp(-forward * force * 15.0f, 0.0f, 500.0f);
    }
    {
        WheelInfo& wheel = wheels[1];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp(force * forward * 15.0f, 0.0f, 500.0f);
    }
    wheels[0].skidding = false;
    wheels[1].skidding = false;
}

int Moto::getLeftEnterAnimation() const
{
    return 149;
}

int Moto::getRightEnterAnimation() const
{
    return 150;
}

bool Moto::hasDoors() const
{
    return false;
}

bool Moto::shouldOverrideCharacterTurn() const
{
    return true;
}

int Moto::getLeftExitAnimation() const
{
    return 151;
}

int Moto::getRightExitAnimation() const
{
    return 152;
}

void Moto::_processReverse(int)
{
    if (driver && !driver->chaseVehicle)
        driver->playAnimation(158, 1.0f, 0, 6, 125, 0);
    brakeForce = -brakeForwardForce;
}

void Moto::_applyStopCondition()
{
    if (!keepEngine && speed <= 0.5f && engineOn && !unknown450) {
        if (controlMode)
            Stop();
        riderAccelerating = false;
    }
}

int Moto::getBurnoutAnimation() const
{
    return 23;
}

void Moto::Load(const Structs::Moto& data)
{
    Vehicle::Load(reinterpret_cast<const Structs::Vehicle&>(data));
    unknown45c = data.unknownEC;
}

int Moto::getImpactSound(float force, int, Vehicle* other)
{
    if (other) {
        if (force > 30.0f)
            return getMediumImpactSound();
        return getSmallImpactSound();
    }
    return s_motoImpactSounds[rand() % 3];
}

void Moto::collision(Vector3 point, int value, Vehicle* other)
{
    Vehicle::collision(point, value, other);
    riderAccelerating = true;
}

void Moto::startDriving()
{
    Vehicle::startDriving();
    if ((StoryManager::getInstance()->m_flags & 1) && !s_motoTutorial
        && !ScriptManager::getInstance()->isInCinematic() && Player::s_player == driver)
    {
        s_motoTutorial = true;
        MenuManager::getInstance()->setTutorialIds(0x30a3, 0x30a4);
        if (MenuManager::getInstance()->getDepth() > 0)
            MenuManager::getInstance()->popAll(false);
        MenuManager::getInstance()->showTutorial();
    }
}

void Moto::Stop()
{
    Vehicle::Stop();
    if (driver && !driver->isDead() && !driver->chaseVehicle)
        driver->playAnimation(159, 1.0f, 0, 6, 125, 0);
    riderAccelerating = false;
}

void Moto::playDriveSfx(unsigned int gear)
{
    const bool enabled = (flags & 0x10) && getDriver() == Player::s_player;
    if (!enabled)
        return;
    updateLoopSfx(299, driftAmount > 0.0f && isCompletelyGrounded(), skidSoundStopping);
    updateLoopSfx(282, (flags & 2) && (wheels[0].skidding || wheels[1].skidding) && controlMode == 1, wheelieSoundStopping);
    if (isAirborne() && !noLandingSound)
        wasAirborne = true;
    if (wasAirborne && hasAWheelDown()) {
        wasAirborne = false;
        SoundManager::getInstance()->fireAndForget(getSmallImpactSound(), GetPosition());
    }
    if (gear > 1)
        _adjustEnginePitch(gear);
}

void Moto::_processBrake(int)
{
    if (minBrakeSpeed < 80.0f)
        minBrakeSpeed = 80.0f;
    if (controlMode == 1) {
        brakeForce = -brakeReverseForce * brakeScale;
        return;
    }
    if (driver && driver->isCurrentPlayer()) {
        if (!(flags & 0x40) && !riderAccelerating) {
            if (driver && !driver->chaseVehicle)
                driver->playAnimation(158, 1.0f, 0, 6, 125, 0);
            brakeForce = -brakeForwardForce;
            body->WakeUp();
        } else {
            engineOn = true;
        }
        return;
    }
    if (keepEngine)
        engineOn = true;
    else
        Stop();
    flags |= 2;
}

void Moto::_processAccel(int value)
{
    Vehicle::_processAccel(value);
    if (!riderAccelerating && driver && !unknown450) {
        if (!driver->chaseVehicle)
            driver->playAnimation(156, 1.0f, 0, 6, 125, 0);
        riderAccelerating = true;
    }
}

int Moto::getProperty(int property) const
{
    return Vehicle::getProperty(property);
}

// Response curve of the player's steering input.
static inline float steeringCurve(float amount)
{
    if (amount == 0.0f)
        return 0.0f;
    if (amount == 1.0f)
        return 1.0f;
    return powf(amount, 1.618034f);
}

// Whether the rider shows the burnout animation.
inline bool Moto::wantsBurnout() const
{
    if (driver->leanSpeed < 0.0f && controlMode == 0)
        return true;
    return unknown450;
}

// Starts the rider's burnout animation, or the one that leaves it again.
inline void Moto::updateRiderAnimation()
{
    if (wantsBurnout()) {
        if (!driver->animator.isCurrentMainAnimation(23))
            driver->playAnimation(getBurnoutAnimation(), 1.0f, 0, 6, 125, 0);
    } else if (driver->animator.isCurrentMainAnimation(23)) {
        if (controlMode == 0) {
            if (!driver->chaseVehicle)
                driver->playAnimation(159, 1.0f, 0, 6, 125, 0);
        } else {
            if (!driver->chaseVehicle)
                driver->playAnimation(156, 1.0f, 0, 6, 125, 0);
        }
    }
}

// Moves the bike for one physics step, as Car::UpdatePhysic does for four wheels: rider animations and the
// burnout (which pins the front wheel to the ground body), side friction of both wheels with the player's
// drift, the driving force, steering, the wheelie and stoppie forces, and the contact and spring of each wheel.
void Moto::UpdatePhysic(float dt)
{
    m_x41c = dt;
    resetDistance += dt * -1000.0f;
    if (resetDistance < 0.0f)
        resetDistance = 0.0f;
    for (int i = 0; i < wheelCount; ++i)
        sceneNode->getAbsoluteTransformation().transformVect(wheels[i].wheelPosition, wheels[i].position);

    if (driver) {
        updateRiderAnimation();
        if (driver->leanSpeed < 0.0f && accelerationAmount > 0.0f && controlMode == 0)
            unknown450 = true;
        const bool released = driver->leanSpeed >= 0.0f || accelerationAmount == 0.0f;
        if (released)
            unknown450 = false;
    } else {
        accelerationAmount = 0.0f;
        turnAmount = 0.0f;
        brakeScale = 0.0f;
        pitch = 0.0f;
    }

    if (unknown450 && wheels[1].skidding) {
        // A burnout: the front wheel turns around a fixed point of the ground.
        body->WakeUp();
        if (!joint) {
            b2RevoluteJointDef definition;
            const b2Vec2 anchor(wheels[0].node->getAbsolutePosition().X / 100.0f,
                wheels[0].node->getAbsolutePosition().Y / 100.0f);
            definition.Initialize(body, PhysicAttributes::s_groundBody, anchor);
            joint = PhysicAttributes::s_world->CreateJoint(&definition);
        }
    } else {
        unknown450 = false;
        if (joint) {
            PhysicAttributes::s_world->DestroyJoint(joint);
            joint = 0;
        }
    }

    b2Vec2 frontImpulse(cosf(steeringAngle), sinf(steeringAngle));
    frontImpulse = b2Mul(body->R, frontImpulse);
    b2Vec2 rearImpulse = body->R.col1;
    const b2Vec2 frontVelocity = body->GetLinearVelocityFromWorldPoint(
        b2Vec2(wheels[0].wheelPosition.X / 100.0f, wheels[0].wheelPosition.Y / 100.0f));
    const b2Vec2 rearVelocity = body->GetLinearVelocityFromWorldPoint(
        b2Vec2(wheels[1].wheelPosition.X / 100.0f, wheels[1].wheelPosition.Y / 100.0f));
    if (driver && !driver->isCurrentPlayer()) {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 0.1f * mass;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 0.15f * mass;
    } else {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 0.05f * mass;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 0.1f * mass;
    }

    if (getDriver()) {
        if (getDriver()->isCurrentPlayer()) {
            // The player's bike drifts when the side force of the rear wheel exceeds the threshold.
            const float grip = skidThreshold;
            const float weight = mass;
            const float threshold = grip * 175000.0f;
            const float inverse = 1000.0f / weight;
            const float energy = inverse * b2Dot(rearImpulse, rearImpulse);
            const float measure = inverse * energy;
            const float previousDrift = driftAmount;
            if (driftAmount > 0.0f) {
                driftAmount += dt * 0.5f;
                if (driftAmount > 1.0f)
                    driftAmount = 1.0f;
                const float friction = grip * 0.3f * weight / 1000.0f;
                frontImpulse *= 1.0f - driftAmount + friction * driftAmount;
                rearImpulse *= 1.0f - driftAmount + friction * 0.15f * driftAmount;
                if (threshold > measure) {
                    driftAmount = 0.0f;
                    if (getDriver() == Player::s_player)
                        Player::s_player->driftFinished();
                }
            } else {
                const float slideLimit = grip * 5000.0f;
                if (measure > threshold || (measure > slideLimit && (flags & 2)))
                    driftAmount = flags & 2 ? 1.0f : 0.25f;
            }
            // Each skid node plays its animation while its wheel drifts on the ground.
            glitch::scene::ISceneNodeAnimator* front
                = wheels[0].skidNode->getAnimators().first->element->getTimelineAnimator();
            if (front && !unknown450) {
                if (!wheels[0].touching && wheels[0].skidding && speed >= skidSpeed
                    && ((driftAmount != 0.0f && previousDrift == 0.0f) || ((flags & 2) && controlMode == 1))) {
                    wheels[0].skidNode->setVisible(true);
                    front->setCurrentTime((int)((front->startTime + front->endTime) * 0.5f));
                    front->setSpeed(1.0f);
                    wheels[0].touching = true;
                } else if ((driftAmount == 0.0f && !((flags & 2) && controlMode == 1)) || speed < skidSpeed) {
                    front->setCurrentTime(front->startTime);
                    front->setSpeed(0.0f);
                    wheels[0].touching = false;
                }
            }
            glitch::scene::ISceneNodeAnimator* rear
                = wheels[1].skidNode->getAnimators().first->element->getTimelineAnimator();
            if (rear) {
                if (!wheels[1].touching && wheels[1].skidding
                    && ((driftAmount != 0.0f && previousDrift == 0.0f) || unknown450
                        || getHandbrake() > 0 || speed >= skidSpeed)) {
                    wheels[1].skidNode->setVisible(true);
                    rear->setCurrentTime((int)((rear->startTime + rear->endTime) * 0.5f));
                    rear->setSpeed(1.0f);
                    wheels[1].touching = true;
                } else if ((driftAmount == 0.0f && !unknown450 && !((flags & 2) && controlMode == 1))
                    || (speed < skidSpeed && !unknown450)) {
                    rear->setCurrentTime(rear->startTime);
                    rear->setSpeed(0.0f);
                    wheels[1].touching = false;
                }
            }
        }
    }

    float dragY;
    float dragX;
    const bool resting = !engineOn || !(speed > 0.5f);
    if (resting) {
        dragX = 0.0f;
        dragY = 0.0f;
    } else {
        // Inferred: the label of the empty constructor keeps the threaded block apart.
        b2Vec2 rearWheel;
        b2Body* const chassis = body;
        rearWheel = b2Vec2(wheels[1].wheelPosition.X / 100.0f, wheels[1].wheelPosition.Y / 100.0f);
        getDrag(chassis, rearWheel.x, rearWheel.y, dragFactor, dragX, dragY);
    }
    b2Vec2 driveForce = -body->R.col2;
    driveForce *= 2.0f * brakeForce;

    Vector3 normal = (physics->getMaterial(1).normal + physics->getMaterial(2).normal) / 2.0f;
    normal.normalize();
    const float weight = normal.dotProduct(Vector3(0.0f, 0.0f, mass * 9.8f));
    normal = normal * weight;

    if (!isEngineKept()) {
        if (!(flags & 0x20)) {
            if (hasAWheelDown()) {
                const float healthRatio = (float)health / (float)maxHealth;
                float maximum;
                if (velocity.dotProduct(GetFront()) < 0.0f && !riderAccelerating) {
                    maximum = (unsigned int)unknown45c;
                } else {
                    if (healthRatio > 0.3f)
                        maximum = maxSpeed;
                    else if (healthRatio < 0.15f)
                        maximum = maxSpeed * 0.15f * 2.0f;
                    else
                        maximum = healthRatio * maxSpeed * 2.0f;
                    if ((flags & 0x10000000) && Player::s_player->getVehicle()) {
                        maximum = (float)((double)maximum * ((double)turnAmount * -0.7 + 1.0));
                        const Vector3 difference = Player::s_player->getVehicle()->GetPosition() - GetPosition();
                        maximum += maximum * glitch::core::clamp(difference.dotProduct(GetFront()) / 4500.0f, -1.0f, 1.0f) * 0.67f;
                    }
                }
                const b2Vec2 rearPoint(wheels[1].wheelPosition.X / 100.0f, wheels[1].wheelPosition.Y / 100.0f);
                const b2Vec2 frontPoint(wheels[0].wheelPosition.X / 100.0f, wheels[0].wheelPosition.Y / 100.0f);
                floating = false;
                if (physics->material->type == PhysicAttributes::MATERIAL_TYPE_WATER) {
                    const float depth = GetPosition().Z;
                    if (depth < 0.0f) {
                        // The deeper the bike sinks, the stronger the drag and the weaker the engine.
                        float ratio;
                        if (depth < -150.0f) {
                            floating = true;
                            ratio = 1.0f;
                        } else {
                            ratio = depth / -150.0f;
                        }
                        const b2Vec2 drag = body->GetLinearVelocityFromWorldPoint(rearPoint);
                        dragX = drag.x;
                        dragY = drag.y;
                        const float length = drag.Length();
                        if (length > 0.0f) {
                            const float factor = ratio * dragFactor * 5.0f / length;
                            dragX *= factor;
                            dragY *= factor;
                        }
                        maximum *= 1.0f - ratio;
                    }
                }
                if (unknown450) {
                    // The burnout pushes the rear wheel sideways around the pinned front wheel.
                    glitch::core::vector2d<float> direction(body->R.col2.x, body->R.col2.y);
                    direction.rotateBy((turnLeft ? -90.0f : 90.0f) * turnAmount, glitch::core::vector2d<float>());
                    const b2Vec2 side(direction.X, direction.Y);
                    b2Vec2 resistance;
                    const bool standing = !engineOn || !(speed > 0.5f);
                    float y;
                    float x;
                    if (standing) {
                        x = 0.0f;
                        y = 0.0f;
                    } else {
                        b2Vec2 rearWheel;
                        b2Body* const chassis = body;
                        rearWheel = b2Vec2(wheels[1].wheelPosition.X / 100.0f, wheels[1].wheelPosition.Y / 100.0f);
                        getDrag(chassis, rearWheel.x, rearWheel.y, 1000.0f, x, y);
                    }
                    resistance.Set(x, y);
                    const b2Vec2 thrust = dt * 5000.0f * side;
                    body->ApplyForce(thrust - resistance, rearPoint);
                    driftAmount = 1.0f;
                } else if (physics && !physics->isBlocked()) {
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
                        force.x -= dragX;
                        force.y -= dragY;
                        body->ApplyForce(force, rearPoint);
                    }
                    body->ApplyImpulse(rearImpulse, rearPoint);
                    body->ApplyImpulse(frontImpulse, frontPoint);
                } else {
                    // Against a wall: only a force that leads away from it is applied.
                    Vector3 wall = -physics->material->wallNormal;
                    if (physics->material->normal.Z < -wall.Z)
                        wall.set(physics->material->normal);
                    const Vector3 force(driveForce.x, driveForce.y, 0.0f);
                    const Vector3 motion(body->GetLinearVelocity().x, body->GetLinearVelocity().y, 0.0f);
                    wall.Z = 0.0f;
                    wall.normalize();
                    // Inferred: two named values, so that the test needs no temporary.
                    const float push = force.dotProduct(wall);
                    const float slide = motion.dotProduct(wall);
                    if (!(push < 0.0f || slide < 0.0f)) {
                        body->ApplyForce(b2Vec2(force.X, force.Y), rearPoint);
                    } else {
                        body->SetLinearVelocity(b2Vec2(0.0f, 0.0f));
                        body->SetAngularVelocity(0.0f);
                        for (int i = 0; i < wheelCount; ++i)
                            wheels[i].spin = 0.0f;
                        previousVelocity = velocity = Vector3(0.0f, 0.0f, 0.0f);
                    }
                    physics->blocked = false;
                }
            }
        }
    }

    if (isEngineKept()) {
        int contacts = 0;
        for (int i = 0; i < wheelCount; ++i) {
            if (wheels[i].skidding || wheels[i].groundHeight < 0.0f)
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

    const PhysicMaterial& frontSurface = physics->getMaterial(1);
    if (frontSurface.type == PhysicAttributes::MATERIAL_TYPE_CLIFF) {
        if (wheels[0].skidding) {
            const b2Vec2 push(physics->getMaterial(1).normal.X, physics->getMaterial(1).normal.Y);
            const b2Vec2 motion = body->GetLinearVelocity();
            body->SetLinearVelocity(push + motion);
        }
    }
    const PhysicMaterial& rearSurface = physics->getMaterial(2);
    if (rearSurface.type == PhysicAttributes::MATERIAL_TYPE_CLIFF) {
        if (wheels[1].skidding) {
            const b2Vec2 push(physics->getMaterial(2).normal.X, physics->getMaterial(2).normal.Y);
            const b2Vec2 motion = body->GetLinearVelocity();
            body->SetLinearVelocity(push + motion);
        }
    }

    if (!isEngineKept()) {
        // A wheelie weakens the steering. The player's lean follows a curve.
        if (driver && m_x42c > 0.0f)
            turnAmount *= glitch::core::clamp(m_x448 + 1.0f - m_x42c, 0.0f, 1.0f);
        m_x420 = turnAmount;
        float angle = steeringLimit * glitch::core::DEGTORAD * m_x420 * (turnLeft ? 1.0f : -1.0f);
        if (driver && driver->isCurrentPlayer()) {
            m_x420 = steeringCurve(turnAmount);
            angle *= (1.0f - speed / maxSpeed * steeringSpeedFactor) * steeringScale;
        }
        steeringAngle = -angle;
    }

    groundHeight = physics->GetHeight(GetPosition(), getBoundingBox().getExtent().Z, 0, false);

    const bool leaning = driver == Player::s_player && !unknown450;
    if (leaning) {
        // The rider's lean and the acceleration lift one of the wheels.
        const Vector3 axis = getWheel(0).wheelPosition - getWheel(1).wheelPosition;
        m_x42c = 1.0f - (axis.X * axis.X + axis.Y * axis.Y) / axis.getLengthSQ();
        m_x428 = 0.0f;
        const float lean = driver->leanSpeed;
        if (velocity.getLengthSQ() > 0.1f) {
            const float change = lean - m_x444;
            m_x444 = lean;
            m_x428 += change * 50000.0f;
        }
        Vector3 front = GetFront();
        front.Z = 0.0f;
        front.normalize();
        const float acceleration
            = ((velocity - previousVelocity) * 1000.0f / (float)GS3DStuff::s_dt).dotProduct(front);
        const float inertia = m_x428 + acceleration * 0.1f * 120.0f;
        m_x428 = inertia;
        const float& effort = acceleration < 0.0f ? limit(-lean, 0.0f, 1.0f) : limit(lean, 0.0f, 1.0f);
        m_x428 = inertia + acceleration * effort * 180.0f;
        m_x428 += velocity.dotProduct(front) * lean * 55.0f;
    }

    for (int i = 0; i < wheelCount; ++i) {
        WheelInfo& wheel = wheels[i];
        wheel.spin += dt * -1961.33f + 0.0f;
        if (i == 1)
            wheel.spin -= dt * m_x428 * m_x44c;
        else
            wheel.spin += dt * m_x428;
        wheel.groundHeight = wheel.skidding && physics->getMaterial(i + 1).triangle != 0x5ffd
            ? physics->GetHeight(wheel.wheelPosition, getBoundingBox().getExtent().Z, i + 1, false)
            : physics->GetHeightFrom(0, getBoundingBox().getExtent().Z, wheel.wheelPosition, i + 1);
        wheel.height = (wheel.groundHeight - wheel.wheelPosition.Z) * physics->getMaterial(i + 1).normal.Z;
        wheel.height = glitch::core::clamp(wheel.height, -suspensionDown, suspensionUp);
        wheel.wheelPosition.Z += dt * wheel.spin;
        if (wheel.skidding && wheel.spin < 0.0f)
            wheel.spin = (-physics->getMaterial(i + 1).normal).dotProduct(velocity) * 100.0f;
        if (wheel.wheelPosition.Z <= wheel.groundHeight + 1.0f) {
            wheel.wheelPosition.Z = wheel.groundHeight;
            wheel.skidding = true;
        } else {
            wheel.skidding = false;
        }
        const float stiffness = springStiffness * 1000.0f;
        const float acceleration = -stiffness * wheel.suspension / wheel.load
            - wheel.springVelocity * springDamping - 9.8f;
        wheel.springVelocity += dt * acceleration;
        wheel.suspension += dt * wheel.springVelocity;
        wheel.suspension -= wheel.height - wheel.previousHeight;
        wheel.suspension = glitch::core::clamp(wheel.suspension, -suspensionDown, suspensionUp);
        wheel.previousHeight = wheel.height;
    }

    if (isAirborne()) {
        jumping = true;
    } else if (jumping) {
        jumping = false;
        if (getDriver() == Player::s_player)
            Player::s_player->jumpFinished();
    }
    HandleLights(dt);
    // The trails restart when the bike does not skid or the rear wheel is off the ground.
    if ((!(flags & 2) && driftAmount <= 0.0f) || !wheels[1].skidding) {
        for (int i = 0; i < wheelCount; ++i) {
            if (wheels[i].surface)
                wheels[i].surface->restart = true;
        }
    }
    if (wheels[1].skidding && !wheels[0].skidding) {
        m_x434 += dt * velocity.getLength();
        AchievementManager::s_achievementManager->recordWheelie((int)m_x434);
    } else {
        AchievementManager::s_achievementManager->recordWheelie((int)m_x434);
        m_x434 = 0.0f;
    }
    if (!wheels[1].skidding && wheels[0].skidding) {
        m_x438 += dt * velocity.getLength();
        AchievementManager::s_achievementManager->recordStoppie((int)m_x438);
    } else {
        AchievementManager::s_achievementManager->recordStoppie((int)m_x438);
        m_x438 = 0.0f;
    }
    if (accelerationAmount == 0.0f && brakeScale == 0.0f && turnAmount == 0.0f)
        body->m_angularVelocity = _accelerateVelocity(body->m_angularVelocity, 0.0f, 0.2f, dt);
    noLandingSound = false;
}

void Moto::dropSceneNode()
{
    Vehicle::dropSceneNode();
    bodyNode = 0;
    SceneNodeManager* manager = SceneNodeManager::getInstance();
    manager->drop(wheelPool, wheels[0].skidNode);
    manager->drop(wheelPool, wheels[1].skidNode);
}

void Moto::loadExtraNodeElements()
{
    Application::GetInstance();
    wheels[0].node = sceneNode->getSceneNodeFromUID(k_wheel_front_node);
    wheels[1].node = sceneNode->getSceneNodeFromUID(k_wheel_back_node);
    bodyMorpher = sceneNode->getSceneNodeFromUID(k_car_body_mesh_morpher);
    bodyNode = sceneNode->getSceneNodeFromUID(k_car_body_node);
    if (wheelPool >= 0) {
        for (int i = 0; i < wheelCount; i++) {
            wheels[i].skidNode = SceneNodeManager::getInstance()->grab(wheelPool, 0, 0, 0);
            wheels[i].skidNode->setVisible(false);
        }
    }
}

glitch::scene::ISceneNode* Moto::grabSceneNode(int type, void***)
{
    void** info;
    glitch::scene::ISceneNode* const result = Vehicle::grabSceneNode(type ? type : 21, &info);
    wheels[0].node = (glitch::scene::ISceneNode*)info[17];
    wheels[1].node = (glitch::scene::ISceneNode*)info[18];
    bodyNode = (glitch::scene::ISceneNode*)info[19];
    wheelPool = (int)info[20];
    for (int i = 0; i < wheelCount; ++i) {
        wheels[i].skidNode = SceneNodeManager::getInstance()->grab(wheelPool, 0, 0, 0);
        wheels[i].skidNode->setVisible(false);
        glitch::scene::ISceneNodeAnimator* animator =
            wheels[i].skidNode->getAnimators().first->element->getTimelineAnimator();
        if (animator)
            animator->setEnabled(0);
        wheels[i].node->addChild(wheels[i].skidNode);
        wheels[i].skidNode->setPosition(glitch::core::vector3df(0.0f, 0.0f, -(float)(wheelSpacing >> 1)));
        wheels[i].skidNode->setAutomaticCulling(0);
        const glitch::core::vector3df position = wheels[i].skidNode->getAbsolutePosition();
    }
    enableBackfaceCulling(true);
    if (objectFlags & 1)
        CreateBody();
    return result;
}

void Moto::WarmUp()
{
    LevelObject::WarmUp();
    if (s_nodePoolID[objectType] != 0xff) {
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        manager->manage(s_nodePoolID[objectType], this, 21);
    }
}

Moto::~Moto()
{
}


int Moto::setupSceneNode(int type, glitch::scene::ISceneNode* node, int pool, void** data)
{
    const int result = Vehicle::setupSceneNode(type, node, pool, data);
    Application::GetInstance();
    data[17] = node->getSceneNodeFromUID(k_wheel_front_node);
    data[18] = node->getSceneNodeFromUID(k_wheel_back_node);
    data[11] = node->getSceneNodeFromUID(k_car_body_mesh_morpher);
    setupRenderLayer(node->getSceneNodeFromUID(k_wheel_front_node), 151);
    setupRenderLayer(node->getSceneNodeFromUID(k_wheel_back_node), 151);
    if (node->getSceneNodeFromUID(k_car_body_mesh_morpher_skin))
        node->getSceneNodeFromUID(k_car_body_mesh_morpher_skin)->setRenderingLayer(151);
    data[19] = node->getSceneNodeFromUID(k_car_body_node);
    setupRenderLayer(node->getSceneNodeFromUID(k_car_body_node), 151);
    data[20] = (void*)SceneNodeManager::getInstance()->findOrCreatePool(k_p_smoke_01, gNumPooledSmoke, 0);
    return result;
}

// Places the scene node after a physics step, as Car::stepPhysic does for four wheels. The bike leans
// into turns; the lean is also passed to the rider.
void Moto::stepPhysic()
{
    sceneNode->getAbsoluteTransformation().rotateVect(transformedCentre, wheelCentre);
    Vector3 position(body->m_position.x * 100.0f, body->m_position.y * 100.0f,
        (wheels[0].wheelPosition.Z + wheels[1].wheelPosition.Z) / (float)wheelCount - transformedCentre.Z);
    Vector3 forward = wheels[0].wheelPosition - wheels[1].wheelPosition;
    Vector3 right = forward;
    right.rotateXYBy(-90.0, Vector3(0.0f, 0.0f, 0.0f));
    forward.normalize();
    right.normalize();
    Vector3 normal(
        -forward.Y * right.Z + forward.Z * right.Y,
        -forward.Z * right.X + right.Z * forward.X,
        right.Y * -forward.X + forward.Y * right.X);
    normal.normalize();
    if (__builtin_fabsf(forward.Z) > 0.95f) {
        wheels[0].skidding = false;
        wheels[1].skidding = false;
        resetDistance = 1000.0f;
    }
    Vector3 flatForward(forward);
    Vector3 flatRight(right);
    flatForward.Z = 0.0f;
    flatRight.Z = 0.0f;
    flatForward.normalize();
    flatRight.normalize();
    float forwardAngle = acosf(glitch::core::clamp(flatForward.dotProduct(forward), -1.0f, 1.0f));
    forwardAngle = glitch::core::clamp(forwardAngle, -0.9f, 0.9f);
    const Vector3 motion = velocity;
    const float speedSQ = motion.getLengthSQ();
    if (speedSQ == 0.0f || (brakeForce < 0.0f && !riderAccelerating) || unknown450) {
        leanAngle = 0.0f;
    } else {
        const float sideways = motion.dotProduct(flatRight);
        float direction;
        float slip = 0.0f;
        if (speedSQ > 0.01f)
            slip = sideways * sideways / speedSQ;
        const float ratio = speed / maxSpeed;
        if (sideways >= 0.0f)
            direction = -1.0f;
        else
            direction = 1.0f;
        const float drift = direction * slip * 1.5f;
        const float target = glitch::core::clamp(
            (turnLeft ? 1.0f : -1.0f) * (1.0f - slip) * 2.0f * m_x420 * ratio, -1.25f, 1.25f);
        leanAngle = glitch::core::clamp(
            leanAngle + (drift + target - leanAngle) / 0.75f * m_x41c, -1.15f, 1.15f);
    }
    if (driver && !unknown450)
        driver->lean(glitch::core::clamp(leanAngle * 4.0f, -1.0f, 1.0f), driver->leanSpeed);
    if (Vector3(0.0f, 0.0f, 1.0f).dotProduct(forward) < 0.0f)
        forwardAngle = -forwardAngle;
    glitch::core::quaternion yaw;
    glitch::core::quaternion pitch;
    glitch::core::quaternion roll;
    yaw.fromAngleAxis(rotationZ * glitch::core::DEGTORAD, Vector3(0.0f, 0.0f, 1.0f));
    pitch.fromAngleAxis(forwardAngle, Vector3(1.0f, 0.0f, 0.0f));
    roll.fromAngleAxis(leanAngle, Vector3(0.0f, 1.0f, 0.0f));
    sceneNode->setRotation(yaw * pitch * roll);
    sceneNode->setPosition(position);
    sceneNode->setAutomaticCulling(0);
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

static inline Vector3 upVector(const glitch::core::matrix4& matrix)
{
    return Vector3(matrix[8], matrix[9], matrix[10]);
}

static inline Vector3 crossProduct(const Vector3& forward, const Vector3& right)
{
    return Vector3(-forward.Y * right.Z + forward.Z * right.Y,
        -forward.Z * right.X + right.Z * forward.X,
        right.Y * -forward.X + forward.Y * right.X);
}

// One frame of the bike: load transfer moves the two suspension offsets, their difference pitches the
// body, and the shadow is laid on the ground heights under the wheels. Adapted from West Coast Hustle's
// Vehicle::step for two wheels.
void Moto::step()
{
    if (!isEnabled())
        return;
    turnAmount = 0.0f;
    if (driver && driver->isCurrentPlayer())
        UpdateCarTireTrails(1, 192);
    flags &= ~15u;
    previousVelocity = velocity;
    velocity = Vector3(body->m_linearVelocity.x, body->m_linearVelocity.y, velocity.Z);
    rotationZ = body->m_angle * -glitch::core::RADTODEG;
    _setYaw(rotationZ * glitch::core::DEGTORAD);

    const float m = mass;
    const float weight = m * 140.0f * 9.8f;
    const float damping = m * (velocity - previousVelocity).dotProduct(basisY) * 50.0f;
    const float stiffness = suspensionDown + suspensionUp;
    const float rearLoad = (weight + damping) * 0.5f * (1.0f / 280.0f) / -9.8f + wheels[1].load;
    const float rear = stiffness * rearLoad / m / 3.0f;
    const float frontLoad = (weight - damping) * 0.5f * (1.0f / 280.0f) / -9.8f + wheels[0].load;
    wheels[0].suspension += frontLoad * stiffness / m / 3.0f * 50.0f;
    wheels[1].suspension += rear * 50.0f;
    wheels[0].suspension = glitch::core::clamp(wheels[0].suspension, -suspensionDown, suspensionUp);
    wheels[1].suspension = glitch::core::clamp(wheels[1].suspension, -suspensionDown, suspensionUp);

    Vector3 forward = (wheels[0].wheelPosition + upVector(sceneNode->getAbsoluteTransformation()) * wheels[0].suspension)
        - (wheels[1].wheelPosition + upVector(sceneNode->getAbsoluteTransformation()) * wheels[1].suspension);
    Vector3 side = forward;
    side.rotateXYBy(-90.0, Vector3(0.0f, 0.0f, 0.0f));
    forward.normalize();
    side.normalize();
    Vector3 flatForward = wheels[0].wheelPosition - wheels[1].wheelPosition;
    Vector3 flatSide = flatForward;
    flatSide.rotateXYBy(-90.0, Vector3(0.0f, 0.0f, 0.0f));
    flatForward.normalize();
    flatSide.normalize();
    Vector3 normal = crossProduct(flatForward, flatSide);
    normal.normalize();
    pitchAngle = glitch::core::clamp(
        -acosf(glitch::core::clamp(forward.dotProduct(flatForward), -1.0f, 1.0f)), -0.9f, 0.9f);
    if (forward.dotProduct(normal) < 0.0f)
        pitchAngle = -pitchAngle;

    if (!isDead()) {
        bodyNode->setPosition(Vector3(0.0f, 0.0f, (wheels[0].suspension + wheels[1].suspension) * 0.5f));
        bodyNode->setRotation(glitch::core::quaternion(Vector3(-pitchAngle, 0.0f, 0.0f)));
    } else {
        bodyNode->setPosition(Vector3(0.0f, 0.0f, 0.0f));
        bodyNode->setRotation(glitch::core::quaternion(0.0f, 0.0f, 0.0f));
    }
    wheels[0].node->setPosition(wheels[0].position + Vector3(0.0f, 0.0f, wheelSpacing + wheels[0].height));
    wheels[1].node->setPosition(wheels[1].position + Vector3(0.0f, 0.0f, wheelSpacing + wheels[1].height));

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

    const Vector3 frontGround(-wheels[0].wheelPosition.X, -wheels[0].wheelPosition.Y, -wheels[0].groundHeight);
    Vector3 rearGround = wheels[1].wheelPosition;
    rearGround.Z = wheels[1].groundHeight;
    flatForward = frontGround + rearGround;
    flatSide = flatForward;
    flatSide.rotateXYBy(-90.0, Vector3(0.0f, 0.0f, 0.0f));
    flatForward.normalize();
    flatSide.normalize();
    normal = crossProduct(flatForward, flatSide);
    normal.normalize();
    glitch::core::matrix4 orientation;
    orientation[0] = flatSide.X;
    orientation[1] = flatSide.Y;
    orientation[2] = flatSide.Z;
    orientation[4] = flatForward.X;
    orientation[5] = flatForward.Y;
    orientation[6] = flatForward.Z;
    orientation[8] = normal.X;
    orientation[9] = normal.Y;
    orientation[10] = normal.Z;
    enabledSceneNode->setRotation(glitch::core::quaternion(orientation));
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].groundHeight = 0.0f;
    accelerationAmount = 0.0f;
}

Moto::Moto()
{
    m_x41c = 0.0f;
    m_x420 = 0.0f;
    m_x428 = 0.0f;
    m_x42c = 0.0f;
    m_x434 = 0.0f;
    m_x438 = 0.0f;
    m_x444 = 0.0f;
    m_x448 = 0.5f;
    m_x44c = 0.6f;
    unknown450 = false;
    wheelPool = -1;
    riderAccelerating = false;
    joint = 0;
    hasWheelsFlag = false;
    wheelCount = 2;
    wheels = new (CustomAlloc(wheelCount * sizeof(WheelInfo),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Moto.cpp", 62, 2)) WheelInfo[wheelCount];
    for (int i = 0; i < wheelCount; i++)
        wheels[i].reset();
}

// Turns both wheel nodes by the distance their contact points covered. During a burnout only the
// back wheel spins and the front wheel keeps the steering rotation. A wheel turns with the speed of
// the body at its contact point, reversed unless the control mode is 3.
void Moto::spinWheels(float dt)
{
    distanceSQ += velocity.getLengthSQ();
    accelerationSQ += velocity.getLengthSQ() - previousVelocity.getLengthSQ();

    Vector3 euler;
    wheels[1].node->getRotation().toEulerDegree(euler);
    euler *= glitch::core::DEGTORAD;
    if (unknown450)
        wheels[1].node->setRotation(glitch::core::quaternion(euler + Vector3(dt * 50.0f, 0.0f, 0.0f)));
    else
        wheels[1].node->setRotation(glitch::core::quaternion(euler + Vector3(
            (controlMode != 3 ? -1.0f : 1.0f)
                * body->GetLinearVelocityFromWorldPoint(b2Vec2(wheels[1].wheelPosition.X / 100.0f, wheels[1].wheelPosition.Y / 100.0f)).Length()
                / 25.0f * dt / 16.666666f,
            0.0f, 0.0f)));
    spinAngle += (controlMode != 3 ? -1.0f : 1.0f)
        * body->GetLinearVelocityFromWorldPoint(b2Vec2(wheels[0].wheelPosition.X / 100.0f, wheels[0].wheelPosition.Y / 100.0f)).Length()
        / 25.0f * dt / 16.666666f;

    glitch::core::quaternion steering;
    glitch::core::quaternion spin;
    steering.fromAngleAxis(-steeringAngle, Vector3(0.0f, 0.0f, 1.0f));
    spin.fromAngleAxis(spinAngle, Vector3(1.0f, 0.0f, 0.0f));
    if (unknown450)
        wheels[0].node->setRotation(steering);
    else if (velocity.getLengthSQ() > 0.0f || getDriver() == Player::s_player)
        wheels[0].node->setRotation(steering * spin);
    else
        wheels[0].node->setRotation(spin);
}

void Moto::UpdateCarSounds()
{
    carSoundParameters->mode = carSoundMode;
    const int mode = carSoundMode;

    if (mode == 1) {
        if (unknown450) {
            carSoundParameters->rpm = idleSoundRpm;
            previousSoundLoad = 1;
        } else {
            carSoundParameters->rpm =
                static_cast<int>((enginePitchSpeed / soundMaximumSpeed) * soundRpmRange) + soundMinimumRpm;
        }
        carSoundParameters->trigger = carSoundTrigger;
        if (gear != -1) {
            carSoundParameters->gear = gear;
        } else {
            carSoundParameters->gear = 1;
            carSoundParameters->rpm = previousSoundRpm;
        }

        if (soundLoadCountdown || unknown450) {
            carSoundParameters->load = previousSoundLoad;
        } else {
            if (previousSoundGear != static_cast<float>(gear) || !(flags & 1u) ||
                carSoundParameters->rpm == 0 || carSoundTrigger)
                carSoundParameters->load = 0;
            else if (flags & 1u)
                carSoundParameters->load = mode;
            else
                carSoundParameters->load = previousSoundLoad;
            if (previousSoundLoad != carSoundParameters->load)
                soundLoadCountdown = soundLoadDuration;
        }
        if (gear == -1)
            carSoundParameters->load = 0;
        if (--soundLoadCountdown < 0)
            soundLoadCountdown = 0;

        carSoundParameters->scale = 1.0f;
        carSoundParameters->rpmCopyB = carSoundParameters->rpm;
        carSoundParameters->rpmCopyA = carSoundParameters->rpm;
        carSounds->Update(carSoundParameters);
        previousSoundGear = static_cast<float>(gear);
        previousSoundRpm = carSoundParameters->rpm;
        previousSoundLoad = carSoundParameters->load;
        if (carSoundTrigger)
            carSoundTrigger = false;
    } else if (mode == 2) {
        carSounds->Update(carSoundParameters);
        carSoundMode = 0;
    }
}

void Moto::ResetBodyPosition()
{
    if (!isEnabled())
        return;
    glitch::core::vector3df rotation;
    GetRotation().toEulerDegree(rotation);
    body->SetXForm(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f),
        rotation.Z * -0.017453292f);
    resetPreviousPos();
    if (wheels[0].node) {
        wheels[0].position = glitch::core::vector3df(wheels[0].node->getPosition());
        wheels[0].position.Z = 0.0f;
        wheels[1].position = glitch::core::vector3df(wheels[1].node->getPosition());
        wheels[1].position.Z = 0.0f;
        wheelCentre = (wheels[0].position + wheels[1].position) / static_cast<float>(wheelCount);
    }
    resetDistance = 1000.0f;
}

bool Moto::s_motoTutorial = false;

// Impact sound ids. The section names only place each table on its own, for the verifier.
const int Moto::s_motoImpactSounds[3] __attribute__((section(".rodata._ZN4Moto18s_motoImpactSoundsE"))) = { 270, 271, 272 };
