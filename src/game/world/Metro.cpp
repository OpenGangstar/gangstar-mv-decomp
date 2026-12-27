// Metro.cpp: one source for the retail translation unit Metro.cpp (STT_FILE #12582),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the former per-function
// units (MetroClean.cpp, MetroConstructors.cpp, MetroDestructor.cpp, MetroLevelObject.cpp,
// MetroManagerConstructors.cpp, MetroManagerDestructors.cpp, MetroPathLifecycle.cpp,
// MetroUpdatePostPhysics.cpp, MetroTurnToward.cpp, MetroTurnTowardSpeed.cpp,
// Data::MetroPath::finalize from DataPropMetroPathFinalize.cpp, Metro::getBody from
// WorldMiscAccessors.cpp, and MetroManager::getInstance and Data::MetroPath's destructor
// from the misc-2 pool worker). Reconstructed from Miami retail assembly; functions appear in
// retail address order. Unmatched functions of the TU are only declared.
//
// MetroPath's copy constructor is a retail WEAK (COMDAT) function. This unit emits it through
// __attribute__((used)) and lists it in kept_weak (got-tools v3.7.6, item E).
//
// vector3d follows WCH core/Vector3.h (altered Irrlicht 1.4.2 excerpt with the fork's
// crossProduct); quaternion::set follows Irrlicht 1.4.2 quaternion.h (altered excerpt).
// Irrlicht zlib notice: Copyright (C) 2002-2008 Nikolaus Gebhardt, provided 'as-is',
// altered versions marked as such, notice retained.
//
// Partial Miami ABI views. Metro derives from the 44-byte LevelObject (scene node +16,
// physics attributes +24); Metro holds the Box2D body +44, path endpoints +84/+96 and the
// rolling sound's handle +108. The destructor is Metro's key function,
// so this file emits its vtable.

extern "C" float atan2f(float, float);
extern "C" double sin(double);
extern "C" double cos(double);
extern "C" void* memmove(void* destination, const void* source, unsigned int count);
extern "C" unsigned int strlen(const char* text);

void CustomFree(void* pointer, int hint);
void* CustomAlloc(unsigned int size);
void* CustomAlloc(unsigned int size, const char* file, int line, int category);

