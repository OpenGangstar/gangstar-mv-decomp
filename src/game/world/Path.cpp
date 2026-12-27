// Path.cpp: one source for the retail translation unit Path.cpp (STT_FILE #12749), verified
// in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the former per-function units
// (PathDebug.cpp, PathDestructors.cpp, PathGetWaypoint.cpp, PathLoad.cpp) and the unintegrated
// PathGetPointAtLength.cpp, PathGetClosestSegment.cpp and PathConstructor.cpp. Functions
// appear in retail address order.
//
// Adapted in part from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/Path.cpp:80,97, Path.h and ObjectData.h. MIT notice in
// src/game/world/WCH-LICENSE.txt. The rest is reconstructed from Miami retail assembly.
//
// vector3d is an altered excerpt of Irrlicht 1.4.2 vector3d.h (partial three-component value
// interface only):
// Copyright (C) 2002-2008 Nikolaus Gebhardt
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
//
// Partial Miami ABI view: Path derives from the 76-byte Transformation, keeps six floats and
// a unit scale at +0x4c..+0x64, its waypoints at +0x68 and their cumulative lengths in a
// parallel float vector at +0x74. The destructor is Path's key function, so this file emits its
// vtable.
//
// Retail constructs the length list through GCC's IPA-CP clone of the STLport
// vector<float>(size_type) constructor with the size folded to zero (a LOCAL function at
// 0x3271f4). Its body is declared here under a normal name and mapped to the retail clone.

typedef unsigned int size_t;

extern "C" double sqrt(double);
extern "C" void* memmove(void* destination, const void* source, unsigned int count);

void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int hint);

namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace scene {
class ISceneNode;
}
namespace core {
class quaternion;
template<class T> class vector3d {
public:
    T X, Y, Z;

    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator+(const vector3d& o) const { return vector3d(X + o.X, Y + o.Y, Z + o.Z); }
    vector3d operator-(const vector3d& o) const { return vector3d(X - o.X, Y - o.Y, Z - o.Z); }
    vector3d operator*(const T v) const { return vector3d(X * v, Y * v, Z * v); }
    T getDistanceFrom(const vector3d& other) const
    {
        const T dx = X - other.X;
        const T dy = Y - other.Y;
        const T dz = Z - other.Z;
        return static_cast<T>(sqrt(static_cast<double>(dx * dx + dy * dy + dz * dz)));
    }
};
template<class T> struct line3d {
    line3d(const vector3d<T>& s, const vector3d<T>& e) : start(s), end(e) {}
    vector3d<T> start;
    vector3d<T> end;
};
} // namespace core
namespace video {
class IVideoDriver;
struct SColor {
    SColor(unsigned char alpha, unsigned char red, unsigned char green, unsigned char blue)
    {
        a = alpha;
        r = red;
        g = green;
        b = blue;
    }
    unsigned char r, g, b, a;
};
} // namespace video
} // namespace glitch

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::line3d<float> line3df;

template<class T> class GameAllocator {
public:
    void deallocate(T* pointer, unsigned int)
    {
        if (pointer)
            CustomFree(pointer, 0);
    }
};

template<class It> class ReverseIterator {
public:
    explicit ReverseIterator(It it) : current(it) {}
    It base() const { return current; }
    ReverseIterator& operator++()
    {
        --current;
        return *this;
    }

    It current;
};

template<class T> inline void destroyRange(ReverseIterator<T*> first, ReverseIterator<T*> last)
{
    for (; first.current != last.current; ++first) {
        T* p = first.current - 1;
        p->~T();
    }
}

inline void destroyRange(ReverseIterator<float*>, ReverseIterator<float*>) {}

inline void* operator new(unsigned int, void* place) { return place; }

template<class T> inline const T& maxOf(const T& a, const T& b)
{
    return a < b ? b : a;
}

// STLport's uninitialized copy: element by element for vector3d, memmove for float.
template<class T> inline void copyConstruct(T* place, const T& value)
{
    new (place) T(value);
}

