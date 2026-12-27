// SpawnPoint.cpp: Miami translation unit (retail file symbol index 13113).
// Reconstructed from the Miami retail assembly. SpawnPoint::resetSpawnTime is
// adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/SpawnPoint.cpp:97 (see src/game/world/WCH-LICENSE.txt).
// The vector helpers follow WCH core/Vector3.h, an altered Irrlicht 1.4.2
// excerpt (Irrlicht zlib notice: Copyright (C) 2002-2008 Nikolaus Gebhardt,
// provided 'as-is', altered versions marked as such, notice retained).
// The class views are partial: only the fields and virtual slots that the
// matched functions use. The destructors are the only virtuals of SpawnPoint and
// SpawnZone, so both vtables are emitted here.

typedef unsigned int size_t;

extern "C" float sqrtf(float value);

extern "C" double sqrt(double value);

extern "C" long lrand48();
extern "C" void* memcpy(void* destination, const void* source, unsigned int size);
extern "C" void* memmove(void* destination, const void* source, unsigned int size);

extern "C" void* memset(void* destination, int value, unsigned int size);
extern "C" unsigned int strlen(const char* text);

void* CustomAlloc(unsigned int size);
void* CustomAlloc(unsigned int size, const char* file, int line, int hint);
void CustomFree(void* pointer, int hint);