inline void* operator new(unsigned int size, const char* file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

inline void* operator new[](unsigned int size, const char* file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

#define METRO_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Metro.cpp"

namespace glitch {
namespace core {
const float DEGTORAD = 3.1415926535897932384626433832795f / 180.0f;

template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T> operator-(const vector3d<T>& other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    bool operator==(const vector3d<T>& other) const { return X == other.X && Y == other.Y && Z == other.Z; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    vector3d<T> crossProduct(const vector3d<T>& other) const
    {
        return vector3d<T>(-other.Y * Z + other.Z * Y,
                           -other.Z * X + Z * other.X,
                           Y * -other.X + other.Y * X);
    }
    T dotProduct(const vector3d<T>& other) const
    {
        return X * other.X + Y * other.Y + Z * other.Z;
    }
    vector3d<T>& normalize();
};
typedef vector3d<float> vector3df;

template<class T> struct line3d {
    line3d(const vector3d<T>& s, const vector3d<T>& e) : start(s), end(e) {}
    vector3d<T> start;
    vector3d<T> end;
};

template<class T> struct aabbox3d {
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion& operator=(const quaternion& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    void set(float x, float y, float z)
    {
        double angle;

        angle = x * 0.5;
        const double sr = sin(angle);
        const double cr = cos(angle);

        angle = y * 0.5;
        const double sp = sin(angle);
        const double cp = cos(angle);

        angle = z * 0.5;
        const double sy = sin(angle);
        const double cy = cos(angle);

        const double cpcy = cp * cy;
        const double spcy = sp * cy;
        const double cpsy = cp * sy;
        const double spsy = sp * sy;

        X = (float)(sr * cpcy - cr * spsy);
        Y = (float)(cr * spcy + sr * cpsy);
        Z = (float)(cr * cpsy - sr * spcy);
        W = (float)(cr * cpcy + sr * spsy);

        normalize();
    }
    quaternion& normalize();
    quaternion& fromAngleAxis(float angle, const vector3df& axis);
    quaternion operator*(const quaternion& other) const;
    void toEulerDegree(vector3df& euler) const;

    float X;
    float Y;
    float Z;
    float W;
};
} // namespace core
namespace collada {
class CColladaFactory;
} // namespace collada
namespace scene {
class ISceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual const core::aabbox3d<float>& getBoundingBox() const;     // +48
    virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37();
    virtual const core::quaternion& getRotation();                   // +152
    virtual void setRotation(const core::quaternion& rotation);      // +156
    virtual void slot40();
    virtual void setPosition(const core::vector3d<float>& position); // +164
    virtual void slot42(); virtual void slot43(); virtual void slot44(); virtual void slot45();
    virtual void updateAbsolutePosition(bool recursive);             // +184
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

namespace glitch {
namespace video {
class IVideoDriver;
class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : b(blue), g(green), r(red), a(alpha) {}

    unsigned char b, g, r, a;
};
} // namespace video
} // namespace glitch

bool g_useMetro = true;
bool g_showPath;

class GS3DStuff {
public:
    static void draw3DLineBuffered(const glitch::core::vector3df& from, const glitch::core::vector3df& to,
                                   glitch::video::SColor color);
};

class Path {
public:
    bool getWaypoint(int index, glitch::core::vector3df& position) const;
    int getSize() const { return waypointsEnd - waypointsBegin; }

private:
    unsigned char unknown0[104];
    glitch::core::vector3df* waypointsBegin; // +104
    glitch::core::vector3df* waypointsEnd;   // +108
};

template<class T> class GameAllocator {
public:
    T* allocate(unsigned int count, unsigned int& allocated)
    {
        T* result = static_cast<T*>(CustomAlloc(count * sizeof(T)));
        allocated = count;
        return result;
    }
    void deallocate(T* pointer, unsigned int) { CustomFree(pointer, 0); }
};

// STLport 5.1 string and vector excerpts.
namespace stlp_priv {
template<class C, class A> class _String_base {
public:
    void _M_allocate_block(unsigned int size);

    union {
        C* start;
        C staticBuffer[16];
    } buffer;         // +0
    C* finish;        // +16
    C* endOfStorage;  // +20
};
} // namespace stlp_priv

namespace std {
template<class T> struct char_traits {};

template<class C, class Tr, class A> class basic_string : public stlp_priv::_String_base<C, A> {
    typedef stlp_priv::_String_base<C, A> Base;
    using Base::buffer;
    using Base::finish;
    using Base::endOfStorage;

public:
    basic_string()
    {
        finish = buffer.staticBuffer;
        endOfStorage = buffer.staticBuffer + 16;
        this->_M_allocate_block(16);
        *finish = C();
    }
    basic_string(const basic_string& other)
    {
        endOfStorage = buffer.staticBuffer + 16;
        finish = buffer.staticBuffer;
        _M_range_initialize(other.begin(), other.finish);
    }

    ~basic_string()
    {
        if (endOfStorage != buffer.staticBuffer + 16 && buffer.start != 0)
            CustomFree(buffer.start, 0);
    }

    const C* begin() const
    {
        return endOfStorage == buffer.staticBuffer + 16 ? buffer.staticBuffer : buffer.start;
    }

    const C* c_str() const { return begin(); }
    basic_string& operator=(const C* text) { return _M_assign(text, text + strlen(text)); }

    basic_string& _M_assign(const C* first, const C* last);
    void _M_range_initialize(const C* first, const C* last);
};

struct __true_type {};

template<class T> inline const T& (max)(const T& a, const T& b) { return a < b ? b : a; }

template<class T> inline T* __ucopy_trivial(const T* first, const T* last, T* result)
{
    const unsigned int count = reinterpret_cast<const char*>(last) - reinterpret_cast<const char*>(first);
    return count == 0 ? result
        : reinterpret_cast<T*>(static_cast<char*>(memmove(result, first, count)) + count);
}

// The vector destructor is inline only for the int vector of a path; the path vector's
// destructor is emitted elsewhere and called out of line.
template<class T, class A> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    vector(const vector& other);
    ~vector();

    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int n) { return start[n]; }
    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            _M_insert_overflow(finish, value, __true_type(), 1, true);
        }
    }
    void _M_insert_overflow(T* position, const T& value, const __true_type&, unsigned int fillLength,
                            bool atEnd);

    T* start;
    T* finish;
    T* endOfStorage;
};

template<> inline vector<int, GameAllocator<int> >::~vector()
{
    if (start)
        CustomFree(start, 0);
}

// Growth of a vector of trivial elements. It is not inline, so GCC still sees a call when it
// estimates the branch probabilities of push_back and moves the growth path out of line.
template<class T, class A>
void vector<T, A>::_M_insert_overflow(T* position, const T& value, const __true_type&,
                                      unsigned int fillLength, bool atEnd)
{
    const unsigned int oldSize = size();
    unsigned int length = oldSize + (max)(oldSize, fillLength);
    T* newStart = A().allocate(length, length);
    T* newFinish = __ucopy_trivial(start, position, newStart);
    for (unsigned int n = fillLength; n > 0; --n, ++newFinish)
        *newFinish = value;
    if (!atEnd)
        newFinish = __ucopy_trivial(position, finish, newFinish);
    A().deallocate(start, endOfStorage - start);
    start = newStart;
    finish = newFinish;
    endOfStorage = newStart + length;
}
} // namespace std

class LevelObject;

namespace CollisionHelpers {
glitch::core::vector3df getClosestPoint(const glitch::core::line3d<float>& line,
                                        const glitch::core::vector3df& point);
}

// The Box2D views are altered excerpts of Box2D 2.0 (zlib licence, Erin Catto), as in
// CoverObject.cpp.
struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void SetZero() { x = 0.0f; y = 0.0f; }
    void Set(float x_, float y_) { x = x_; y = y_; }
    void operator*=(float a)
    {
        x *= a;
        y *= a;
    }
    float Normalize();
    float LengthSquared() const { return x * x + y * y; }
    float x, y;
};