template<class T> inline T* copyElements(T* first, T* last, T* result)
{
    T* current = result;
    for (int n = last - first; n > 0; --n) {
        copyConstruct(current, *first);
        ++first;
        ++current;
    }
    return current;
}

template<class T> inline T* fillElements(T* first, unsigned int count, const T& value)
{
    T* last = first + count;
    for (int n = last - first; n > 0; --n, ++first)
        copyConstruct(first, value);
    return last;
}

inline float* copyElements(float* first, float* last, float* result)
{
    const unsigned int bytes = reinterpret_cast<const char*>(last) - reinterpret_cast<const char*>(first);
    return bytes == 0 ? result
        : reinterpret_cast<float*>(static_cast<char*>(memmove(result, first, bytes)) + bytes);
}

inline float* fillElements(float* first, unsigned int count, const float& value)
{
    for (; count > 0; --count, ++first)
        *first = value;
    return first;
}

namespace std {
// The STLport-style reverse destroy loop over the non-trivial vector3d leaves the retail
// pointer arithmetic in Path's destructor.
template<class T, class A> class vector : private A {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    explicit vector(size_t count);
    ~vector()
    {
        destroyRange(ReverseIterator<T*>(finish), ReverseIterator<T*>(start));
        if (start != 0)
            this->deallocate(start, endOfStorage - start);
    }

    size_t size() const { return finish - start; }
    const T& operator[](size_t i) const { return start[i]; }

    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            new (finish) T(value);
            ++finish;
        } else {
            insertOverflow(finish, value, 1, true);
        }
    }

    void insertTrivialOverflow(T* position, const T& value, size_t fillLength, bool atEnd);

    // The growth path for elements that are copied one by one (STLport's _M_insert_overflow
    // with a __false_type tag).
    void insertOverflow(T* position, const T& value, size_t fillLength, bool atEnd)
    {
        const size_t oldSize = size();
        const size_t length = oldSize + maxOf(oldSize, fillLength);
        T* newStart = static_cast<T*>(CustomAlloc(length * sizeof(T)));
        T* newFinish = copyElements(start, position, newStart);
        if (fillLength == 1) {
            copyConstruct(newFinish, value);
            ++newFinish;
        } else {
            newFinish = fillElements(newFinish, fillLength, value);
        }
        if (!atEnd)
            newFinish = copyElements(position, finish, newFinish);
        destroyRange(ReverseIterator<T*>(finish), ReverseIterator<T*>(start));
        CustomFree(start, 0);
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }

    T* start;
    T* finish;
    T* endOfStorage;
};

// The same for trivial elements (the __true_type overload). It is defined outside the class and
// not declared inline. The unit's -fno-inline-small-functions keeps it a call until its IPA
// clone is inlined, so GCC lays it out as the rarer path. The flag is inferred from this layout.
template<class T, class A>
void vector<T, A>::insertTrivialOverflow(T* position, const T& value, size_t fillLength, bool atEnd)
{
    const size_t oldSize = size();
    const size_t length = oldSize + maxOf(oldSize, fillLength);
    T* newStart = static_cast<T*>(CustomAlloc(length * sizeof(T)));
    T* newFinish = copyElements(start, position, newStart);
    if (fillLength == 1) {
        copyConstruct(newFinish, value);
        ++newFinish;
    } else {
        newFinish = fillElements(newFinish, fillLength, value);
    }
    if (!atEnd)
        newFinish = copyElements(position, finish, newFinish);
    destroyRange(ReverseIterator<T*>(finish), ReverseIterator<T*>(start));
    CustomFree(start, 0);
    start = newStart;
    finish = newFinish;
    endOfStorage = newStart + length;
}

typedef vector<float, GameAllocator<float> > FloatList;

template<> inline void FloatList::push_back(const float& value)
{
    if (finish != endOfStorage) {
        new (finish) float(value);
        ++finish;
    } else {
        insertTrivialOverflow(finish, value, 1, true);
    }
}

template<> inline FloatList::~vector()
{
    if (start != 0)
        this->deallocate(start, endOfStorage - start);
}
} // namespace std