inline void* operator new[](unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace glitch {
namespace core {
// Selects a constructor that leaves the value as it is.
enum NoInit { noInit };

template <class T> class vector3d {
public:
    explicit vector3d(NoInit) {}
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T> operator*(T scale) const { return vector3d<T>(X * scale, Y * scale, Z * scale); }
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T>& operator*=(T scale)
    {
        X *= scale;
        Y *= scale;
        Z *= scale;
        return *this;
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return (T)sqrt((double)(X * X + Y * Y + Z * Z)); }
    vector3d<T>& normalize();
    T dotProduct(const vector3d<T>& other) const { return X * other.X + Y * other.Y + Z * other.Z; }

    T X, Y, Z;
};

template <class T> class aabbox3d {
public:
    aabbox3d(T minX, T minY, T minZ, T maxX, T maxY, T maxZ)
        : MinEdge(minX, minY, minZ), MaxEdge(maxX, maxY, maxZ)
    {
    }
    aabbox3d(const vector3d<T>& minimum, const vector3d<T>& maximum) : MinEdge(minimum), MaxEdge(maximum) {}
    bool isPointInside(const vector3d<T>& p) const
    {
        bool inside = p.X >= MinEdge.X && p.X <= MaxEdge.X;
        inside &= p.Y >= MinEdge.Y && p.Y <= MaxEdge.Y;
        inside &= p.Z >= MinEdge.Z && p.Z <= MaxEdge.Z;
        return inside;
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

class quaternion {
public:
    explicit quaternion(NoInit) {}
    quaternion() : X(0), Y(0), Z(0), W(1.0f) {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion(const vector3d<float>& euler) { set(euler.X, euler.Y, euler.Z); }
    quaternion& operator=(const quaternion& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    quaternion& set(float x, float y, float z);
    void toEulerDegree(vector3d<float>& euler) const;
    vector3d<float> operator*(const vector3d<float>& v) const;

    float X, Y, Z, W;
};
} // namespace core

namespace os {
struct Randomizer {
    static int rand();
};
} // namespace os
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

typedef glitch::core::vector3d<float> vector3df;

namespace std {
struct __true_type {};
struct __false_type {};
struct random_access_iterator_tag {};

inline void* __ucopy_trivial(const void* first, const void* last, void* result)
{
    return last == first
        ? result
        : static_cast<char*>(memcpy(result, first, static_cast<const char*>(last) - static_cast<const char*>(first)))
            + (static_cast<const char*>(last) - static_cast<const char*>(first));
}

template <class T> class allocator {};

template <class RandomAccessIter> void random_shuffle(RandomAccessIter first, RandomAccessIter last);

template <class T, class A> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    // Library code; the static initializer takes its address.
    ~vector();
    T* begin() { return start; }
    T* end() { return finish; }
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
    void clear() { erase(begin(), end()); }
    unsigned int capacity() const { return endOfStorage - start; }
    void reserve(unsigned int count)
    {
        if (capacity() < count) {
            const unsigned int oldSize = size();
            T* storage;
            if (start) {
                storage = _M_allocate_and_copy(count, start, finish);
                _M_clear();
            } else {
                storage = allocate(count);
            }
            _M_set(storage, storage + oldSize, storage + count);
        }
    }
    static T* allocate(unsigned int count) { return static_cast<T*>(CustomAlloc(count * sizeof(T))); }
    T* _M_allocate_and_copy(unsigned int count, T* first, T* last)
    {
        T* result = allocate(count);
        __ucopy_trivial(first, last, result);
        return result;
    }
    void _M_clear() { CustomFree(start, 0); }
    void _M_set(T* newStart, T* newFinish, T* newEndOfStorage)
    {
        start = newStart;
        finish = newFinish;
        endOfStorage = newEndOfStorage;
    }
    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            _M_insert_overflow(finish, value, __true_type(), 1, true);
        }
    }
    void _M_insert_overflow(T* position, const T& value, const __true_type& trivial,
                            unsigned int count, bool atEnd);
    void resize(unsigned int count, const T& value = T())
    {
        if (count < size())
            erase(begin() + count, end());
        else
            insert(end(), count - size(), value);
    }
    void insert(T* position, unsigned int count, const T& value)
    {
        if (count != 0) {
            if ((unsigned int)(endOfStorage - finish) >= count)
                _M_fill_insert_aux(position, count, value, __false_type());
            else
                _M_insert_overflow(position, value, __true_type(), count, false);
        }
    }
    void _M_fill_insert_aux(T* position, unsigned int count, const T& value, const __false_type&);
    static T* copyTrivial(const T* first, const T* last, T* result)
    {
        const unsigned int size = (const char*)last - (const char*)first;
        return size != 0 ? (T*)((char*)memmove(result, first, size) + size) : result;
    }
    // STLport's range erase; clear() uses it for the whole vector, where the copy is empty.
    T* erase(T* first, T* last)
    {
        if (first != last)
            finish = copyTrivial(last, finish, first);
        return first;
    }
    T* erase(T* position)
    {
        if (position + 1 != finish) {
            unsigned int size = (char*)finish - (char*)(position + 1);
            if (size != 0)
                memmove(position, position + 1, size);
        }
        --finish;
        return position;
    }

private:
    bool _M_is_inside(const T& value) const { return &value >= start && &value < finish; }

    T* start;
    T* finish;
    T* endOfStorage;
};

// Only SpawnZone::Load reaches this, through resize, so GCC specialises it into a local
// IPA clone, as retail does.
template <class T, class A>
void vector<T, A>::_M_fill_insert_aux(T* position, unsigned int count, const T& value, const __false_type&)
{
    if (_M_is_inside(value)) {
        T copy = value;
        _M_fill_insert_aux(position, count, copy, __false_type());
        return;
    }
    const unsigned int elementsAfter = finish - position;
    T* oldFinish = finish;
    if (elementsAfter > count) {
        __ucopy_trivial(oldFinish - count, oldFinish, oldFinish);
        finish += count;
        const int bytes = (const char*)(oldFinish - count) - (const char*)position;
        if (bytes > 0)
            memmove((char*)oldFinish - bytes, position, bytes);
        for (T* last = position + count; position != last; ++position)
            *position = value;
    } else {
        T* newFinish = finish + (count - elementsAfter);
        T* slot = finish;
        for (int n = newFinish - slot; n > 0; --n, ++slot)
            *slot = value;
        finish = newFinish;
        __ucopy_trivial(position, oldFinish, finish);
        finish += elementsAfter;
        for (; position != oldFinish; ++position)
            *position = value;
    }
}
} // namespace std

template <class T> class GameAllocator {
public:
    void deallocate(T* pointer, unsigned int)
    {
        if (pointer)
            CustomFree(pointer, 0);
    }
};

// Stand-in for the STLport block allocation of a default-size string, which
// GCC specialised into an empty IPA clone in retail.
void stringAllocateDefaultBlock(void* base);

namespace stlp_priv {
template <class RandomAccessIter, class T>
RandomAccessIter __find(RandomAccessIter first, RandomAccessIter last, const T& value,
                        const std::random_access_iterator_tag&);

template <class C, class A> class _String_base {
public:
    _String_base()
    {
        finish = buffers.staticBuffer;
        endOfStorage = (C*)&finish;
        stringAllocateDefaultBlock(this);
        *finish = 0;
    }
    ~_String_base() { _M_deallocate_block(); }
    void _M_deallocate_block();

private:
    union {
        C* dynamicBuffer;
        C staticBuffer[16];
    } buffers;
    C* finish;       // +16
    C* endOfStorage; // +20
};
} // namespace stlp_priv

void stringAllocateDefaultBlock(void*)
{
}

namespace std {
template <class T> class char_traits;

template <class C, class Traits, class Allocator>
class basic_string : public stlp_priv::_String_base<C, Allocator> {
public:
    basic_string& operator=(const C* text) { return _M_assign(text, text + strlen(text)); }

private:
    basic_string& _M_assign(const C* first, const C* last);
};
} // namespace std

template <class It> class ReverseIterator {
public:
    explicit ReverseIterator(It it) : current(it) {}
    ReverseIterator& operator++()
    {
        --current;
        return *this;
    }

    It current;
};

template <class T> inline void destroyRange(ReverseIterator<T*> first, ReverseIterator<T*> last)
{
    for (; first.current != last.current; ++first) {
        T* p = first.current - 1;
        p->~T();
    }
}

template <class T> class GameVectorBase : private GameAllocator<T> {
public:
    unsigned int size() const { return finish - start; }

    GameVectorBase() : start(0), finish(0), endOfStorage(0) {}
    ~GameVectorBase()
    {
        if (start != 0)
            this->deallocate(start, endOfStorage - start);
    }

    T* start;
    T* finish;
    T* endOfStorage;
};

template <class T> class GameVector : public GameVectorBase<T> {
public:
    ~GameVector()
    {
        destroyRange(ReverseIterator<T*>(this->finish), ReverseIterator<T*>(this->start));
    }
};

class ISpawnSceneNode {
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
    virtual void setRotation(const glitch::core::quaternion& rotation); // +156
    virtual void slot40();
    virtual void setPosition(const vector3df& position);                // +164
};

struct SpawnPointInfo;

class PhysicAttributes {
public:
    void Init(unsigned short type, unsigned short flags, const vector3df& position);
    float GetHeight(const vector3df& position, float height, int layer, bool exact);
    static void FillPointsFromZone(int kind, const glitch::core::aabbox3d<float>& box,
                                   std::vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> >& points);

    static unsigned char** s_neighborsWrongWay;
};

class IObjectAnimator {
public:
    virtual void a0();
    virtual void a1();
    virtual void a2();
    virtual void a3();
    virtual void a4();
    virtual void a5();
    virtual void a6();
    virtual void a7();
    virtual void a8();
    virtual void a9();
    virtual void a10();
    virtual void a11();
    virtual void a12();
    virtual void a13();
    virtual void a14();
    virtual void a15();
    virtual void a16();
    virtual void a17();
    virtual void a18();
    virtual void a19();
    virtual void a20();
    virtual void a21();
    virtual void a22();
    virtual void a23();
    virtual void a24();
    virtual void a25();
    virtual void a26();
    virtual void a27();
    virtual void a28();
    virtual void a29();
    virtual void a30();
    virtual void a31();
    virtual void a32();
    virtual void a33();
    virtual void a34();
    virtual void a35();
    virtual void a36();
    virtual void a37();
    virtual void a38();
    virtual void a39();
    virtual void a40();
    virtual void a41();
    virtual void a42();
    virtual void a43();
    virtual void a44();
    virtual void a45();
    virtual void setEnabled(bool enabled);                         // +184
};

class LevelObject {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void release();                                        // +16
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
    virtual void activate();                                       // +68
    virtual void slot18();
    virtual void setType(int type);                                // +76
    virtual int getObjectType();                                   // +80
    virtual unsigned short getPhysicsType();                       // +84
    virtual unsigned short getPhysicsFlags();                      // +88
    virtual vector3df getPosition();                               // +92
    virtual const glitch::core::quaternion& getRotation();         // +96
    virtual void slot25();
    virtual vector3df getForward();                                // +104
    virtual void setPosition(const vector3df& position);           // +108
    virtual void slot28();
    virtual void setRotation(const glitch::core::quaternion& rotation); // +116
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual float getSpeed();                                      // +140
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual const glitch::core::aabbox3d<float>* getBoundingBox(); // +156
    virtual void slot40(); virtual void slot41(); virtual void slot42(); virtual void slot43();
    virtual void slot44();
    virtual void deactivate();                                     // +180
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
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual int isSpawnCounted();                                  // +268

    int GetMetatype();
    int getFrameActions() const;
    int getKind() const { return s_type[objectType]; }

    // Only the release of an old name is observed.
    void setName(const char* value)
    {
        delete[] name;
        name = 0;
        if (value) {
            name = new char[strlen(value) + 1];
            memcpy(name, value, strlen(value) + 1);
        }
    }

    static const signed char s_type[];

    unsigned short flags;           // +4
    unsigned char unknown6[6];
    LevelObject* next;              // +12
    IObjectAnimator* animator;      // +16
    unsigned char unknown20[4];
    PhysicAttributes* physics;      // +24
    char* name;                     // +28
    unsigned char unknown32[4];
    unsigned char objectType;       // +36
    unsigned char unknown37[283];
    bool placed;                    // +320
    unsigned char unknown321[303];
    ISpawnSceneNode* node;          // +624
    unsigned char unknown628[12];
    LevelObject* driver;            // +640
    unsigned char unknown644[768];
    unsigned int unknown1412;       // +1412

    bool hasFlags(unsigned int mask) const { return (unknown1412 & mask) == mask; }
};

class Vehicle;
class GameObjectManager {
public:
    void AddGameObjectOfType(int type);
    LevelObject* SpawnGameObject(int metatype);
    LevelObject* CreateGameObjectFromMetatype(int metatype);
    int GetMetatypeFromName(const char* name);
    void RemoveGameObjectOfType(int type);
    void Add(LevelObject* object, int list);
    static bool isCop(LevelObject* object);
    static bool isCop(int metatype);
    static bool isVehicle(const LevelObject* object);
    static bool isBoat(int metatype);
    static bool isHelicopter(int metatype);
    void spawnNPCInVehicle(Vehicle* vehicle, int metatype);
    LevelObject* GetFirst(int kind);

    unsigned char unknown0[1044];
    int* typeCounts; // +1044

    static GameObjectManager* s_gom;
};

class Vehicle : public LevelObject {
public:
    static float getSpawnInitialSpeed(int lanes);
    void setSpeed();
};

// The player's first base has its own vtable; the level object follows it.
class PlayerInterface {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16();
    virtual Vehicle* getVehicle(); // +68
};

class Player : public PlayerInterface, public LevelObject {
public:
    static Player* s_player;
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();

    int getLevel() const { return level; }

    int unknown0;
    int level; // +4
};

class ICameraSceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual const vector3df& getPosition() const; // +160
    virtual void slot41(); virtual void slot42(); virtual void slot43(); virtual void slot44();
    virtual void slot45(); virtual void slot46(); virtual void slot47(); virtual void slot48();
    virtual void slot49(); virtual void slot50(); virtual void slot51(); virtual void slot52();
    virtual void slot53(); virtual void slot54(); virtual void slot55(); virtual void slot56();
    virtual void slot57(); virtual void slot58(); virtual void slot59(); virtual void slot60();
    virtual void slot61(); virtual void slot62(); virtual void slot63(); virtual void slot64();
    virtual void slot65();
    virtual const vector3df& getTarget() const;   // +264
};

class CameraManager {
public:
    static CameraManager* getInstance();
    ICameraSceneNode* getCamera() const { return camera; }

    ICameraSceneNode* camera; // +0
};

// gSpawnInfos holds 16-byte records indexed by the zone type.
struct SpawnInfo {
    float minDistance;
    float maxDistance;
    const vector3df* innerCenter; // +8
    const vector3df* center;      // +12
};

class SpawnPoint;
class SpawnZone;

namespace Structs {
// The level record of a spawn point.
struct SpawnPoint {
    int unknown0;
    char* name; // +4
    int unknown8[4];
    char* sceneName; // +24
    char* nodeName; // +28
    int unknown32;
    int position[3]; // +36
    int rotation[3]; // +48
    int unknown60;
    int materialId; // +64
    int count; // +68
    int* values; // +72
    int type; // +76
    int triangleId; // +80
};

// A placed zone as exported.
struct SpawnZone : SpawnPoint {
    int unknown84;
    int unknown88;
    int boxMax[3];       // +92
    int boxMin[3];       // +104
};
}

typedef std::vector<SpawnZone*, GameAllocator<SpawnZone*> > SpawnZoneVector;

extern unsigned char* s_spawnMetatypes[256];
extern unsigned char s_metatypesCount[256];
extern bool gUseSpawn;
extern LevelObject* s_spawnPool[256];
extern SpawnInfo gSpawnInfos[7];
extern Vehicle* gChasedVehicle;
extern int gForceRespawnTime;
extern std::vector<SpawnPoint*, GameAllocator<SpawnPoint*> > gSpawnPoints;
extern std::vector<SpawnZone*, GameAllocator<SpawnZone*> > gSpawnZones;

bool Intersect(const vector3df& center, float radius, const glitch::core::aabbox3d<float>& box);

struct SpawnZoneOwner {
    char unknown0[44];
    unsigned char metatype; // +44
};

struct SpawnPointInfo {
    SpawnPointInfo()
        : surface(0), triangle(0), position(glitch::core::noInit), rotation(glitch::core::noInit) {
        memset(this, 0, sizeof(*this));
    }

    unsigned char surface;              // +0
    unsigned char laneCount;            // +1
    unsigned short triangle;            // +2
    short linkedId;                     // +4
    vector3df position;                 // +8
    glitch::core::quaternion rotation;  // +20
    SpawnZoneOwner* owner;              // +36
    void* link;                         // +40
};

typedef std::vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> > SpawnPointInfoList;
typedef std::vector<const SpawnPointInfo*, GameAllocator<const SpawnPointInfo*> > SpawnPointPointers;

// Library code: the instances are called, not emitted here.
namespace std {
template <> void SpawnPointInfoList::push_back(const SpawnPointInfo& value);
template <> void SpawnPointPointers::reserve(unsigned int count);
}

// A road-block record of a zone, also used as its linked spawn entry list.
struct RoadBlockInfo {
    ~RoadBlockInfo() {}

    unsigned short unknown0;
    unsigned short id;       // +2
    unsigned short linkedId; // +4
    unsigned char unknown6[34];
    RoadBlockInfo* link;     // +40
};

// The visible points of a zone; its growth path is a local IPA clone in retail.
class SpawnPointInfoVector : public GameVectorBase<const SpawnPointInfo*> {
public:
    void clear()
    {
        if (start != finish)
            finish = start;
    }
    void push_back(const SpawnPointInfo* const& value);
    void reserve(unsigned int count) { reinterpret_cast<SpawnPointPointers&>(*this).reserve(count); }
};

class SpawnPoint {
public:
    struct SpawnConstants {
        int kind; // +0
        int unknown4;
        int retryMin;
        int retryMax;
        int respawnMin;
        int respawnMax;
        int unknown24[4];
    };

    SpawnPoint();
    SpawnPoint(bool isZone);
    virtual ~SpawnPoint();

    const vector3df& GetInnerSpawnCenter() const;
    const vector3df& GetOutterSpawnCenter() const;
    static void IgnoreIgnoreSpawnRadius(float seconds);
    void Load(const Structs::SpawnPoint& data);
    void SetRotation(const vector3df& degrees)
    {
        rotation = glitch::core::quaternion(degrees * 0.017453292f);
    }
    void resetSpawnTime(int minimum, int maximum);
    void _initRoadBlock();
    void spawn();
    int _getCopMetatype(int level) const;
    bool hasCloseNeighbors(const LevelObject* object) const;
    static void add(SpawnPoint* point);
    static LevelObject* getSpawnObject(int metatype);
    static LevelObject* spawn(int metatype);
    static void releaseSpawnObject(LevelObject* object);
    static void UpdateSpawnCenters(unsigned int elapsed);
    static void ClearAllSpawnInstances();
    static void CreateAllSpawnInstances();

    static SpawnConstants s_carSpawnCst;
    static SpawnConstants s_boatSpawnCst;
    static SpawnConstants s_civSpawnCst;
    static SpawnConstants s_prisonerSpawnCst;
    static SpawnConstants s_parkedCarSpawnCst;
    static SpawnConstants s_roadBlockSpawnCst;

    static vector3df s_innerCenterCar;
    static vector3df s_innerCenterParkedCar;
    static vector3df s_innerCenterCiv;
    static vector3df s_outterCenterCar;
    static vector3df s_outterCenterParkedCar;
    static vector3df s_outterCenterCiv;
    static vector3df s_innerCenterBoat;
    static vector3df s_outterCenterBoat;
    static vector3df s_innerCenterRoadBlock;
    static vector3df s_outterCenterRoadBlock;
    static int s_roadblockCount;
    static unsigned char s_spawnedCops;
    static std::vector<SpawnPoint*, GameAllocator<SpawnPoint*> > s_spawnPoints;

    vector3df position;                 // +4
    glitch::core::quaternion rotation;  // +16
    unsigned short materialId;          // +32
    unsigned short triangleId;          // +34
    short spawnTime;                    // +36
    short unknown38;
    int kind;                           // +40
    unsigned char spawnGroup;           // +44
};

extern const SpawnPoint::SpawnConstants* s_metatypesSpawnCst[256];

class SpawnZone : public SpawnPoint {
public:
    SpawnZone();
    virtual ~SpawnZone();
    virtual void Load(const Structs::SpawnZone& data);

    static void EnableSpawns(bool enabled);
    static void SetChasedVehicle(Vehicle* vehicle);
    static Vehicle* GetChasedVehicle();
    static void Add(SpawnZone* zone);
    static void Remove(SpawnZone* zone);
    static void PostLoadAll();
    static SpawnPoint* GetClosestSpawnPoint(const vector3df& position, int type, const LevelObject* object, bool unused, bool wantBoat, bool wantHelicopter);
    static void GetAllSpawnZones(SpawnZoneVector& zones);
    static void GetVisibleSpawnZones(SpawnZoneVector& zones);
    void PostLoad();
    void PostLoad2();
    void GetVisiblePoints();
    bool IsVisible() const;
    vector3df GetFront(const SpawnPointInfo& info) const;
    vector3df GetMovingCarPos(const SpawnPointInfo& info, float time, int lane);
    unsigned char peekSpawnedMetatype(const SpawnPointInfo& info) const;
    void _initRoadBlock(const SpawnPointInfo& info, int index);
    bool hasCloseNeighbors(const SpawnPointInfo& info) const;
    bool canSpawn(const SpawnPointInfo& info) const;
    bool HasFreeSlot() const;
    void spawn(const SpawnPointInfo& info);
    void Update(int elapsed);

    static bool s_spawnEnabled;

private:
    glitch::core::aabbox3d<float> box;                          // +48
    int type;                                                   // +72
    SpawnPointInfoVector visiblePoints;                         // +76
    std::basic_string<char, std::char_traits<char>, std::allocator<char> > name; // +88
    GameVector<RoadBlockInfo> roadBlocks;                       // +112
    SpawnPointInfoVector points;                                // +124
    int unknown136;                                             // +136, from the level record
    int unknown140;                                             // +140, from the level record
};

// Low-performance phones swap up to 14 metatypes for cheaper variants.
struct PhonePerf {
    char unknown0[28];
    int maxSpawnPointType3;  // +28
    int maxSpawnPointType8;  // +32
    int maxSpawnPointType17; // +36
    bool swapMetatypes; // +40
};

struct MetatypeSwapEntry {
    int from;
    int to;
};

extern PhonePerf gPhonePerf;

class DayTime {
public:
    int unknown0;
    int period; // +4

    static DayTime s_dayTime;
};
extern MetatypeSwapEntry gMetatypeSwaps[14];

int GetMetatype(int metatype)
{
    if (!gPhonePerf.swapMetatypes)
        return metatype;
    int result = metatype;
    for (int i = 0; i < sizeof(gMetatypeSwaps) / sizeof(gMetatypeSwaps[0]); ++i) {
        if (gMetatypeSwaps[i].from == metatype) {
            result = gMetatypeSwaps[i].to;
            break;
        }
    }
    return result;
}

bool IsForceRespawn()
{
    return gForceRespawnTime > 0;
}

// Suspends the spawn-radius check for the given number of seconds (stored in
// milliseconds).
void SpawnPoint::IgnoreIgnoreSpawnRadius(float seconds)
{
    gForceRespawnTime = (int)(seconds * 1000.0f);
}

SpawnPoint::SpawnPoint(bool)
{
}

SpawnPoint::~SpawnPoint()
{
}

const vector3df& SpawnPoint::GetInnerSpawnCenter() const
{
    int kind = s_metatypesSpawnCst[spawnGroup]->kind;
    if (kind == 5 || kind == 3)
        return s_innerCenterCar;
    if (kind == 17)
        return s_innerCenterParkedCar;
    if (kind == 16)
        return s_innerCenterParkedCar;
    return s_innerCenterCiv;
}

const vector3df& SpawnPoint::GetOutterSpawnCenter() const
{
    int kind = s_metatypesSpawnCst[spawnGroup]->kind;
    if (kind == 3 || kind == 5)
        return s_outterCenterCar;
    return s_outterCenterParkedCar;
}

void SpawnZone::EnableSpawns(bool enabled)
{
    s_spawnEnabled = enabled;
}

void SpawnZone::PostLoad2()
{
    if (kind != 3)
        return;
    for (RoadBlockInfo* entry = roadBlocks.start; entry != roadBlocks.finish; ++entry) {
        entry->link = 0;
        for (RoadBlockInfo* other = roadBlocks.start; other != roadBlocks.finish; ++other) {
            if (other->id == entry->linkedId) {
                entry->link = other;
                break;
            }
        }
    }
}

bool IsPointInsideTriangle(const vector3df& point, const vector3df& a, const vector3df& b, const vector3df& c)
{
    vector3df v0 = c - a;
    vector3df v1 = b - a;
    vector3df v2 = point - a;
    float dot00 = v0.dotProduct(v0);
    float dot01 = v0.dotProduct(v1);
    float dot02 = v0.dotProduct(v2);
    float dot11 = v1.dotProduct(v1);
    float dot12 = v1.dotProduct(v2);
    float invDenom = 1.0f / (dot00 * dot11 - dot01 * dot01);
    float u = (dot11 * dot02 - dot01 * dot12) * invDenom;
    float v = (dot00 * dot12 - dot01 * dot02) * invDenom;
    return (u > 0.0f) && (v > 0.0f) && (u + v < 1.0f);
}

static inline float MinOf(float a, float b)
{
    return a > b ? b : a;
}

static inline float MaxOf(float a, float b)
{
    return a < b ? b : a;
}

static inline float ClampTo(float value, float low, float high)
{
    if (value > high)
        return high;
    if (value < low)
        return low;
    return value;
}

// Tests a circle in the XY plane against an axis-aligned box: the centre is
// clamped to the box rectangle and the squared distance compared to r^2.
bool Intersect(const vector3df& centre, float radius, const glitch::core::aabbox3d<float>& box)
{
    const float minX = MinOf(box.MinEdge.X, box.MaxEdge.X);
    const float maxX = MaxOf(box.MinEdge.X, box.MaxEdge.X);
    const float minY = MinOf(box.MinEdge.Y, box.MaxEdge.Y);
    const float maxY = MaxOf(box.MinEdge.Y, box.MaxEdge.Y);
    const float x = ClampTo(centre.X, minX, maxX);
    const float y = ClampTo(centre.Y, minY, maxY);
    const float dx = centre.X - x;
    const float dy = centre.Y - y;
    return radius * radius > dx * dx + dy * dy;
}

bool SpawnZone::IsVisible() const
{
    return Intersect(*gSpawnInfos[type].center, gSpawnInfos[type].maxDistance, box);
}

vector3df SpawnZone::GetFront(const SpawnPointInfo& info) const
{
    return info.rotation * vector3df(0.0f, -1.0f, 0.0f);
}

vector3df SpawnZone::GetMovingCarPos(const SpawnPointInfo& info, float, int)
{
    return info.position;
}

void SpawnZone::SetChasedVehicle(Vehicle* vehicle)
{
    gChasedVehicle = vehicle;
}

Vehicle* SpawnZone::GetChasedVehicle()
{
    return gChasedVehicle;
}

void PrintSpawnInfo()
{
}

unsigned char SpawnZone::peekSpawnedMetatype(const SpawnPointInfo& info) const
{
    int index = spawnGroup;
    if (kind == 16 || kind == 17 || kind == 5)
        index = info.owner->metatype;
    return *s_spawnMetatypes[index];
}

void SpawnPoint::resetSpawnTime(int minimum, int maximum)
{
    int range = maximum - minimum;
    spawnTime = minimum + glitch::os::Randomizer::rand() % range;
}

// Inferred only from the branch estimates that retail's block order needs; retail holds no
// trace of these names. GCC inlines the empty function after it has estimated the branches,
// so a call leaves no code but makes its branch less likely.
template <typename T>
struct SpawnPointTrace {
    static void event() {}
};
extern template struct SpawnPointTrace<int>;

static inline void trace(void (*event)())
{
    event();
}

// Returns the police metatype for the wanted level that fits this point's kind, or -1.
int SpawnPoint::_getCopMetatype(int wantedLevel) const
{
    int result = -1;
    int kind;
    switch (wantedLevel) {
    case 3:
        kind = s_metatypesSpawnCst[spawnGroup]->kind;
        if (kind == 8)
            result = glitch::os::Randomizer::rand() & 1 ? 0x5a : 0xc4;
        else {
            trace(SpawnPointTrace<int>::event); // Inferred.
            if (kind == 3)
                result = 0x3d;
            else if (kind == 5)
                result = 0x3b;
        }
        break;
    case 4:
        kind = s_metatypesSpawnCst[spawnGroup]->kind;
        if (kind == 8)
            result = 0x5b;
        else if (kind == 3)
            result = 0x5c;
        else if (kind == 5)
            result = 0x3b;
        break;
    case 5:
        kind = s_metatypesSpawnCst[spawnGroup]->kind;
        if (kind == 8)
            result = 0xbe;
        else if (kind == 3)
            result = 0xbf;
        else if (kind == 5)
            result = 0x3b;
        break;
    default:
        kind = s_metatypesSpawnCst[spawnGroup]->kind;
        if (kind == 8)
            result = glitch::os::Randomizer::rand() & 1 ? 0x5a : 0xc4;
        else {
            trace(SpawnPointTrace<int>::event); // Inferred.
            if (kind == 3)
                result = 0x3c;
        }
        break;
    }
    return result;
}

static inline bool isWithin(const vector3df& a, const vector3df& b, int radiusSQ)
{
    const vector3df delta = a - b;
    return radiusSQ > delta.getLengthSQ();
}

// Null-checked access to a listed object. The test is known to succeed in the loop below and
// leaves no instruction, but it keeps GCC's call heuristic off the flag test.
static inline LevelObject* checkedObject(LevelObject* object)
{
    if (!object)
        return 0;
    return object;
}

// Reports whether an active object other than type 9 is near the point: within 500 units,
// or 1000 units while the player drives at 100 or faster. The smaller radius has to be the
// first branch: GCC then gives it a block of its own, which fixes the registers of the
// loop constants.
bool SpawnZone::hasCloseNeighbors(const SpawnPointInfo& info) const
{
    LevelObject* object = GameObjectManager::s_gom->GetFirst(0);
    int radiusSQ;
    LevelObject* vehicle = Player::s_player->getVehicle();
    if (!vehicle || !(vehicle->getSpeed() >= 100.0f))
        radiusSQ = 250000;
    else
        radiusSQ = 1000000;
    for (; object; object = object->next) {
        if (LevelObject::s_type[object->objectType] == 9)
            continue;
        if (!(object->flags & 1))
            continue;
        LevelObject* neighbor = checkedObject(object);
        vector3df objectPosition = neighbor->getPosition();
        vector3df center = info.position;
        objectPosition.Z = 0.0f;
        center.Z = 0.0f;
        if (isWithin(objectPosition, center, radiusSQ))
            return true;
    }
    return false;
}

// Checks one point of the zone: the global switches, the wanted level for zone type 6, the
// height and spawn distances, crowding, and for moving cars whether the new car would close in
// on the player's vehicle.
bool SpawnZone::canSpawn(const SpawnPointInfo& info) const
{
    if (!gUseSpawn || !s_spawnEnabled)
        return false;
    if (type == 6 && WantedLevelManager::getInstance()->getLevel() <= 4)
        return false;
    const vector3df origin(info.position);
    if (__builtin_fabsf(GetInnerSpawnCenter().Z - origin.Z) >= 300.0f)
        return false;
    const vector3df& inner = *gSpawnInfos[type].innerCenter;
    const vector3df levelled(origin.X, origin.Y, inner.Z);
    const float innerDistance = (inner - levelled).getLength();
    const float outerDistance = (*gSpawnInfos[type].center - levelled).getLength();
    const float minDistance = gSpawnInfos[type].minDistance;
    if (gSpawnInfos[type].maxDistance < outerDistance)
        return false;
    if (minDistance > innerDistance && !IsForceRespawn())
        return false;
    const int spawnKind = s_metatypesSpawnCst[spawnGroup]->kind;
    if (spawnKind == 5 || spawnKind == 17 || spawnKind == 16 || spawnKind == 3) {
        if (hasCloseNeighbors(info))
            return false;
        if (s_metatypesSpawnCst[spawnGroup]->kind == 3) {
            unsigned int lanes = PhysicAttributes::s_neighborsWrongWay[materialId]
                [static_cast<unsigned short>(triangleId / 3)];
            lanes >>= 6;
            if (!lanes)
                lanes = 1;
            const float initialSpeed = Vehicle::getSpawnInitialSpeed(lanes);
            Player* player = Player::s_player;
            LevelObject* target = player;
            if (player->getVehicle())
                target = player->getVehicle();
            const vector3df targetFront = target->getForward().normalize();
            const vector3df front = GetFront(info).normalize();
            if (gChasedVehicle && gChasedVehicle->animator) {
                const vector3df chasedFront = gChasedVehicle->getForward().normalize();
                if (front.dotProduct(chasedFront) > 0.173f)
                    return false;
            }
            const vector3df relative = front * initialSpeed - targetFront * target->getSpeed();
            return relative.dotProduct(info.position - target->getPosition()) <= 0.0f;
        }
    }
    return true;
}

// Inferred: an object of the whole function whose destructor does nothing. It leaves no code, but
// it separates the last statement from the return, as retail's branch probabilities show.
struct FunctionScope {
    ~FunctionScope() {}
};

// Reports whether the zone may spawn one more object of its kind.
bool SpawnZone::HasFreeSlot() const
{
    FunctionScope scope;
    GameObjectManager* gom = GameObjectManager::s_gom;
    const SpawnConstants* constants = s_metatypesSpawnCst[spawnGroup];
    const int kind = constants->kind;
    const int* counts = gom->typeCounts;
    const int count3 = counts[3];
    const int count17 = counts[17];
    const int count16 = counts[16];
    const int count8 = counts[8];
    int current = counts[kind];

    const int zoneLimit = DayTime::s_dayTime.period == 3 ? unknown140 : unknown136;
    int maxCount = constants->unknown4;
    if (zoneLimit >= 0)
        maxCount = zoneLimit;
    if (SpawnPoint::kind == 3) {
        maxCount = zoneLimit >= 0 ? zoneLimit : 4;
        if (maxCount > gPhonePerf.maxSpawnPointType3)
            maxCount = gPhonePerf.maxSpawnPointType3;
    }
    if (SpawnPoint::kind == 17) {
        maxCount = zoneLimit >= 0 ? zoneLimit : 4;
        if (maxCount > gPhonePerf.maxSpawnPointType17)
            maxCount = gPhonePerf.maxSpawnPointType17;
    }
    if (SpawnPoint::kind == 8) {
        maxCount = zoneLimit >= 0 ? zoneLimit : 4;
        if (maxCount > gPhonePerf.maxSpawnPointType8)
            maxCount = gPhonePerf.maxSpawnPointType8;
    }

    bool hasSlot;
    if (kind == 16) {
        hasSlot = maxCount > current;
    } else {
        int counted = 0;
        for (LevelObject* object = gom->GetFirst(0); object; object = object->next) {
            if (object->getKind() == 8 && object->hasFlags(0x400))
                counted += object->isSpawnCounted() != 0;
        }
        if (kind == 8)
            current -= counted;
        hasSlot = current < maxCount && count17 + count3 + count16 + count8 - counted < 8;
    }
    return hasSlot;
}

// Reports whether an active object other than type 9, the given object and the ignored
// driver is within 500 units. As in retail, the driver is read from the first listed
// object, not from the given vehicle.
bool SpawnPoint::hasCloseNeighbors(const LevelObject* object) const
{
    LevelObject* other = GameObjectManager::s_gom->GetFirst(0);
    LevelObject* ignored = 0;
    if (object && GameObjectManager::isVehicle(object))
        ignored = other->driver;
    for (; other; other = other->next) {
        if (LevelObject::s_type[other->objectType] == 9)
            continue;
        if (!(other->flags & 1))
            continue;
        // The second test is redundant and leaves no instruction. Without it GCC gives this
        // point and the constant 1 each other's registers.
        if (!(other->flags & 1))
            continue;
        if (other == ignored)
            continue;
        if (other == object)
            continue;
        vector3df otherPosition = other->getPosition();
        vector3df center = position;
        otherPosition.Z = 0.0f;
        center.Z = 0.0f;
        if (isWithin(otherPosition, center, 250000))
            return true;
    }
    return false;
}

SpawnZone::~SpawnZone()
{
}

void SpawnPoint::releaseSpawnObject(LevelObject* object)
{
    GameObjectManager::s_gom->RemoveGameObjectOfType(object->getObjectType());
    if (!(object->flags & 0x100))
        return;
    for (int i = 0; i < 256; ++i) {
        if (!s_spawnPool[i]) {
            s_spawnPool[i] = object;
            if (GameObjectManager::isCop(object) && s_spawnedCops)
                --s_spawnedCops;
            return;
        }
    }
}

// Takes a pooled object of the requested metatype out of the spawn pool and
// hands it back to the game-object manager.
LevelObject* SpawnPoint::getSpawnObject(int metatype)
{
    GameObjectManager* gom = GameObjectManager::s_gom;
    LevelObject* object = 0;
    for (int i = 0; i < 256; ++i) {
        if (s_spawnPool[i] && s_spawnPool[i]->GetMetatype() == metatype) {
            object = s_spawnPool[i];
            s_spawnPool[i] = 0;
            if (GameObjectManager::isCop(object))
                ++s_spawnedCops;
            if (object)
                gom->Add(object, object->getFrameActions());
            break;
        }
    }
    return object;
}

// Puts a spawn circle `distance` ahead of the camera, component by component.
static inline void setSpawnCenter(vector3df& center, const vector3df& position,
                                  const vector3df& direction, float distance)
{
    center.X = position.X + direction.X * distance;
    center.Y = position.Y + direction.Y * distance;
    center.Z = position.Z + direction.Z * distance;
}

static inline void setSpawnCenter(vector3df& center, const vector3df& position,
                                  const vector3df& direction, float distance,
                                  const vector3df& offset)
{
    center.X = position.X + direction.X * distance + offset.X;
    center.Y = position.Y + direction.Y * distance + offset.Y;
    center.Z = position.Z + direction.Z * distance + offset.Z;
}

// Places the spawn circles ahead of the camera, further ahead while the player drives fast,
// and puts them all at the height of the player or the player's vehicle.
void SpawnPoint::UpdateSpawnCenters(unsigned int elapsed)
{
    ICameraSceneNode* camera = CameraManager::getInstance()->getCamera();
    const vector3df position = camera->getPosition();
    vector3df direction = camera->getTarget() - position;
    direction.normalize();
    if (gForceRespawnTime > 0)
        gForceRespawnTime -= elapsed;
    vector3df offset;
    Vehicle* vehicle = Player::s_player->getVehicle();
    if (vehicle) {
        if (vehicle->getSpeed() >= 100.0f)
            offset = direction * 1000.0f;
    }
    setSpawnCenter(s_innerCenterCar, position, direction, 3039.0f, offset);
    setSpawnCenter(s_outterCenterCar, position, direction, 3900.0f, offset);
    setSpawnCenter(s_innerCenterParkedCar, position, direction, 1500.0f, offset);
    setSpawnCenter(s_outterCenterParkedCar, position, direction, 3000.0f, offset);
    setSpawnCenter(s_innerCenterCiv, position, direction, 1000.0f);
    setSpawnCenter(s_outterCenterCiv, position, direction, 1700.0f);
    s_innerCenterBoat = s_innerCenterCar;
    s_outterCenterBoat = s_outterCenterCar;
    Player* player = Player::s_player;
    Vehicle* current = player->getVehicle();
    float height;
    if (current)
        height = current->getPosition().Z;
    else
        height = player->getPosition().Z;
    s_innerCenterCar.Z = height;
    s_outterCenterCar.Z = height;
    s_innerCenterParkedCar.Z = height;
    s_outterCenterParkedCar.Z = height;
    s_innerCenterCiv.Z = height;
    s_outterCenterCiv.Z = height;
}

static inline int SpawnMetatypeCount(int type)
{
    return s_metatypesCount[type];
}

// Counts the pooled instances each metatype needs (one per spawnable metatype, fixed counts
// for seven special ones), creates them, frees their names and deactivates them.
// setName is inlined late. That puts this function behind the static initializer.
void SpawnPoint::CreateAllSpawnInstances()
{
    GameObjectManager* gom = GameObjectManager::s_gom;
    int counts[256];
    memset(counts, 0, sizeof(counts));
    int extras[7][2] = {{90, 3}, {60, 3}, {91, 3}, {61, 11}, {190, 3}, {191, 3}, {4, 4}};
    for (int type = 0; type < 256; type++) {
        for (int i = 0; i < SpawnMetatypeCount(type); i++)
            counts[s_spawnMetatypes[type][i]] = 1;
    }
    for (int i = 0; i < 7; i++)
        counts[extras[i][0]] = extras[i][1];
    int slot = 0;
    for (int metatype = 0; metatype < 256; ++metatype) {
        int count = counts[metatype];
        for (int i = 0; i < count; ++i) {
            s_spawnPool[slot] = gom->CreateGameObjectFromMetatype(metatype);
            s_spawnPool[slot]->flags |= 256;
            s_spawnPool[slot]->GetMetatype();
            s_spawnPool[slot]->setName(0);
            s_spawnPool[slot]->deactivate();
            ++slot;
        }
    }
}

// Spawns one object of the metatype at the player's place.
LevelObject* SpawnPoint::spawn(int metatype)
{
    Player* player = Player::s_player;
    const vector3df origin = player->getPosition();
    const glitch::core::quaternion turn = player->getRotation();
    const unsigned short type = player->getPhysicsType();
    const unsigned short flags = player->getPhysicsFlags();
    const vector3df place(origin);
    GameObjectManager* gom = GameObjectManager::s_gom;
    LevelObject* object = gom->SpawnGameObject(metatype);
    if (object) {
        gom->AddGameObjectOfType(object->getKind());
        object->setType(object->getKind());
        object->activate();
        object->setRotation(turn);
        object->setPosition(place);
        object->physics->Init(type, flags, object->getPosition());
        object->GetMetatype();
        if (object->name)
            delete[] object->name;
        object->name = 0;
    }
    return object;
}

// Places the spawn object for `index` as a road block at the spawn point:
// - registers one more object of type 17;
// - applies the point's rotation (Euler degrees converted to radians) to
//   the object and its scene node;
// - initialises physics with the zone's two physics ids, then sets the
//   position on the object and its scene node;
// - frees the object's pending name buffer and marks it placed.
// The scalar copies (rotation, placed) and the named result of getForward()
// reproduce retail's register and stack-slot assignment.
void SpawnZone::_initRoadBlock(const SpawnPointInfo& info, int index)
{
    GameObjectManager* gom = GameObjectManager::s_gom;
    vector3df euler;
    info.rotation.toEulerDegree(euler);
    euler *= 0.017453292f;
    vector3df position(info.position);
    LevelObject* object = SpawnPoint::getSpawnObject(index);
    if (!object)
        return;
    gom->AddGameObjectOfType(17);
    object->setType(17);
    object->activate();
    vector3df rotation(euler);
    object->setRotation(glitch::core::quaternion(rotation.X, rotation.Y, rotation.Z));
    vector3df current = object->getForward();
    vector3df placed(position);
    object->physics->Init(materialId, triangleId, placed);
    object->setPosition(placed);
    object->node->setRotation(glitch::core::quaternion(rotation.X, rotation.Y, rotation.Z));
    object->node->setPosition(placed);
    object->GetMetatype();
    if (object->name)
        delete[] object->name;
    object->name = 0;
    object->placed = true;
}

class AchievementManager {
public:
    bool IsAchievementCompleted(int achievement);

    static AchievementManager* s_achievementManager;
};

// Two parked cars have to be unlocked by an achievement.
static inline bool isLocked(AchievementManager* achievements, unsigned int candidate)
{
    bool locked = false;
    switch (candidate) {
    case 64:
        if (!achievements->IsAchievementCompleted(24))
            locked = true;
        break;
    case 193:
        if (!achievements->IsAchievementCompleted(25))
            locked = true;
        break;
    }
    return locked;
}

template <class T> static inline T min_(T a, T b) { return a < b ? a : b; }

// Picks a metatype from the zone's shuffled list, skipping those that the wanted level, the police
// quota or a missing achievement rules out, and places one object of it at the point.
// Inferred from retail's block order and registers, without a trace in its code: the loop that
// runs once around the placing part, the unsigned copy of the metatype and the two empty
// constructors `target` and `origin`.
void SpawnZone::spawn(const SpawnPointInfo& info)
{
    GameObjectManager* gom = GameObjectManager::s_gom;
    int index = spawnGroup;
    if (SpawnPoint::kind == 16 || SpawnPoint::kind == 17 || SpawnPoint::kind == 5)
        index = info.owner->metatype;
    unsigned char metatypes[64];
    unsigned int count = s_metatypesCount[index];
    count = min_(64u, count);
    const unsigned int candidates = count;
    count = min_(count, 64u);
    memcpy(metatypes, s_spawnMetatypes[index], count);
    std::random_shuffle(metatypes, metatypes + candidates);
    Player* player = Player::s_player;
    Vehicle* vehicle = player->getVehicle();
    if (!vehicle)
        vehicle = *reinterpret_cast<Vehicle**>(reinterpret_cast<char*>(player) + 1800);
    const int playerMetatype = vehicle ? vehicle->GetMetatype() : -1;
    // Branch hint: an empty metatype list is the cold path.
    if (__builtin_expect(candidates != 0, 1)) {
        AchievementManager* achievements = AchievementManager::s_achievementManager;
        LevelObject* object = 0;
        vector3df place(glitch::core::noInit);
        bool spawned = false;
        for (unsigned int i = 0; i < candidates; ++i) {
            int candidate = ::GetMetatype(metatypes[i]);
            if (SpawnPoint::kind == 16) {
                _initRoadBlock(info, candidate);
                break;
            }
            if (playerMetatype == candidate)
                continue;
            const int level = WantedLevelManager::getInstance()->getLevel();
            const int spawnKind = s_metatypesSpawnCst[spawnGroup]->kind;
            if (s_spawnedCops < level && (spawnKind == 8 || spawnKind == 3 || spawnKind == 5) && (i & 1)) {
                const int cop = _getCopMetatype(level);
                if (cop >= 0)
                    candidate = cop;
            }
            if (candidate == 61 && level <= 2)
                continue;
            if (level <= 3 && (candidate == 91 || candidate == 92))
                continue;
            if (level <= 4 && (candidate == 190 || candidate == 191))
                continue;
            bool locked = false;
            if (SpawnPoint::kind == 17)
                locked = isLocked(achievements, candidate);
            if (locked)
                return;
            if (level == 0 && GameObjectManager::isCop(candidate)) {
                if (s_spawnedCops)
                    continue;
                if (lrand48() % 100 >= 50)
                    continue;
            }
            const unsigned int metatype = candidate;
            vector3df target(glitch::core::noInit);
            object = getSpawnObject(metatype);
            if (object) {
                gom->AddGameObjectOfType(SpawnPoint::kind);
                object->setType(SpawnPoint::kind);
                place = info.position;
                // Branch hint: retail keeps the moving-car block inline.
                if (__builtin_expect(SpawnPoint::kind == 3, 1)) {
                    place = GetMovingCarPos(info, (float)(glitch::os::Randomizer::rand() % 100),
                                            glitch::os::Randomizer::rand() % info.laneCount);
                }
                spawned = true;
                break;
            }
        }
        while (spawned) {
            vector3df origin(glitch::core::noInit);
            object->setRotation(info.rotation);
            object->setPosition(place);
            object->activate();
            object->setRotation(info.rotation);
            object->setPosition(place);
            PhysicAttributes* physics = object->physics;
            physics->Init(info.surface, info.triangle, object->getPosition());
            object->setPosition(place);
            if (GameObjectManager::isVehicle(object)) {
                if (object->node) {
                    object->node->setRotation(info.rotation);
                    object->node->setPosition(place);
                }
                if (s_metatypesSpawnCst[spawnGroup]->kind != 17) {
                    static_cast<Vehicle*>(object)->setSpeed();
                    object->animator->setEnabled(true);
                    GameObjectManager::s_gom->spawnNPCInVehicle(static_cast<Vehicle*>(object), -1);
                }
            }
            object->GetMetatype();
            if (object->name)
                delete[] object->name;
            object->name = 0;
            break;
        }
    }
}

// Places two pooled road-block cars (metatype 61) across the spawn point:
// one turned +90 degrees and one turned -90 degrees, each pushed 150 units
// back along its own forward vector. The second car is snapped to the
// ground height.
void SpawnPoint::_initRoadBlock()
{
    GameObjectManager* gom = GameObjectManager::s_gom;
    vector3df angles;
    rotation.toEulerDegree(angles);
    angles *= 0.017453292f;
    float originZ;
    float originY;
    float originX;
    originX = position.X;
    originY = position.Y;
    originZ = position.Z;
    vector3df origin(originX, originY, originZ);

    LevelObject* car = getSpawnObject(61);
    if (!car)
        return;
    gom->AddGameObjectOfType(17);
    car->setType(17);
    car->activate();
    const float turnX = angles.X;
    const float turnY = angles.Y;
    const float turnZ = angles.Z + 90.0f;
    car->setRotation(glitch::core::quaternion(turnX, turnY, turnZ));
    vector3df forward = car->getForward();
    vector3df place = origin - forward * 150.0f;
    car->physics->Init(materialId, triangleId, place);
    car->setPosition(place);
    car->node->setRotation(glitch::core::quaternion(turnX, turnY, turnZ));
    car->node->setPosition(place);
    car->GetMetatype();
    delete[] car->name;
    car->name = 0;

    car = getSpawnObject(61);
    if (!car)
        return;
    gom->AddGameObjectOfType(17);
    car->setType(17);
    car->activate();
    const float otherX = angles.X;
    const float otherY = angles.Y;
    const float otherZ = angles.Z - 90.0f;
    car->setRotation(glitch::core::quaternion(otherX, otherY, otherZ));
    vector3df otherForward = car->getForward();
    vector3df otherPlace = origin - otherForward * 150.0f;
    PhysicAttributes* physics = car->physics;
    const glitch::core::aabbox3d<float>* bounds = car->getBoundingBox();
    otherPlace.Z = physics->GetHeight(otherPlace, bounds->MaxEdge.Z - bounds->MinEdge.Z, 0, false);
    car->physics->Init(materialId, triangleId, otherPlace);
    car->node->setRotation(glitch::core::quaternion(otherX, otherY, otherZ));
    car->node->setPosition(otherPlace);
    car->GetMetatype();
    delete[] car->name;
    car->name = 0;
}

// Keeps the copy a call until GCC has set the branch probabilities, as retail's code shows; it is
// inlined into SpawnPoint::add afterwards. Retail has the same member of the visible point vector
// out of line (0x32cda0).
extern template SpawnPoint** std::vector<SpawnPoint*, GameAllocator<SpawnPoint*> >::_M_allocate_and_copy(
    unsigned int count, SpawnPoint** first, SpawnPoint** last);

// Registers a spawn point, first reserving room for 2000.
void SpawnPoint::add(SpawnPoint* point)
{
    s_spawnPoints.reserve(2000);
    s_spawnPoints.push_back(point);
}

// Spawns one object of the point's metatype list, sometimes a police model while the wanted
// level allows more, or a road block at wanted level 5. Vehicles get a speed and a driver.
void SpawnPoint::spawn()
{
    GameObjectManager* gom = GameObjectManager::s_gom;
    const int random = glitch::os::Randomizer::rand();
    int candidate = s_spawnMetatypes[spawnGroup][random % s_metatypesCount[spawnGroup]];
    const int level = WantedLevelManager::getInstance()->getLevel();
    if (s_metatypesSpawnCst[spawnGroup]->kind == 16) {
        if (level == 5) {
            _initRoadBlock();
            return;
        }
    }
    if (s_spawnedCops < level && (random & 1)) {
        const int cop = _getCopMetatype(level);
        if (cop >= 0)
            candidate = cop;
    }
    LevelObject* object = getSpawnObject(candidate);
    if (!object)
        return;
    // The second null check is inferred. It leaves no instruction, but the block frequencies
    // behind the first check only agree with the retail registers with a second one here.
    if (object) {
        gom->AddGameObjectOfType(s_metatypesSpawnCst[spawnGroup]->kind);
        object->setType(s_metatypesSpawnCst[spawnGroup]->kind);
        object->activate();
        glitch::core::quaternion turn = rotation;
        object->setRotation(turn);
        vector3df place(position);
        object->setPosition(place);
        PhysicAttributes* physics = object->physics;
        physics->Init(materialId, triangleId, object->getPosition());
        object->setPosition(place);
        if (GameObjectManager::isVehicle(object)) {
            object->node->setRotation(turn);
            object->node->setPosition(object->getPosition());
            if (s_metatypesSpawnCst[spawnGroup]->kind != 17) {
                static_cast<Vehicle*>(object)->setSpeed();
                object->animator->setEnabled(true);
                GameObjectManager::s_gom->spawnNPCInVehicle(static_cast<Vehicle*>(object), -1);
            }
        }
        object->GetMetatype();
        if (object->name)
            delete[] object->name;
        object->name = 0;
    }
}

SpawnPoint::SpawnPoint()
{
    gSpawnPoints.push_back(this);
}

// Reads a spawn point from its level record. The first point of a metatype also fills the
// metatype's spawn list and constants. Kind 8 has the same constants as the default.
void SpawnPoint::Load(const Structs::SpawnPoint& data)
{
    position = vector3df(static_cast<float>(data.position[0]), static_cast<float>(data.position[1]),
                         static_cast<float>(data.position[2]));
    SetRotation(vector3df(static_cast<float>(data.rotation[0]), static_cast<float>(data.rotation[1]),
                          static_cast<float>(data.rotation[2])));
    materialId = data.materialId;
    triangleId = data.triangleId;
    kind = data.type;
    const SpawnConstants* constants = &s_civSpawnCst;
    switch (data.type) {
    case 8:
        break;
    case 16:
        constants = &s_roadBlockSpawnCst;
        break;
    case 3:
        constants = &s_carSpawnCst;
        break;
    case 5:
        constants = &s_boatSpawnCst;
        break;
    case 6:
    case 17:
        constants = &s_parkedCarSpawnCst;
        break;
    case 25:
        constants = &s_prisonerSpawnCst;
        break;
    }
    spawnGroup = GameObjectManager::s_gom->GetMetatypeFromName(data.name);
    if (!s_metatypesCount[spawnGroup]) {
        s_metatypesCount[spawnGroup] = data.count;
        s_spawnMetatypes[spawnGroup] =
            new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\SpawnPoint.cpp", 349, 2)
                unsigned char[s_metatypesCount[spawnGroup]];
        s_metatypesSpawnCst[spawnGroup] = constants;
        for (int index = 0; index < s_metatypesCount[spawnGroup]; ++index)
            s_spawnMetatypes[spawnGroup][index] = data.values[index];
    }
    resetSpawnTime(s_metatypesSpawnCst[spawnGroup]->retryMin, s_metatypesSpawnCst[spawnGroup]->retryMax);
    delete[] data.sceneName;
    delete[] data.name;
    delete[] data.nodeName;
    delete[] data.values;
    add(this);
}

// Releases every pooled object and metatype list, resets the spawn tables, deletes all
// spawn zones and spawn points and forgets the chased vehicle. Retail clears only the
// first 256 bytes of the pointer table s_spawnMetatypes.
void SpawnPoint::ClearAllSpawnInstances()
{
    for (int i = 0; i < 256; i++) {
        if (s_spawnPool[i]) {
            s_spawnPool[i]->release();
            s_spawnPool[i] = 0;
        }
    }
    for (int i = 0; i < 256; i++) {
        delete[] s_spawnMetatypes[i];
        s_spawnMetatypes[i] = 0;
    }
    memset(s_metatypesCount, 0, 256);
    memset(s_spawnMetatypes, 0, 256);
    memset(s_metatypesSpawnCst, 0, 1024);
    memset(s_spawnPool, 0, 1024);
    s_spawnedCops = 0;
    for (unsigned int i = 0; i < gSpawnZones.size(); i++)
        delete gSpawnZones[i];
    for (unsigned int i = 0; i < gSpawnPoints.size(); i++)
        delete gSpawnPoints[i];
    gSpawnZones.clear();
    gSpawnPoints.clear();
    gChasedVehicle = 0;
}

// Reads an exported zone. The base class registers the point, so the zone takes itself
// off the spawn-point list again.
void SpawnZone::Load(const Structs::SpawnZone& data)
{
    name = data.name;
    SpawnPoint::Load(data);
    s_spawnPoints.resize(s_spawnPoints.size() - 1);
    box = glitch::core::aabbox3d<float>(vector3df(data.boxMin[0], data.boxMin[1], data.boxMin[2]),
                                        vector3df(data.boxMax[0], data.boxMax[1], data.boxMax[2]));
    kind = data.type;
    unknown136 = data.unknown84;
    unknown140 = data.unknown88;
    switch (kind) {
    case 8:
        type = 0;
        break;
    case 3:
        type = 1;
        break;
    case 5:
        type = 3;
        break;
    case 6:
        type = 5;
        break;
    case 16:
        type = 6;
        break;
    case 17:
        type = 2;
        break;
    }
    spawnTime = 2000;
}

// Erases a zone from the global spawn-zone vector.
void SpawnZone::Remove(SpawnZone* zone)
{
    SpawnZone** it = stlp_priv::__find(gSpawnZones.begin(), gSpawnZones.end(), zone,
                                       std::random_access_iterator_tag());
    if (it == gSpawnZones.end())
        return;
    gSpawnZones.erase(it);
}

inline void* copyTrivial(const void* first, const void* last, void* result)
{
    unsigned int bytes = static_cast<const char*>(last) - static_cast<const char*>(first);
    if (__builtin_expect(bytes != 0, 1))
        return static_cast<char*>(memmove(result, first, bytes)) + bytes;
    return result;
}

template <class T> inline const T& maxOf(const T& a, const T& b)
{
    return a < b ? b : a;
}

// STLport's growth path for the spawn-zone vector. Every caller appends one
// element at the end, so GCC specialises it into a local IPA clone, as retail does
// (0x32e859, 86 bytes). The clone is an uncredited local extra: two registers are
// swapped, see nonmatching/world/SpawnZoneInsertOverflow.md.
namespace std {
template <>
inline void vector<SpawnZone*, GameAllocator<SpawnZone*> >::_M_insert_overflow(
    SpawnZone** position, SpawnZone* const& value, const __true_type&, unsigned int count, bool atEnd)
{
    const unsigned int oldSize = finish - start;
    const unsigned int length = oldSize + maxOf(oldSize, count);
    SpawnZone** newStart = static_cast<SpawnZone**>(CustomAlloc(length * sizeof(SpawnZone*)));
    SpawnZone** newFinish = static_cast<SpawnZone**>(::copyTrivial(start, position, newStart));
    for (unsigned int n = count; n > 0; --n, ++newFinish)
        *newFinish = value;
    if (!atEnd)
        newFinish = static_cast<SpawnZone**>(::copyTrivial(position, finish, newFinish));
    CustomFree(start, 0);
    start = newStart;
    finish = newFinish;
    endOfStorage = newStart + length;
}
} // namespace std

// Registers a spawn zone in the global list.
void SpawnZone::Add(SpawnZone* zone)
{
    gSpawnZones.push_back(zone);
}

SpawnZone::SpawnZone() : SpawnPoint(true), box(-1.0f, -1.0f, -1.0f, 1.0f, 1.0f, 1.0f)
{
    Add(this);
}

// Restores the squared spawn distances in gSpawnInfos and turns every
// distance into its square root, post-loads every spawn zone in two passes
// and empties the spawn point list.
void SpawnZone::PostLoadAll()
{
    gSpawnInfos[0].minDistance = 4000000.0f;
    gSpawnInfos[0].maxDistance = 9000000.0f;
    gSpawnInfos[1].minDistance = 6250000.0f;
    gSpawnInfos[1].maxDistance = 32397042.0f;
    gSpawnInfos[2].minDistance = 6250000.0f;
    gSpawnInfos[2].maxDistance = 10240000.0f;
    gSpawnInfos[5].minDistance = 6250000.0f;
    gSpawnInfos[5].maxDistance = 32397042.0f;
    gSpawnInfos[6].minDistance = 6250000.0f;
    gSpawnInfos[6].maxDistance = 10240000.0f;
    gSpawnInfos[3].minDistance = 6250000.0f;
    gSpawnInfos[3].maxDistance = 32397042.0f;
    for (int i = 0; i < 7; i++) {
        gSpawnInfos[i].minDistance = sqrtf(gSpawnInfos[i].minDistance);
        gSpawnInfos[i].maxDistance = sqrtf(gSpawnInfos[i].maxDistance);
    }
    for (SpawnZone** it = gSpawnZones.begin(); it != gSpawnZones.end(); ++it)
        (*it)->PostLoad();
    for (SpawnZone** it = gSpawnZones.begin(); it != gSpawnZones.end(); ++it)
        (*it)->PostLoad2();
    SpawnPoint::s_spawnPoints.clear();
}

void SpawnZone::GetAllSpawnZones(SpawnZoneVector& zones)
{
    for (SpawnZone** it = gSpawnZones.begin(); it != gSpawnZones.end(); ++it)
        zones.push_back(*it);
}

// Inferred: the operand order of the kind test in GetClosestSpawnPoint shows an inline accessor.
static inline int kindOf(const SpawnPoint* point) { return point->kind; }

// Returns the spawn point of the given kind that is closest to a position, or null. For boats and helicopters
// only a point that spawns (or does not spawn) one is taken, as the caller asks.
SpawnPoint* SpawnZone::GetClosestSpawnPoint(const vector3df& position, int type, const LevelObject* object,
    bool, bool wantBoat, bool wantHelicopter)
{
    GameVectorBase<SpawnZone*> zones;
    GetAllSpawnZones(reinterpret_cast<SpawnZoneVector&>(zones));

    vector3df searchPosition = position;
    searchPosition.Z = 0.0f;
    vector3df objectPosition = const_cast<LevelObject*>(object)->getPosition();
    objectPosition.Z = 0.0f;

    SpawnPoint* best = 0;
    float bestDistance = 0.0f;
    const unsigned int zoneCount = zones.size();
    for (unsigned int i = 0; i < zoneCount; ++i) {
        SpawnZone* zone = zones.start[i];
        if (kindOf(zone) != type)
            continue;
        const unsigned int pointCount = zone->roadBlocks.finish - zone->roadBlocks.start;
        for (int j = 0; j < pointCount; ++j) {
            SpawnPoint* point = reinterpret_cast<SpawnPoint*>(reinterpret_cast<const SpawnPointInfo&>(zone->roadBlocks.start[j]).owner);
            if (type == 17) {
                if ((wantBoat && !GameObjectManager::isBoat(zones.start[i]->peekSpawnedMetatype(reinterpret_cast<const SpawnPointInfo&>(zone->roadBlocks.start[j]))))
                    || (!wantBoat && GameObjectManager::isBoat(zones.start[i]->peekSpawnedMetatype(reinterpret_cast<const SpawnPointInfo&>(zone->roadBlocks.start[j])))))
                    continue;
                if ((wantHelicopter && !GameObjectManager::isHelicopter(zones.start[i]->peekSpawnedMetatype(reinterpret_cast<const SpawnPointInfo&>(zone->roadBlocks.start[j]))))
                    || (!wantHelicopter && GameObjectManager::isHelicopter(zones.start[i]->peekSpawnedMetatype(reinterpret_cast<const SpawnPointInfo&>(zone->roadBlocks.start[j])))))
                    continue;
            }
            const vector3df pointPosition = vector3df(point->position.X, point->position.Y, 0.0f);
            const float distance = (searchPosition - pointPosition).getLengthSQ();
            const float objectDistance = (int)(pointPosition - objectPosition).getLengthSQ();
            if ((!best || distance < bestDistance)
                && (!point->hasCloseNeighbors(object) || (objectDistance < 10000.0f && objectDistance > 0.0f))) {
                bestDistance = distance;
                best = point;
            }
        }
    }
    best->hasCloseNeighbors(object);
    return best;
}

void SpawnZone::GetVisibleSpawnZones(SpawnZoneVector& zones)
{
    for (SpawnZone** it = gSpawnZones.begin(); it != gSpawnZones.end(); ++it) {
        if ((*it)->IsVisible())
            zones.push_back(*it);
    }
}

// Uncredited stand-in for the local IPA clone of the visible-point vector's growth path:
// same call shape, no body.
void insertVisiblePointOverflow(SpawnPointInfoVector*, const SpawnPointInfo**,
                                const SpawnPointInfo* const&)
{
}

inline void SpawnPointInfoVector::push_back(const SpawnPointInfo* const& value)
{
    if (finish != endOfStorage) {
        *finish = value;
        ++finish;
    } else {
        insertVisiblePointOverflow(this, finish, value);
    }
}

// Collects the zone's points, from the placed spawn points or from the height map, and
// lists all of them.
// quaternion has an operator= that copies member by member; the memcpy gives retail's block copy.
void SpawnZone::PostLoad()
{
    if (kind == 17 || kind == 6 || kind == 5) {
        for (SpawnPoint** it = s_spawnPoints.begin(); it != s_spawnPoints.end(); ++it) {
            SpawnPoint* point = *it;
            if (point->kind == 17 || point->kind == 6 || point->kind == 5) {
                const vector3df position = point->position;
                if (box.isPointInside(position)) {
                    SpawnPointInfo info;
                    info.surface = point->materialId;
                    info.triangle = point->triangleId;
                    info.linkedId = -1;
                    info.position = position;
                    memcpy(&info.rotation, &point->rotation, sizeof(info.rotation));
                    info.owner = reinterpret_cast<SpawnZoneOwner*>(point);
                    reinterpret_cast<SpawnPointInfoList&>(roadBlocks).push_back(info);
                }
            }
        }
    } else if (kind == 16) {
        for (SpawnPoint** it = s_spawnPoints.begin(); it != s_spawnPoints.end(); ++it) {
            SpawnPoint* point = *it;
            if (point->kind == 16) {
                SpawnPointInfo info;
                info.surface = point->materialId;
                info.triangle = point->triangleId;
                info.linkedId = -1;
                info.position.X = point->position.X;
                info.position.Y = point->position.Y;
                info.position.Z = point->position.Z;
                memcpy(&info.rotation, &point->rotation, sizeof(info.rotation));
                info.owner = reinterpret_cast<SpawnZoneOwner*>(point);
                reinterpret_cast<SpawnPointInfoList&>(roadBlocks).push_back(info);
            }
        }
    } else {
        PhysicAttributes::FillPointsFromZone(kind, box, reinterpret_cast<SpawnPointInfoList&>(roadBlocks));
    }
    points.reserve(roadBlocks.size());
    for (unsigned int i = 0; i < roadBlocks.size(); ++i)
        points.push_back(reinterpret_cast<SpawnPointInfo*>(&roadBlocks.start[i]));
}

static inline double getDistance2D(const vector3df& a, const vector3df& b)
{
    return sqrt(vector3df(a.X - b.X, a.Y - b.Y, 0.0f).getLengthSQ());
}

static inline bool isAtLeast(float value, float limit) { return value >= limit; }

// Collects the points between the inner and outer spawn distances in random order. A
// forced respawn ignores the inner distance.
void SpawnZone::GetVisiblePoints()
{
    const vector3df& inner = *gSpawnInfos[type].innerCenter;
    const vector3df& outer = *gSpawnInfos[type].center;
    const float maxDistance = gSpawnInfos[type].maxDistance;
    const float minDistance = gSpawnInfos[type].minDistance;
    visiblePoints.clear();
    for (unsigned int i = 0; i < points.size(); ++i) {
        SpawnPointInfo* point = const_cast<SpawnPointInfo*>(points.start[i]);
        const double innerDistance = getDistance2D(point->position, inner);
        const double outerDistance = getDistance2D(point->position, outer);
        const bool tooFar = isAtLeast(outerDistance, maxDistance);
        const bool tooClose = isAtLeast(minDistance, innerDistance) && !IsForceRespawn();
        if (tooFar)
            continue;
        if (tooClose)
            continue;
        visiblePoints.push_back(point);
    }
    std::random_shuffle(visiblePoints.start, visiblePoints.finish);
}

extern bool g_printSpawnInfo;

// Counts down the respawn delay, which a forced respawn skips, then spawns at the first
// visible point that allows it. A full zone goes on only for kind 17, and then only at points
// whose owner spawns metatype 204 or 205. As in retail, the test for 205 is not covered by the
// null test of the owner. The two tests at the top are separate statements: GCC skips the second
// one after a forced respawn, but keeps the block frequencies it estimated before that.
void SpawnZone::Update(int elapsed)
{
    if (IsForceRespawn())
        spawnTime = 0;
    if (spawnTime > 0) {
        spawnTime -= elapsed;
        return;
    }
    bool hasFreeSlot = HasFreeSlot();
    if (!hasFreeSlot && kind != 17)
        return;
    GetVisiblePoints();
    for (unsigned int i = 0; i < visiblePoints.size(); ++i) {
        const SpawnPointInfo* info = visiblePoints.start[i];
        if (hasFreeSlot || (info->owner && info->owner->metatype == 204)
            || info->owner->metatype == 205) {
            if (canSpawn(*info)) {
                spawn(*info);
                if (g_printSpawnInfo)
                    PrintSpawnInfo();
                const SpawnConstants* constants = s_metatypesSpawnCst[spawnGroup];
                resetSpawnTime(constants->retryMin, constants->retryMax);
                break;
            }
        }
    }
}

bool g_printSpawnInfo;
vector3df SpawnPoint::s_innerCenterCiv;
vector3df SpawnPoint::s_outterCenterCiv;
vector3df SpawnPoint::s_innerCenterCar;
vector3df SpawnPoint::s_outterCenterCar;
vector3df SpawnPoint::s_innerCenterParkedCar;
vector3df SpawnPoint::s_outterCenterParkedCar;
vector3df SpawnPoint::s_innerCenterBoat;
vector3df SpawnPoint::s_outterCenterBoat;
vector3df SpawnPoint::s_innerCenterRoadBlock;
vector3df SpawnPoint::s_outterCenterRoadBlock;
int SpawnPoint::s_roadblockCount;
Vehicle* gChasedVehicle;
std::vector<SpawnPoint*, GameAllocator<SpawnPoint*> > SpawnPoint::s_spawnPoints;
LevelObject* s_spawnPool[256];
int s_spawned[256];     // element type not observed
unsigned char SpawnPoint::s_spawnedCops;
int gForceRespawnTime;
std::vector<SpawnZone*, GameAllocator<SpawnZone*> > gSpawnZones;
std::vector<SpawnPoint*, GameAllocator<SpawnPoint*> > gSpawnPoints;
unsigned char* s_spawnMetatypes[256];
unsigned char s_metatypesCount[256];
const SpawnPoint::SpawnConstants* s_metatypesSpawnCst[256];

// Retail keeps these globals in one .data block. The verifier places each initialized global by
// itself, so each one names its own section here; the attribute changes no code.
#define OWN_DATA_SECTION(symbol) __attribute__((section(".data." #symbol)))

MetatypeSwapEntry gMetatypeSwaps[14] OWN_DATA_SECTION(gMetatypeSwaps) = {
    { 62, 129 }, { 184, 58 }, { 61, 60 }, { 191, 92 }, { 75, 66 }, { 63, 141 }, { 97, 132 },
    { 73, 241 }, { 128, 241 }, { 142, 132 }, { 172, 173 }, { 248, 167 }, { 247, 140 }, { 253, 58 },
};
bool gUseSpawn OWN_DATA_SECTION(gUseSpawn) = true;
SpawnPoint::SpawnConstants SpawnPoint::s_carSpawnCst OWN_DATA_SECTION(_ZN10SpawnPoint13s_carSpawnCstE) = {
    3, 4, 500, 1000, 1000, 2000, { 6250000, 3039, 32397042, 3900 }
};
SpawnPoint::SpawnConstants SpawnPoint::s_boatSpawnCst OWN_DATA_SECTION(_ZN10SpawnPoint14s_boatSpawnCstE) = {
    5, 4, 500, 1000, 1000, 2000, { 6250000, 3039, 32397042, 3900 }
};
SpawnPoint::SpawnConstants SpawnPoint::s_civSpawnCst OWN_DATA_SECTION(_ZN10SpawnPoint13s_civSpawnCstE) = {
    8, 4, 1000, 2000, 5000, 8000, { 4000000, 1000, 9000000, 1700 }
};
SpawnPoint::SpawnConstants SpawnPoint::s_prisonerSpawnCst OWN_DATA_SECTION(_ZN10SpawnPoint18s_prisonerSpawnCstE) = {
    25, 5, 1000, 2000, 5000, 8000, { 4000000, 1000, 9000000, 1700 }
};
SpawnPoint::SpawnConstants SpawnPoint::s_parkedCarSpawnCst OWN_DATA_SECTION(_ZN10SpawnPoint19s_parkedCarSpawnCstE) = {
    17, 4, 500, 1000, 2000, 4000, { 6250000, 1500, 10240000, 3000 }
};
SpawnPoint::SpawnConstants SpawnPoint::s_roadBlockSpawnCst OWN_DATA_SECTION(_ZN10SpawnPoint19s_roadBlockSpawnCstE) = {
    16, 4, 500, 1000, 2000, 4000, { 6250000, 1500, 10240000, 3000 }
};
bool SpawnZone::s_spawnEnabled OWN_DATA_SECTION(_ZN9SpawnZone14s_spawnEnabledE) = true;

// Indexed by SpawnZone::type. Retail stores zero distances here.
SpawnInfo gSpawnInfos[7] OWN_DATA_SECTION(gSpawnInfos) = {
    { 0.0f, 0.0f, &SpawnPoint::s_innerCenterCiv, &SpawnPoint::s_outterCenterCiv },
    { 0.0f, 0.0f, &SpawnPoint::s_innerCenterCar, &SpawnPoint::s_outterCenterCar },
    { 0.0f, 0.0f, &SpawnPoint::s_innerCenterCar, &SpawnPoint::s_outterCenterCar },
    { 0.0f, 0.0f, &SpawnPoint::s_innerCenterBoat, &SpawnPoint::s_outterCenterBoat },
    { 0.0f, 0.0f, &SpawnPoint::s_innerCenterBoat, &SpawnPoint::s_outterCenterBoat },
    { 0.0f, 0.0f, &SpawnPoint::s_innerCenterCar, &SpawnPoint::s_outterCenterCar },
    { 0.0f, 0.0f, &SpawnPoint::s_innerCenterCar, &SpawnPoint::s_outterCenterCar },
};