struct b2MassData {
    float mass;
    b2Vec2 center;
    float I;
};

struct b2BodyDef {
    b2BodyDef()
    {
        massData.center.SetZero();
        massData.mass = 0.0f;
        massData.I = 0.0f;
        userData = 0;
        position.Set(0.0f, 0.0f);
        angle = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        isSleeping = false;
        fixedRotation = false;
        isBullet = false;
    }
    b2MassData massData;
    void* userData;         // +16
    b2Vec2 position;
    float angle;
    float linearDamping;
    float angularDamping;
    bool allowSleep;        // +40
    bool isSleeping;
    bool fixedRotation;
    bool isBullet;
};

struct b2FilterData {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

enum b2ShapeType {
    e_unknownShape = -1,
    e_circleShape,
    e_polygonShape,
    e_forceWordSize = 0x7fffffff // the ARM EABI toolchain uses short enums
};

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
    virtual void keyFunction();   // placeholder, defined elsewhere
    b2ShapeType type;      // +4
    void* userData;        // +8
    float friction;        // +12
    float restitution;     // +16
    float density;         // +20
    bool isSensor;         // +24
    b2FilterData filter;   // +26
};

struct b2CircleDef : public b2ShapeDef {
    b2CircleDef()
    {
        type = e_circleShape;
        localPosition.SetZero();
        radius = 1.0f;
    }
    virtual void keyFunction();   // placeholder, defined elsewhere
    b2Vec2 localPosition;  // +32
    float radius;          // +40
};

struct b2PolygonDef : public b2ShapeDef {
    b2PolygonDef()
    {
        type = e_polygonShape;
        vertexCount = 0;
    }
    virtual void keyFunction();   // placeholder, defined elsewhere
    b2Vec2 vertices[4];    // +32
    int vertexCount;       // +64
};

class Box2DUserInfo {
public:
    Box2DUserInfo(LevelObject* owner, float, float, float, float, bool, void*, float, float);

private:
    int unknown0[9];
};

class b2Body {
public:
    const b2Vec2& GetPosition() const { return position; }
    void SetXForm(const b2Vec2& position, float angle);
    void* CreateShape(b2ShapeDef* def);
    void SetUserData(Box2DUserInfo* data) { userData = data; }
    void SetMassFromShapes();
    void SetMass(const b2MassData* data);
    b2Vec2 GetLinearVelocity() const { return linearVelocity; }

    int unknown0;
    b2Vec2 position;          // +4
    unsigned char unknown12[44];
    float angle;              // +56
    int unknown60;
    b2Vec2 linearVelocity;    // +64
    float angularVelocity;    // +72
    unsigned char unknown76[68];
    Box2DUserInfo* userData;  // +144
};

class b2World {
public:
    b2Body* CreateBody(const b2BodyDef* def);
    void DestroyBody(b2Body* body);
};

class PhysicAttributes {
public:
    PhysicAttributes(int type, b2Body* body, bool simulated);
    ~PhysicAttributes();
    void SetIsOnGround(int index, bool onGround);

    static b2World* s_world;

private:
    int unknown0[22];
};

class SoundManager {
public:
    static SoundManager* getInstance();
    int playEx(int sound, const glitch::core::vector3df* position, bool loop, float volume,
               int channel, bool ambient, float pitch, void (*callback)());
    void stop(int sound, int handle, float fadeTime);
    void setSourcePos(int sound, int handle, const glitch::core::vector3df& position);