// Stand-in for the retail clone vector<float, GameAllocator<float> >(0): clear the list,
// then point it at a zero-byte allocation.
static __attribute__((noinline)) std::FloatList* constructEmptyFloatList(std::FloatList* list)
{
    list->start = 0;
    list->finish = 0;
    list->endOfStorage = 0;
    float* storage = static_cast<float*>(CustomAlloc(0));
    list->start = storage;
    list->finish = storage;
    list->endOfStorage = storage;
    return list;
}

// Narrows [lo, hi] by bisection to the pair of table entries around value, or to one index
// for an exact hit or a value outside the table.
void find_range(const std::vector<float, GameAllocator<float> >& table, const float& value,
                unsigned int lo, unsigned int hi, unsigned int& outLo, unsigned int& outHi)
{
    outLo = lo;
    outHi = hi;
    if (lo >= hi)
        return;
    float low = table[lo];
    float high = table[hi];
    if (hi - lo == 1 && value > low && high > value)
        return;
    if (low >= value) {
        outHi = outLo;
        return;
    }
    if (high <= value) {
        outLo = hi;
        return;
    }
    unsigned int mid = (lo + hi) / 2;
    float middle = table[mid];
    if (middle > value && low < value)
        find_range(table, value, lo, mid, outLo, outHi);
    else if (middle < value && high > value)
        find_range(table, value, mid, hi, outLo, outHi);
    else if (value == middle) {
        outHi = mid;
        outLo = mid;
    }
}

namespace CollisionHelpers {
vector3df getClosestPoint(const line3df& line, const vector3df& point);
}

class GS3DStuff {
public:
    static void drawCircle(const vector3df& center, float radius, unsigned int segments,
                           const glitch::video::SColor& color);
};

class DataStream;

namespace Structs {
struct SVector3 {
    int X, Y, Z;
    void Read(DataStream&);
};
struct GameObjectHeader {
    int type;
    char* name;
};
struct GameObjectBasic : GameObjectHeader {
    int flags;
    int list;
    int unknown16;
    int highlight;
    char* sceneName;
    char* nodeName;
    int poolSize;
    SVector3 position;
    SVector3 rotation;
    int unknown60;
    void Read(DataStream&) __attribute__((weak));
};
struct Path : GameObjectBasic {
    int count;
    int* values;
};

typedef char BasicExtent[sizeof(GameObjectBasic) == 64 ? 1 : -1];
typedef char PathExtent[sizeof(Path) == 72 ? 1 : -1];
} // namespace Structs

typedef vector3df Vec3;
class LevelObject;
typedef void (*SceneNodeCleanup)(void*, glitch::scene::ISceneNode*, int, char*);

// The 52 virtual slots follow the retail vtable.
class LevelObject {
public:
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
    virtual const void* getBody() const;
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

    void Load(const Structs::GameObjectBasic&, glitch::collada::CColladaFactory*);

private:
    unsigned char unknown4[40];
};

class Transformation : public LevelObject {
public:
    Transformation();
    virtual void* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual ~Transformation();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vec3 GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vec3 GetRight() const;
    virtual Vec3 GetFront() const;
    virtual void SetPosition(const Vec3& value);
    virtual void SetRotation(const Vec3&);
    virtual void SetRotation(const glitch::core::quaternion&);

private:
    unsigned char unknown2c[32];
};

class Path : public Transformation {
public:
    Path();
    virtual ~Path();

    bool getWaypoint(int index, vector3df& position) const;
    vector3df getPointAtLength(float length, bool& atEnd);
    line3df getClosestSegment(const vector3df& point, vector3df& closest);
    void debug(glitch::video::IVideoDriver* driver, int highlight);
    void addWaypoint(vector3df point);
    void Load(const Structs::Path& data, glitch::collada::CColladaFactory* factory);

private:
    float unknown4c;                                          // +0x4c
    float unknown50;                                          // +0x50
    float unknown54;                                          // +0x54
    float unknown58;                                          // +0x58
    float unknown5c;                                          // +0x5c
    float unknown60;                                          // +0x60
    float scale;                                              // +0x64
    std::vector<vector3df, GameAllocator<vector3df> > waypoints; // +0x68
    std::FloatList lengths;                                   // +0x74
};