    char unknown0[636];
    bool forceAmbient; // +636
};

struct PhonePerf {
    bool unknown0[5];
    bool trainSounds; // +5
};

extern PhonePerf gPhonePerf;

class PlayerBase {
public:
    virtual void slot0();
};

class PlayerState {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual glitch::core::vector3df getPosition() const; // +92
};

class Player : public PlayerBase, public PlayerState {
public:
    static Player* s_player;
};

namespace Structs {
struct GameObjectBasic {};
struct Metro : GameObjectBasic {};
} // namespace Structs

typedef glitch::core::vector3df Vec3;
typedef void (*SceneNodeCleanup)(void*, glitch::scene::ISceneNode*, int, char*);

// The 52 virtual slots follow the retail vtable.
class LevelObject {
public:
    LevelObject();
    virtual void* grabSceneNode(int, void***);                        // 0
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);                           // 5
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;                         // 10
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vec3 getTargetingOffset() const;                          // 15
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();                                       // 20
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vec3 GetPosition() const;                                 // 23 (+0x5c)
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vec3 GetRight() const;                                    // 25
    virtual Vec3 GetFront() const;
    virtual void SetPosition(const Vec3&);
    virtual void SetRotation(const Vec3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);                                // 30
    virtual b2Body* getBody() const;
    virtual int getMaxHealth() const;                                 // 32 (+0x80)
    virtual int getHealth() const;                                    // 33 (+0x84)
    virtual bool isDead() const;
    virtual float getSpeed() const;                                   // 35
    virtual Vec3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual glitch::scene::ISceneNode* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);                                         // 40
    virtual void Stop();
    virtual void enable();                                            // 42 (+0xa8)
    virtual void disable();                                           // 43 (+0xac)
    virtual void init();
    virtual void clean();                                             // 45
    virtual int applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);                 // 50
    virtual void playSFX(int);

    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);

protected:
    int unknown4[3];
    glitch::scene::ISceneNode* sceneNode; // +16
    int unknown20;
    PhysicAttributes* physics;            // +24
    int unknown28[4];
};

class Metro : public LevelObject {
public:
    Metro();
    virtual ~Metro();

    void Load(const Structs::Metro& data);
    virtual void SetPosition(const glitch::core::vector3d<float>& position);
    virtual b2Body* getBody() const; // +124
    virtual void init();             // +176
    virtual void clean();
    virtual bool turnToward(glitch::core::vector3df target, float speed); // +208
    virtual bool turnToward(glitch::core::vector3df target);
    virtual void updatePostPhysics();
    virtual void setPathPos(const glitch::core::vector3d<float>& start,
                            const glitch::core::vector3d<float>& end);
    virtual void updateSoundPos();

private:
    // The constructor's float zero for +64..+104 stays apart from the pointer zero of
    // +44, so the five words before the path endpoints are floats.
    b2Body* body;                            // +44
    b2MassData massData;                     // +48
    float length;                            // +64
    float width;                             // +68
    glitch::core::vector3d<float> rotation;  // +72, Euler angles in degrees
    glitch::core::vector3d<float> pathStart; // +84
    glitch::core::vector3d<float> pathEnd;   // +96
    int soundHandle;                         // +108
};

class MetroManager {
public:
    // 64 bytes: the metro, three words, a GameAllocator string (+16), a GameAllocator int
    // vector (+40) and three words (+52..+60).
    class MetroPath {
    public:
        MetroPath() {}
        __attribute__((used)) MetroPath(const MetroPath& other);
        __attribute__((noinline)) ~MetroPath() {}
        void init();
        void updatePostPhysics();
        void updatePrePhysics();
        void updateVelocity(const unsigned int& from, const unsigned int& to);
        void callibrate();

        Metro* metro; // +0
        const Path* path; // +4
        int direction;    // +8, 1 or -1
        float speed;      // +12, centimetres per second
        std::basic_string<char, std::char_traits<char>, GameAllocator<char> > name; // +16
        std::vector<int, GameAllocator<int> > nodes; // +40
        int waitTime;     // +52
        int stopCounter;  // +56
        unsigned int waypoint; // +60
    };

    MetroManager();
    ~MetroManager();
    bool init();
    void updatePostPhysics();
    void updatePrePhysics();

    static MetroManager* getInstance();
    static MetroManager* m_instance;

private:
    std::vector<MetroPath, GameAllocator<MetroPath> > paths; // +0
    bool active;                                             // +12
};

namespace std {
template<> void vector<MetroManager::MetroPath, GameAllocator<MetroManager::MetroPath> >::push_back(
    const MetroManager::MetroPath& value);
} // namespace std

class IStreamBase {
public:
    virtual ~IStreamBase() {}
    virtual unsigned long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual unsigned long long read(unsigned char* destination, unsigned long long size) = 0;
};

class StreamReader {
public:
    template<class T> static void readAs(IStreamBase* stream, T* value);
    static bool readStringEx(IStreamBase* stream, char* text, unsigned long long length);
};

template<class T> inline void FromLittleEndian(T& value)
{
    int probe = 1;
    if (*reinterpret_cast<unsigned char*>(&probe) == 0) {
        unsigned char* first = reinterpret_cast<unsigned char*>(&value);
        unsigned char* last = first + sizeof(T) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

// The generated record reader (strct/MetroPath_pystruct_read.h) reads its counts through the
// stream and its integers through StreamReader.
#define METRO_PATH_READ_FILE \
    "..\\..\\..\\project_vs2008/..\\data\\build_data\\pydata/strct/MetroPath_pystruct_read.h"

#define READ_COUNT(stream, field)                                                   \
    stream->read(reinterpret_cast<unsigned char*>(&field), sizeof(field));          \
    FromLittleEndian(field)

#define READ_INT(stream, field)               \
    StreamReader::readAs(stream, &field);     \
    FromLittleEndian(field)

class FileSystemBase {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4();
    virtual void close(IStreamBase*& stream);        // +20
    virtual void slot6();
    virtual IStreamBase* open(const char* filename); // +28

    static FileSystemBase* s_fileSystemBase;
};

class GameObjectManager {
public:
    void* GetGameObjectByName(const char* name, bool respawnDead) const;
    void* CreateGameObjectFromMetatype(int metatype);

    static GameObjectManager* s_gom;
};

namespace Data {
class MetroPath {
public:
    MetroPath() : name(0), points(0) {}
    // Every member is inline, so the vtable is COMDAT here.
    virtual ~MetroPath()
    {
        if (name)
            delete[] name;
        if (points)
            delete[] points;
    }
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    unsigned int nameCount;  // +4
    char* name;              // +8
    int speed;               // +12, kilometres per hour
    unsigned int pointCount; // +16
    int* points;             // +20
    int unknown24;
};
} // namespace Data

inline b2Body* Metro::getBody() const
{
    return body;
}

inline void Metro::setPathPos(const glitch::core::vector3d<float>& start,
                              const glitch::core::vector3d<float>& end)
{
    pathStart = start;
    pathEnd = end;
}

MetroManager* MetroManager::m_instance;

MetroManager* MetroManager::getInstance()
{
    return m_instance;
}

MetroManager::MetroManager() : active(false)
{
    m_instance = this;
}

// Drives the train towards the next waypoint. It slows down near a stop and halts there for a
// quarter of the waiting time.
void MetroManager::MetroPath::updateVelocity(const unsigned int& from, const unsigned int& to)
{
    glitch::core::vector3df fromPoint;
    glitch::core::vector3df toPoint;
    path->getWaypoint(from, fromPoint);
    path->getWaypoint(to, toPoint);
    b2Vec2 direction(toPoint.X - fromPoint.X, toPoint.Y - fromPoint.Y);
    direction.Normalize();

    float velocity = speed;
    bool nearStop = false;
    glitch::core::vector3df stopPoint;
    for (unsigned int i = 0; i < nodes.size(); ++i) {
        if (nodes[i] == to) {
            stopPoint = toPoint;
            nearStop = true;
            break;
        }
        if (nodes[i] == from) {
            stopPoint = fromPoint;
            nearStop = true;
            break;
        }
    }

    if (nearStop) {
        float factor = (stopPoint - metro->GetPosition()).getLengthSQ() / 4000000.0f;
        if (factor > 1.0f)
            factor = 1.0f;
        if (factor < 0.1f) {
            factor = stopCounter < (waitTime >> 2) ? 0.0f : 0.5f;
            ++stopCounter;
        }
        velocity *= factor;
    } else {
        stopCounter = 0;
    }

    direction.x = velocity * 0.01f * direction.x;
    direction.y = velocity * 0.01f * direction.y;
    metro->getBody()->linearVelocity = direction;
    metro->getBody()->angularVelocity = 0.0f;
}

// Handles the train reaching the end of its segment: at an end of the path it turns round, at
// any other waypoint it moves on to the next segment.
void MetroManager::MetroPath::callibrate()
{
    glitch::core::vector3df closest;
    glitch::core::vector3df start;
    glitch::core::vector3df end;
    glitch::core::vector3df last;
    glitch::core::vector3df first;
    path->getWaypoint(waypoint, start);
    path->getWaypoint(waypoint + direction, end);
    glitch::core::line3d<float> segment(start, end);
    closest = CollisionHelpers::getClosestPoint(segment, metro->GetPosition());
    path->getWaypoint(0, first);
    path->getWaypoint(path->getSize() - 1, last);

    if (closest == end) {
        unsigned int next = waypoint + direction;
        const unsigned int lastIndex = path->getSize() - 1;
        if ((next == lastIndex && closest == last) || (next == 0 && closest == first)) {
            waypoint = next;
            direction = -direction;
            metro->SetPosition(end);
            path->getWaypoint(waypoint + direction, end);
            metro->turnToward(end);
            if (metro->getBody())
                updateVelocity(waypoint, waypoint + direction);
            return;
        }
    }
    if (closest == end) {
        unsigned int from = waypoint + direction;
        waypoint = from;
        unsigned int to = direction + from;
        path->getWaypoint(from, start);
        path->getWaypoint(to, end);
        metro->SetPosition(start);
        metro->turnToward(end);
        if (metro->getBody())
            updateVelocity(from, to);
    }
}

// Projects the train back onto its segment after the physics step.
void MetroManager::MetroPath::updatePostPhysics()
{
    if (metro && metro->getBody()) {
        glitch::core::vector3df from;
        glitch::core::vector3df to;
        glitch::core::vector3df closest;
        unsigned int current = waypoint;
        unsigned int next = waypoint + direction;
        path->getWaypoint(current, from);
        path->getWaypoint(next, to);
        const glitch::core::line3d<float> segment(from, to);
        closest = CollisionHelpers::getClosestPoint(segment, metro->GetPosition());
        if (closest == to)
            callibrate();
        else
            updateVelocity(current, next);
        metro->setPathPos(closest, closest);
        metro->updateSoundPos();
        metro->updatePostPhysics();
    }
}

void Metro::updatePostPhysics()
{
    LevelObject::Update(0);
    if (body) {
        glitch::core::vector3d<float> position(body->position.x * 100.0f,
                                               body->position.y * 100.0f, pathStart.Z);
        if (sceneNode) {
            sceneNode->setPosition(position);
            sceneNode->updateAbsolutePosition(false);
        }
    }
}

void MetroManager::updatePostPhysics()
{
    for (unsigned int i = 0; i < paths.size(); ++i)
        paths[i].updatePostPhysics();
}

// Keeps the train on its segment before the physics step.
void MetroManager::MetroPath::updatePrePhysics()
{
    if (metro && metro->getBody()) {
        glitch::core::vector3df from;
        glitch::core::vector3df to;
        glitch::core::vector3df closest;
        unsigned int current = waypoint;
        unsigned int next = waypoint + direction;
        path->getWaypoint(current, from);
        path->getWaypoint(next, to);
        const glitch::core::line3d<float> segment(from, to);
        closest = CollisionHelpers::getClosestPoint(segment, metro->GetPosition());
        if (closest == to)
            callibrate();
        updateVelocity(current, next);
    }
}

// Places the train on the first waypoint, projects it onto the first segment, starts it
// moving and turns it towards the next waypoint.
void MetroManager::MetroPath::init()
{
    glitch::core::vector3df first;
    path->getWaypoint(0, first);
    metro->SetPosition(first);
    direction = 1;
    waypoint = 0;
    if (metro->getBody()) {
        glitch::core::vector3df from;
        glitch::core::vector3df to;
        glitch::core::vector3df closest;
        path->getWaypoint(waypoint, from);
        path->getWaypoint(waypoint + direction, to);
        const glitch::core::line3d<float> segment(from, to);
        closest = CollisionHelpers::getClosestPoint(segment, metro->GetPosition());
        if (closest == to)
            callibrate();
        updateVelocity(waypoint, waypoint + direction);
        metro->setPathPos(closest, closest);
        path->getWaypoint(waypoint + direction, to);
        metro->turnToward(to);
    }
}

// Draws the paths when the "show path" tweak is on, then moves every train.
void MetroManager::updatePrePhysics()
{
    if (g_showPath) {
        for (unsigned int i = 0; i < paths.size(); ++i) {
            if (paths[i].path) {
                for (int j = 0; j < paths[i].path->getSize() - 1; ++j) {
                    glitch::core::vector3df from(0, 0, 0);
                    glitch::core::vector3df to(0, 0, 0);
                    paths[i].path->getWaypoint(j, from);
                    paths[i].path->getWaypoint(j + 1, to);
                    GS3DStuff::draw3DLineBuffered(from, to, glitch::video::SColor(0, 255, 0, 0));
                }
            }
        }
    }
    for (unsigned int i = 0; i < paths.size(); ++i)
        paths[i].updatePrePhysics();
}

MetroManager::~MetroManager()
{
    for (int i = 0; i < paths.size(); ++i) {
        MetroPath& path = paths[i];
        if (path.metro)
            delete path.metro;
        path.metro = 0;
    }
    m_instance = 0;
}

inline void Data::MetroPath::finalize()
{
    if (name) {
        delete[] name;
        name = 0;
        nameCount = 0;
    }
    if (points) {
        delete[] points;
        points = 0;
        pointCount = 0;
    }
}

inline void Data::MetroPath::read(IStreamBase* stream)
{
    READ_COUNT(stream, nameCount);
    if (name)
        delete[] name;
    name = static_cast<char*>(CustomAlloc(nameCount + 1, METRO_PATH_READ_FILE, 17, 2));
    StreamReader::readStringEx(stream, name, nameCount);
    name[nameCount] = 0;
    READ_INT(stream, speed);
    READ_COUNT(stream, pointCount);
    if (points)
        delete[] points;
    if (pointCount > 0 && pointCount < 0xffffffff) {
        points = new (METRO_PATH_READ_FILE, 33, 2) int[pointCount];
        for (unsigned int i = 0; i < pointCount; ++i) {
            READ_INT(stream, points[i]);
        }
    }
    READ_INT(stream, unknown24);
}

inline MetroManager::MetroPath::MetroPath(const MetroPath& other)
    : metro(other.metro), path(other.path), direction(other.direction),
      speed(other.speed), name(other.name), nodes(other.nodes),
      waitTime(other.waitTime), stopCounter(other.stopCounter), waypoint(other.waypoint)
{
}

// The train is heard while it moves and the player is within 4500 units.
inline bool isHeard(const b2Body* body, const glitch::core::vector3df& position)
{
    if (body->GetLinearVelocity().LengthSquared() > 10.0f) {
        glitch::core::vector3df playerPosition = Player::s_player->getPosition();
        if ((playerPosition - position).getLengthSQ() < 20250000.0f)
            return true;
    }
    return false;
}

// Keeps the rolling sound on the train while it is heard; otherwise fades it out over one second.
void Metro::updateSoundPos()
{
    b2Body* body = getBody();
    if (!gPhonePerf.trainSounds || !body)
        return;
    SoundManager* soundManager = SoundManager::getInstance();
    glitch::core::vector3df position = GetPosition();
    if (isHeard(body, position)) {
        const bool playing = soundHandle != -1;
        if (playing) {
            soundManager->setSourcePos(124, soundHandle, position);
        } else if (!playing) {
            soundManager->forceAmbient = true;
            int handle = soundManager->playEx(124, &position, true, 1.0f, 1000, true, 1.0f, 0);
            soundManager->forceAmbient = false;
            soundHandle = handle;
        }
    } else if (soundHandle != -1) {
        soundManager->stop(124, soundHandle, 1000.0f);
        soundHandle = -1;
    }
}

bool Metro::turnToward(glitch::core::vector3df target)
{
    glitch::core::vector3df direction = (target - GetPosition()).normalize();
    float angle = atan2f(-direction.X, direction.Y);
    body->SetXForm(body->GetPosition(), angle);

    glitch::core::quaternion yaw;
    glitch::core::quaternion pitch;
    glitch::core::quaternion rotation;
    yaw.fromAngleAxis(-angle, glitch::core::vector3df(0.0f, 0.0f, 1.0f));
    glitch::core::vector3df side = glitch::core::vector3df(0.0f, 0.0f, 1.0f).crossProduct(direction);
    side.normalize();
    glitch::core::vector3df flat(direction.X, direction.Y, 0.0f);
    flat.normalize();
    pitch.fromAngleAxis(atan2f(direction.Z, direction.dotProduct(flat)), side);
    rotation = pitch * yaw;
    sceneNode->setRotation(rotation);
    return false;
}

void Metro::Load(const Structs::Metro& data)
{
    LevelObject::Load(data, 0);
    grabSceneNode(0, 0);
}

// Frees the physics attributes and destroys the Box2D body with its user data.
void Metro::clean()
{
    if (physics) {
        delete physics;
        physics = 0;
    }
    if (body) {
        delete body->userData;
        PhysicAttributes::s_world->DestroyBody(body);
        body = 0;
    }
}

// Builds the train's body as a capsule: a box between two circles whose radius is half the
// width, all taken from the scene node's bounding box.
void Metro::init()
{
    b2BodyDef def;
    def.allowSleep = false;
    body = PhysicAttributes::s_world->CreateBody(&def);
    body->userData = 0;

    const glitch::core::aabbox3d<float> box = sceneNode->getBoundingBox();
    glitch::core::vector3df euler;
    GetRotation().toEulerDegree(euler);
    rotation = euler;
    const glitch::core::vector3df maxEdge = box.MaxEdge - GetPosition();
    const glitch::core::vector3df minEdge = box.MinEdge - GetPosition();
    length = maxEdge.Y - minEdge.Y;
    width = maxEdge.X - minEdge.X;
    const float radius = maxEdge.X / 100.0f;
    const float bottom = maxEdge.X / 100.0f + minEdge.Y / 100.0f;
    const float top = maxEdge.Y / 100.0f - radius;

    b2PolygonDef middle;
    middle.vertexCount = 4;
    middle.vertices[0].Set(-radius, bottom);
    middle.vertices[1].Set(radius, bottom);
    middle.vertices[2].Set(radius, top);
    middle.vertices[3].Set(-radius, top);
    middle.density = 1.0f;
    middle.filter.categoryBits = 8;

    b2CircleDef front;
    front.density = 1.0f;
    front.filter = middle.filter;
    front.radius = radius;
    front.localPosition.Set(0.0f, top);

    b2CircleDef back;
    back.density = 1.0f;
    back.filter = middle.filter;
    back.radius = radius;
    back.localPosition.Set(0.0f, bottom);

    body->CreateShape(&middle);
    body->CreateShape(&front);
    body->CreateShape(&back);
    body->SetXForm(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f),
                   rotation.Z * -glitch::core::DEGTORAD);
    body->SetMassFromShapes();

    const float boxWidth = radius * 2.0f;
    const float boxLength = radius * 2.0f + (top - bottom);
    massData.I = (boxWidth * radius * 2.0f + boxLength * boxLength) * 10000.0f / 12.0f;
    massData.center.SetZero();
    massData.mass = 10000.0f;
    body->SetMass(&massData);
    body->SetUserData(new (METRO_FILE, 153, 0)
        Box2DUserInfo(this, 0.0f, 0.0f, 0.0f, 0.0f, false, reinterpret_cast<void*>(-1), 0.0f, 0.0f));
    physics = new (METRO_FILE, 155, 1) PhysicAttributes(1, body, true);
    physics->SetIsOnGround(0, false);
}

void Metro::SetPosition(const glitch::core::vector3d<float>& position)
{
    LevelObject::SetPosition(position);
    if (body) {
        float x = GetPosition().X / 100.0f;
        float y = GetPosition().Y / 100.0f;
        body->SetXForm(b2Vec2(x, y), body->angle);
    }
}

Metro::~Metro()
{
    clean();
}

Metro::Metro()
    : body(0), length(0.0f), width(0.0f), soundHandle(-1)
{
}

bool Metro::turnToward(glitch::core::vector3df target, float speed)
{
    float sign = GetRight().dotProduct(target) > 0.0f ? 1.0f : -1.0f;
    sceneNode->setRotation(sceneNode->getRotation()
        * glitch::core::quaternion(0.0f, 0.0f, sign * speed * -glitch::core::DEGTORAD));
    return GetFront().dotProduct(target) < -0.99f;
}

// Reads the metro paths and creates one train for each of them.
bool MetroManager::init()
{
    if (active)
        return active;

    IStreamBase* stream = FileSystemBase::s_fileSystemBase->open("./MetroPath.pyarray");
    int count;
    READ_INT(stream, count);
    Data::MetroPath data;
    for (int i = 0; i < count; ++i) {
        MetroPath path;
        data.read(stream);
        path.name = data.name;
        path.path = static_cast<Path*>(
            GameObjectManager::s_gom->GetGameObjectByName(path.name.c_str(), false));
        path.speed = data.speed * (100000.0f / 3600.0f);
        path.waitTime = 300;
        path.stopCounter = 0;
        for (int j = 0; j < data.pointCount; ++j)
            path.nodes.push_back(data.points[j]);
        path.metro = static_cast<Metro*>(GameObjectManager::s_gom->CreateGameObjectFromMetatype(156));
        path.metro->init();
        path.init();
        paths.push_back(path);
    }
    FileSystemBase::s_fileSystemBase->close(stream);
    active = true;
    return true;
}