// The index is checked against the waypoints' unsigned size.
bool Path::getWaypoint(int index, vector3df& position) const
{
    if (static_cast<unsigned int>(index) >= waypoints.size())
        return false;
    position = waypoints[index];
    return true;
}

// A length outside the path clamps to an end point and reports it.
vector3df Path::getPointAtLength(float length, bool& atEnd)
{
    atEnd = false;
    unsigned int lower;
    unsigned int upper;
    find_range(lengths, length, 0, lengths.size() - 1, lower, upper);
    if (lower == upper && (lower == 0 || lower == lengths.size() - 1))
        atEnd = true;
    if (lower == upper)
        return waypoints[lower];

    const float t = (length - lengths[lower]) / (lengths[upper] - lengths[lower]);
    const vector3df from = waypoints[lower];
    return from + (waypoints[upper] - from) * t;
}

// Finds the path segment closest to a point and the closest point on it.
line3df Path::getClosestSegment(const vector3df& point, vector3df& closest)
{
    line3df best(waypoints[0], waypoints[1]);
    closest = waypoints[0];
    float bestDistance = 3.40282347e+38f;
    for (unsigned int i = 0; i < waypoints.size() - 1; ++i) {
        const line3df segment(waypoints[i], waypoints[i + 1]);
        const vector3df candidate = CollisionHelpers::getClosestPoint(segment, point);
        const float dx = candidate.X - point.X;
        const float dy = candidate.Y - point.Y;
        const float dz = candidate.Z - point.Z;
        const float distance = dx * dx + dy * dy + dz * dz;
        if (bestDistance > distance) {
            closest = candidate;
            best = segment;
            bestDistance = distance;
        }
    }
    return best;
}

void Path::debug(glitch::video::IVideoDriver* driver, int highlight)
{
    for (int i = 0; (unsigned int)i < waypoints.size(); ++i) {
        glitch::video::SColor color = i == highlight
            ? glitch::video::SColor(255, 255, 0, 0)
            : glitch::video::SColor(255, 255, 255, 255);
        const vector3df& waypoint = waypoints[i];
        vector3df position(waypoint);
        position.Z += 50.0f;
        GS3DStuff::drawCircle(position, 100.0f, 360, color);
        if (i == 0)
            GS3DStuff::drawCircle(position, 10.0f, 360, color);
    }
}

// Path clears its waypoint vector, then the members and the Transformation base are
// destroyed.
Path::~Path()
{
    if (waypoints.start != waypoints.finish)
        waypoints.finish = waypoints.start;
}

namespace std {
template<> inline FloatList::vector(size_t)
{
    constructEmptyFloatList(this);
}
} // namespace std

// A path clears its state, uses unit scale and creates its (empty) length list.
Path::Path()
    : unknown4c(0.0f), unknown50(0.0f), unknown54(0.0f), unknown58(0.0f), unknown5c(0.0f),
      unknown60(0.0f), scale(1.0f), lengths(0)
{
}

// Appends a waypoint and the path length up to it.
void Path::addWaypoint(vector3df point)
{
    float length = 0.0f;
    const size_t count = waypoints.size();
    if (count != 0)
        length = lengths[lengths.size() - 1] + point.getDistanceFrom(waypoints[count - 1]);
    lengths.push_back(length);
    waypoints.push_back(point);
}

// The selected method accesses serialized input fields rather than Path storage.
void Path::Load(const Structs::Path& data, glitch::collada::CColladaFactory*)
{
    LevelObject::Load(data, 0);
    for (int i = 0; i < data.count / 3; ++i) {
        const int* values = data.values;
        const int coordinateIndex = 3 * i;
        const float y = static_cast<float>(values[coordinateIndex + 1]);
        const float z = static_cast<float>(values[coordinateIndex + 2]);
        const float x = static_cast<float>(values[coordinateIndex]);
        addWaypoint(vector3df(x, y, z));
    }
    delete[] data.values;
}
