// PhysicAttributes.cpp: one source for the retail translation unit PhysicAttributes.cpp
// (STT_FILE #2366), verified in per-TU mode (miami_tu_v1). It merges the bodies of the
// former per-function units on one class view; functions appear in retail address order.
//
// Reconstructed from Miami retail assembly. Where an operation matches, names and shapes
// follow gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984
// (src/game/characters/PhysicAttributes.cpp and PhysicInfo.h); the WCH MIT notice is
// retained at src/game/world/WCH-LICENSE.txt. Box2D declarations are partial ABI views of
// Box2D 2.0 (zlib licence, Erin Catto). Most bodies have no WCH counterpart and follow the
// Miami listing alone.
//
// Class views are partial: offsets are those of the retail loads and stores, gaps are
// unobserved padding, and names describe observed use only.
//
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht 1.4.2 vector3d, aabbox3d, line3d and matrix4 interfaces:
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

extern "C" long lrand48();
extern "C" float fmodf(float x, float y);
extern "C" float sinf(float x);
extern "C" float sqrtf(float x);
extern "C" float powf(float x, float y);
extern "C" double sqrt(double x);

extern float g_collisionUpperDistance;
extern float g_collisionFrontDistance;

typedef unsigned int size_t;

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);
void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int hint);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

inline void* operator new(unsigned int, void* place) { return place; }

inline void* operator new[](unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

#define PHYSIC_ATTRIBUTES_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\World\\PhysicAttributes.cpp"

// ---------------------------------------------------------------------------
// glitch value types

namespace glitch {
namespace core {

enum NoInit { noInit };

template <class T> class vector3d {
public:
    T X, Y, Z;
    explicit vector3d(NoInit) {}
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    // The user copy constructor makes by-value boxes travel by reference.
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T>& set(T x, T y, T z) { X = x; Y = y; Z = z; return *this; }
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T>& operator+=(const vector3d<T>& o) { X += o.X; Y += o.Y; Z += o.Z; return *this; }
    vector3d<T>& operator-=(const vector3d<T>& o) { X -= o.X; Y -= o.Y; Z -= o.Z; return *this; }
    vector3d<T> operator*(T scale) const { return vector3d<T>(X * scale, Y * scale, Z * scale); }
    vector3d<T> operator-() const { return vector3d<T>(-X, -Y, -Z); }
    bool operator!=(const vector3d<T>& other) const { return other.X != X || other.Y != Y || other.Z != Z; }
    vector3d<T> operator/(T scale) const { T i = (T)1.0 / scale; return vector3d<T>(X * i, Y * i, Z * i); }
    T& operator[](unsigned int i) { return *(&X + i); }
    const T& operator[](unsigned int i) const { return *(&X + i); }
    T dotProduct(const vector3d<T>& o) const { return X * o.X + Y * o.Y + Z * o.Z; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return (T)sqrt((double)(X * X + Y * Y + Z * Z)); }
    T getDistanceFromSQ(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
    // The Miami fork's cross product operand order.
    vector3d<T> crossProduct(const vector3d<T>& other) const
    {
        return vector3d<T>(-other.Y * Z + other.Z * Y,
                           -other.Z * X + Z * other.X,
                           Y * -other.X + other.Y * X);
    }
    vector3d<T>& normalize();
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion(const vector3d<float>& v) { set(v.X, v.Y, v.Z); }
    explicit quaternion(NoInit) {}
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
    quaternion& operator=(const quaternion& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    quaternion& set(float x, float y, float z);
    quaternion& fromAngleAxis(float angle, const vector3d<float>& axis);
    vector3d<float> operator*(const vector3d<float>& v) const;
    quaternion& rotationFromTo(const vector3d<float>& from, const vector3d<float>& to);
    void toEulerDegree(vector3d<float>& euler) const;
    float X, Y, Z, W;
};

template <class T> class CMatrix4 {
public:
    void transformVect(vector3d<T>& out, const vector3d<T>& in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8] + M[12];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9] + M[13];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10] + M[14];
    }
    T M[16];
};

enum EIntersectionRelation3D {
    ISREL3D_FRONT = 0,
    ISREL3D_BACK,
    ISREL3D_PLANAR
};

template <class T> class plane3d {
public:
    plane3d(const vector3d<T>& point, const vector3d<T>& normal) : Normal(normal)
    {
        recalculateD(point);
    }
    void recalculateD(const vector3d<T>& point) { D = -point.dotProduct(Normal); }
    EIntersectionRelation3D classifyPointRelation(const vector3d<T>& point) const
    {
        const T d = Normal.dotProduct(point) + D;
        if (d < -0.000001f)
            return ISREL3D_FRONT;
        if (d > 0.000001f)
            return ISREL3D_BACK;
        return ISREL3D_PLANAR;
    }
    vector3d<T> Normal;
    T D;
};

template <class T> struct line3d {
    vector3d<T> start;
    vector3d<T> end;
};

template <class T> class triangle3d {
public:
    // Inferred: by value, as in the public Irrlicht source. No symbol proves it; the copies keep the
    // block that builds the triangle apart, which gives retail's stack slots.
    triangle3d(vector3d<T> a, vector3d<T> b, vector3d<T> c)
        : pointA(a), pointB(b), pointC(c) {}
    bool getIntersectionWithLimitedLine(const line3d<T>& line, vector3d<T>& out) const;
    vector3d<T> pointA;
    vector3d<T> pointB;
    vector3d<T> pointC;
};

template <class T> struct aabbox3d {
    aabbox3d() : MinEdge(-1, -1, -1), MaxEdge(1, 1, 1) {}
    aabbox3d(const vector3d<T>& min, const vector3d<T>& max) : MinEdge(min), MaxEdge(max) {}
    // Inferred from the registers and stack slots of ContactFilter::ShouldCollide.
    aabbox3d(T minX, T minY, T minZ, T maxX, T maxY, T maxZ) : MinEdge(minX, minY, minZ), MaxEdge(maxX, maxY, maxZ) {}
    void translate(const vector3d<T>& offset)
    {
        MinEdge += offset;
        MaxEdge += offset;
    }
    vector3d<T> getCenter() const { return (MinEdge + MaxEdge) * 0.5f; }
    vector3d<T> getExtent() const { return MaxEdge - MinEdge; }
    void addInternalPoint(const vector3d<T>& p) { addInternalPoint(p.X, p.Y, p.Z); }
    void addInternalPoint(T x, T y, T z)
    {
        if (x > MaxEdge.X) MaxEdge.X = x;
        if (y > MaxEdge.Y) MaxEdge.Y = y;
        if (z > MaxEdge.Z) MaxEdge.Z = z;
        if (x < MinEdge.X) MinEdge.X = x;
        if (y < MinEdge.Y) MinEdge.Y = y;
        if (z < MinEdge.Z) MinEdge.Z = z;
    }
    bool intersectsWithSegment(const line3d<T>& line, T& tNear, T& tFar) const;
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

} // namespace core

namespace video {
class SColor {
public:
    SColor(unsigned char r, unsigned char g, unsigned char b, unsigned char a)
    {
        color[0] = r;
        color[1] = g;
        color[2] = b;
        color[3] = a;
    }
    unsigned char color[4];
};
} // namespace video

class IReferenceCounted {
public:
    void grab() const { ++ReferenceCounter; }
    bool drop() const;
private:
    void* vtable;
    mutable int ReferenceCounter; // +4
};

namespace scene {

class CBatchMesh {
public:
    struct SSegment;
    core::vector3d<float> getSegmentCenter(void* segment) const;
};

struct ListHook {
    ListHook* next;
    ListHook* prev;
};

class ISceneNodeBase {
public:
    virtual void unknown0();
    virtual void unknown4();
    virtual void unknown8();
    virtual void unknown12();
    virtual void unknown16();
    virtual void unknown20();
    virtual void unknown24();
    virtual void unknown28();
    virtual void unknown32();
    virtual void unknown36();
    virtual void unknown40();
    virtual void unknown44();
    virtual void unknown48();
    virtual void unknown52();
    virtual void unknown56();
    virtual void unknown60();
    virtual void unknown64();
    virtual void unknown68();
    virtual void unknown72();
    virtual int getID() const; // +76
};

class ISceneNode;

struct ChildIterator {
    ListHook* hook;
    ChildIterator(ListHook* h) : hook(h) {}
    bool operator!=(const ChildIterator& other) const { return hook != other.hook; }
    ChildIterator& operator++()
    {
        hook = hook->next;
        return *this;
    }
    ISceneNode* operator*() const;
};

// Scene nodes carry their sibling hook at +4 and the child list sentinel at +244.
class ISceneNode : public ISceneNodeBase, public ListHook {
public:
    ISceneNode* getParent() const;
    ChildIterator childrenBegin() { return ChildIterator(children.next); }
    ChildIterator childrenEnd() { return ChildIterator(&children); }
    unsigned char unknown12[0xf4 - 0xc];
    ListHook children; // +244
};

inline ISceneNode* ChildIterator::operator*() const { return static_cast<ISceneNode*>(hook); }

} // namespace scene
} // namespace glitch

// Shared header static; its dynamic initialisation is part of the TU's static initializer.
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
typedef glitch::core::aabbox3d<float> aabbox3df;
typedef glitch::core::line3d<float> line3df;
typedef glitch::core::plane3d<float> plane3df;

// line3d stays an aggregate: a user constructor changes intersectLine's register choice.
static inline line3df makeLine(float xa, float ya, float za, float xb, float yb, float zb)
{
    line3df line;
    line.start = vector3df(xa, ya, za);
    line.end = vector3df(xb, yb, zb);
    return line;
}

namespace std {
template <class A, class B> struct pair {
    pair(const A& a, const B& b) : first(a), second(b) {}
    pair& operator=(const pair& other)
    {
        first = other.first;
        second = other.second;
        return *this;
    }
    A first;
    B second;
};
template <class A, class B> inline bool operator<(const pair<A, B>& x, const pair<A, B>& y)
{
    return x.first < y.first || (!(y.first < x.first) && x.second < y.second);
}
template <class T> struct less {
    bool operator()(const T& x, const T& y) const { return x < y; }
};
template <class T> class allocator {};
struct random_access_iterator_tag {};
} // namespace std

namespace stlp_priv {
template <class RandomIt, class OutputIt, class Distance>
OutputIt __copy(RandomIt first, RandomIt last, OutputIt result,
                const std::random_access_iterator_tag&, Distance*);
template <class RandomIt, class BidirectionalIt, class Distance>
BidirectionalIt __copy_backward(RandomIt first, RandomIt last, BidirectionalIt result,
                                const std::random_access_iterator_tag&, Distance*);
} // namespace stlp_priv

namespace stlp_priv {
struct _Rb_tree_node_base {
    int _M_color;
    _Rb_tree_node_base* _M_parent; // +4
    _Rb_tree_node_base* _M_left;   // +8
    _Rb_tree_node_base* _M_right;  // +12
};
template <class Value> struct _Rb_tree_node : _Rb_tree_node_base {
    Value _M_value_field; // +16
};
template <class P> struct _Select1st {};
template <class T> struct _MapConstTraitsT;
template <class T> struct _MapTraitsT {
    typedef _MapConstTraitsT<T> _ConstTraits;
    typedef _MapTraitsT<T> _NonConstTraits;
};
template <class T> struct _MapConstTraitsT {
    typedef _MapConstTraitsT<T> _ConstTraits;
    typedef _MapTraitsT<T> _NonConstTraits;
};
struct _Rb_tree_base_iterator {
    _Rb_tree_node_base* _M_node;
    _Rb_tree_base_iterator(_Rb_tree_node_base* node) : _M_node(node) {}
};
template <class Value, class Traits> struct _Rb_tree_iterator : _Rb_tree_base_iterator {
    typedef _Rb_tree_iterator<Value, typename Traits::_NonConstTraits> iterator;
    typedef _Rb_tree_iterator<Value, typename Traits::_ConstTraits> const_iterator;
    explicit _Rb_tree_iterator(_Rb_tree_node_base* node) : _Rb_tree_base_iterator(node) {}
    _Rb_tree_iterator(const iterator& other) : _Rb_tree_base_iterator(other._M_node) {}
    bool operator==(const_iterator other) const { return _M_node == other._M_node; }
};
template <class K, class C, class V, class KoV, class Tr, class A> class _Rb_tree {
public:
    typedef _Rb_tree_iterator<V, Tr> iterator;
    unsigned int erase_unique(const K& key);
    iterator end() { return iterator(&_M_header); }
    iterator find(const K& key) { return iterator(_M_find(key)); }

private:
    static const K& _S_key(_Rb_tree_node_base* node)
    {
        return static_cast<_Rb_tree_node<V>*>(node)->_M_value_field.first;
    }
    _Rb_tree_node_base* _M_find(const K& key) const
    {
        _Rb_tree_node_base* y = const_cast<_Rb_tree_node_base*>(&_M_header);
        _Rb_tree_node_base* x = _M_header._M_parent;
        while (x != 0) {
            if (C()(_S_key(x), key)) {
                x = x->_M_right;
            } else {
                y = x;
                x = x->_M_left;
            }
        }
        if (y != &_M_header) {
            if (C()(key, _S_key(y)))
                y = const_cast<_Rb_tree_node_base*>(&_M_header);
        }
        return y;
    }
    _Rb_tree_node_base _M_header;
    unsigned int _M_node_count;
};
} // namespace stlp_priv

namespace std {
template <class K, class T, class C = less<K>, class A = allocator<pair<const K, T> > >
class map {
public:
    typedef pair<const K, T> value_type;
    typedef stlp_priv::_Rb_tree<K, C, value_type, stlp_priv::_Select1st<value_type>,
                                stlp_priv::_MapTraitsT<value_type>, A> Tree;
    typedef typename Tree::iterator iterator;
    template <class KT> T& operator[](const KT& key);
    unsigned int erase(const K& key) { return _M_t.erase_unique(key); }
    iterator end() { return _M_t.end(); }
    iterator find(const K& key) { return _M_t.find(key); }
    Tree _M_t;
};
} // namespace std

template <class T> class GameAllocator {
public:
    void deallocate(T* pointer, unsigned int) { CustomFree(pointer, 0); }
};

namespace std {
struct __false_type {};
// STLport vector whose destructor is the shared out-of-line copy.
template <class T, class A> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector();
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
    void push_back(const T& value);
    // Out-of-line members that setMesh calls.
    void _M_fill_insert(T* position, size_t count, const T& value);
    void _M_insert_overflow_aux(T* position, const T& value, const __false_type&, size_t count,
                                bool atEnd);
    T* start;
    T* finish;
    T* endOfStorage;
};
} // namespace std


template <class It> class ReverseIterator {
public:
    explicit ReverseIterator(It it) : current(it) {}
    // STLport declares the copy constructor, so iterators are passed by reference to a temporary.
    ReverseIterator(const ReverseIterator& other) : current(other.current) {}
    It base() const { return current; }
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

// STLport's construction helpers, with the call levels of the library.
namespace stlp_std {
template <class T> inline T* valueType(T*) { return 0; }
template <class T> inline T* valueType(const ReverseIterator<T*>&) { return 0; }
template <class T> inline bool notEqual(T* a, T* b) { return a != b; }
template <class It> inline bool notEqual(const ReverseIterator<It>& a, const ReverseIterator<It>& b)
{
    return a.base() != b.base();
}
template <class T> inline T* address(T* it) { return it; }
template <class T> inline T* address(const ReverseIterator<T*>& it)
{
    T* element = it.base();
    return --element;
}
template <class T> inline void _Copy_Construct(T* place, const T& value) { new (place) T(value); }
template <class T> inline void _Destroy(T* pointer) { pointer->~T(); }
template <class T> inline T* __ucopy(T* first, T* last, T* result)
{
    T* cur = result;
    for (int n = last - first; n > 0; --n) {
        _Copy_Construct(cur, *first);
        ++first;
        ++cur;
    }
    return cur;
}
template <class T> inline T* __uninitialized_fill_n(T* first, size_t count, const T& value)
{
    T* const last = first + count;
    for (int n = last - first; n > 0; --n, ++first)
        _Copy_Construct(first, value);
    return last;
}
template <class T> inline void fill(T* first, T* last, const T& value)
{
    for (; first != last; ++first)
        *first = value;
}
template <class T> inline const T& max(const T& a, const T& b) { return a < b ? b : a; }
template <class It, class T> inline void __destroy_range_aux(It first, It last, T*)
{
    for (; notEqual(first, last); ++first)
        _Destroy(address(first));
}
template <class It, class T> inline void __destroy_range(It first, It last, T* type)
{
    __destroy_range_aux(first, last, type);
}
template <class It> inline void _Destroy_Range(It first, It last)
{
    __destroy_range(first, last, valueType(first));
}
} // namespace stlp_std

// STLport vector<T, GameAllocator<T> > with the members this file uses.
template <class T> class GameVectorBase : public GameAllocator<T> {
public:
    GameVectorBase() : start(0), finish(0), endOfStorage(0) {}
    ~GameVectorBase()
    {
        if (start != 0)
            this->deallocate(start, endOfStorage - start);
    }
    T* begin() { return start; }
    T* end() { return finish; }
    size_t size() const { return finish - start; }
    bool empty() const { return start == finish; }
    T& operator[](unsigned int index) { return *(begin() + index); }
    T* erase(T* first, T* last)
    {
        if (first != last)
            finish = first;
        return first;
    }
    void clear() { erase(begin(), end()); }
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
    size_t size() const { return this->finish - this->start; }
    // resize(0, value)
    void clear(const T& value)
    {
        if (size() != 0) {
            if (this->finish != this->start)
                this->finish = this->start;
        } else {
            reinterpret_cast<std::vector<T, GameAllocator<T> >*>(this)->_M_fill_insert(this->finish, 0, value);
        }
    }
    // E is the element type of the out-of-line growth function.
    template <class E> void push_back(const E& value)
    {
        if (this->finish != this->endOfStorage) {
            *reinterpret_cast<E*>(this->finish) = value;
            ++this->finish;
        } else {
            reinterpret_cast<std::vector<E, GameAllocator<E> >*>(this)->_M_insert_overflow_aux(
                reinterpret_cast<E*>(this->finish), value, std::__false_type(), 1, true);
        }
    }
    T& operator[](size_t i) { return this->start[i]; }
    const T& operator[](size_t i) const { return this->start[i]; }
};

// ---------------------------------------------------------------------------
// Box2D views

struct b2Vec2 {
    b2Vec2() {}
    void Set(float x_, float y_) { x = x_; y = y_; }
    b2Vec2(float x, float y) : x(x), y(y) {}
    float LengthSquared() const { return x * x + y * y; }
    float Length() const { return sqrtf(x * x + y * y); }
    float x, y;
};

// Box2D's vector operators.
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

struct b2Mat22 {
    b2Vec2 col1, col2;
};

inline b2Vec2 b2Mul(const b2Mat22& A, const b2Vec2& v)
{
    b2Vec2 u;
    u.Set(A.col1.x * v.x + A.col2.x * v.y, A.col1.y * v.x + A.col2.y * v.y);
    return u;
}

inline float b2Dot(const b2Vec2& a, const b2Vec2& b)
{
    return a.x * b.x + a.y * b.y;
}

struct b2OBB {
    b2Mat22 R;
    b2Vec2 center;
    b2Vec2 extents;
};

struct b2AABB {
    b2Vec2 lowerBound, upperBound;
};

struct b2XForm {
    b2Vec2 position;
    b2Mat22 R;
};

struct b2MassData {
    float mass;
    b2Vec2 center;
    float I;
};

struct b2BodyDef {
    b2BodyDef()
    {
        massData.center.Set(0.0f, 0.0f);
        massData.mass = 0.0f;
        massData.I = 0.0f;
        userData = 0;
        position = b2Vec2(0.0f, 0.0f);
        angle = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        isSleeping = false;
        fixedRotation = false;
        isBullet = false;
    }
    b2MassData massData;
    void* userData;                 // +16
    b2Vec2 position;                // +20
    float angle, linearDamping, angularDamping;
    bool allowSleep, isSleeping, fixedRotation, isBullet;
};

struct b2ShapeDef;
struct b2Joint;
struct b2ContactResult;

class LevelObject;
class PhysicAttributes;

struct PhysicsBodyData {
    LevelObject* owner;
    float bottom;                   // +4, -999999 without a lower limit
    float top;                      // +8, 999999 without an upper limit
    unsigned char unknown12[24 - 12];
    int segmentIndex;               // +24, -1 without a batch segment
};

class b2Shape;

class b2Body {
public:
    void* GetUserData() const { return userData; }
    void SetUserData(void* data) { userData = data; }
    const b2XForm& GetXForm() const { return xf; }
    const b2Vec2& GetPosition() const { return xf.position; }
    b2Vec2 GetLinearVelocity() const { return linearVelocity; }
    b2Shape* CreateShape(b2ShapeDef* def);
    void SetLinearVelocity(const b2Vec2& velocity) { linearVelocity = velocity; }
    b2Shape* GetShapeList() const { return shapeList; }
    float GetMass() const { return mass; }
    void* vtable;
    b2XForm xf;                     // +0x04
    unsigned char unknown28[64 - 28];
    b2Vec2 linearVelocity;          // +0x40
    unsigned char unknown72[100 - 72];
    b2Shape* shapeList;             // +0x64
    unsigned char unknown104[116 - 104];
    float mass;                     // +0x74
    unsigned char unknown120[144 - 120];
    void* userData;                 // +0x90
};

struct b2FilterData {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

struct b2ShapeDef {
    b2ShapeDef()
    {
        type = -1;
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
    virtual void keyFunction();     // placeholder, defined elsewhere
    int type;                       // +4, b2ShapeType stored as a word
    void* userData;                 // +8
    float friction;                 // +12
    float restitution;              // +16
    float density;                  // +20
    bool isSensor;                  // +24
    b2FilterData filter;            // +26
};

struct b2PolygonDef : public b2ShapeDef {
    b2PolygonDef()
    {
        type = 1;
        vertexCount = 0;
    }
    virtual void keyFunction();     // placeholder, defined elsewhere
    b2Vec2 vertices[4];             // +32
    int vertexCount;                // +64
};

class b2Shape {
public:
    virtual bool TestPoint(const b2XForm& xf, const b2Vec2& p) const;
    virtual void v1();
    virtual void ComputeAABB(b2AABB* aabb, const b2XForm& xf) const;  // +0x08
    int GetType() const { return type; }
    b2Body* GetBody() const { return body; }
    bool IsSensor() const { return isSensor; }
    float GetRestitution() const { return restitution; }
    int type;                       // +0x04, 0 = circle
    b2Shape* next;
    b2Body* body;                   // +0x0c
    void SetFilter(unsigned short category, unsigned short mask, short group)
    {
        filter.groupIndex = group;
        filter.categoryBits = category;
        filter.maskBits = mask;
    }
    unsigned char unknown16[12];
    float restitution;              // +0x1c
    unsigned char unknown32[2];
    b2FilterData filter;            // +0x22
    bool isSensor;                  // +0x28
};

struct b2ContactPoint {
    b2Shape* shape1;
    b2Shape* shape2;
    b2Vec2 position;                // +0x08
    b2Vec2 velocity;                // +0x10
    b2Vec2 normal;                  // +0x18
};

struct b2ContactResult;
class b2Joint;

// Box2D callback interfaces. The callbacks are declared out of line, so the library's
// vtables are not emitted here.
class b2ContactListener {
public:
    virtual ~b2ContactListener() {}
    virtual void Add(const b2ContactPoint* point);
    virtual void Persist(const b2ContactPoint* point);
    virtual void Remove(const b2ContactPoint* point);
    virtual void Result(const b2ContactResult* result);
};

class b2ContactFilter {
public:
    virtual ~b2ContactFilter() {}
    virtual bool ShouldCollide(b2Shape* first, b2Shape* second);
};

class b2DestructionListener {
public:
    virtual ~b2DestructionListener() {}
    virtual void SayGoodbye(b2Joint* joint);
    virtual void SayGoodbye(b2Shape* shape);
};

class b2World {
public:
    b2World(const b2AABB& worldAABB, const b2Vec2& gravity, bool doSleep);
    ~b2World();
    b2Body* CreateBody(const b2BodyDef* def);
    void SetContactListener(b2ContactListener* listener);
    void SetContactFilter(b2ContactFilter* filter);
    void SetDestructionListener(b2DestructionListener* listener);
    void SetPositionCorrection(bool flag) { m_positionCorrection = flag; }
    void SetContinuousPhysics(bool flag) { m_continuousPhysics = flag; }
    void DestroyBody(b2Body* body);
    void Refilter(b2Shape* shape);
    b2Body* GetGroundBody() { return m_groundBody; }
    unsigned char unknown0[0x19254];
    b2Body* m_groundBody;                    // 0x19254
    unsigned char unknown19258[0x19275 - 0x19258];
    bool m_positionCorrection;               // 0x19275
    bool m_continuousPhysics;                // 0x19276
    unsigned char unknown19277[1];
};

// ---------------------------------------------------------------------------
// Game classes

struct Wheel {
    unsigned char unknown0[12];
    vector3df position;             // +12
};

class VehicleNode {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22(); virtual void v23();
    virtual void v24(); virtual void v25(); virtual void v26(); virtual void v27();
    virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
    virtual void v36(); virtual void v37(); virtual void v38(); virtual void v39();
    virtual void v40();
    virtual void setPosition(const vector3df& position);       // +0xa4
    virtual void v42(); virtual void v43(); virtual void v44(); virtual void v45();
    virtual void updateAbsolutePosition(bool recursive);        // +0xb8
};

class LevelObject {
public:
    enum {
        TYPE_CHARACTER = 8,
        TYPE_ROCKET = 18,
        TYPE_GRENADE = 19,
        TYPE_MOLOTOV = 20,
        TYPE_CLIMBABLE = 26
    };
    int getType() const { return s_type[objectType]; }
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22();
    virtual vector3df getPosition();                // +0x5c
    virtual void v24(); virtual void v25();
    virtual vector3df getFront();                   // +0x68
    virtual void v27();
    virtual void v28(); virtual void v29(); virtual void v30();
    virtual b2Body* getBody() const;                // +0x7c
    virtual void v32(); virtual void v33();
    virtual bool isDead() const;                    // +0x88
    virtual void v35();
    virtual void v36(); virtual void v37(); virtual void v38();
    virtual const aabbox3df& getBoundingBox();      // +0x9c
    unsigned char unknown4[0x10 - 4];
    VehicleNode* m_node;            // +0x10 (vehicles)
    unsigned char unknown14[4];
    PhysicAttributes* physics;      // +0x18
    unsigned char unknown1c[0x24 - 0x1c];
    unsigned char objectType;       // +0x24
    unsigned char unknown25[0x34 - 0x25];
    LevelObject* carrier;           // +0x34
    bool TestRay(const vector3df& start, const vector3df& direction, bool a, bool b, bool c,
                 vector3df* hit, vector3df* normal, b2Shape** shape, vector3df* lastFree);
    static const signed char s_type[];
};

class CollisionMesh;
class Character;
struct Box2DUserInfo;

class Vehicle : public LevelObject {
public:
    virtual void v40(); virtual void v41(); virtual void v42(); virtual void v43();
    virtual void v44(); virtual void v45(); virtual void v46(); virtual void v47();
    virtual void v48(); virtual void v49(); virtual void v50(); virtual void v51();
    virtual void v52(); virtual void v53(); virtual void v54(); virtual void v55();
    virtual void v56(); virtual void v57(); virtual void v58(); virtual void v59();
    virtual void v60(); virtual void v61(); virtual void v62(); virtual void v63();
    virtual void v64(); virtual void v65(); virtual void v66(); virtual void v67();
    virtual void v68(); virtual void v69(); virtual void v70(); virtual void v71();
    virtual void v72(); virtual void v73(); virtual void v74(); virtual void v75();
    virtual void v76(); virtual void v77(); virtual void v78(); virtual void v79();
    virtual void v80(); virtual void v81(); virtual void v82(); virtual void v83();
    virtual void v84(); virtual void v85(); virtual void v86(); virtual void v87();
    virtual void v88(); virtual void v89(); virtual void v90(); virtual void v91();
    virtual void v92(); virtual void v93(); virtual void v94(); virtual void v95();
    virtual void v96();
    virtual void collision(vector3df impulse, int type, Vehicle* other); // +0x184
    void playHorn();
    Wheel* getWheel(int index);
    int getWheelCount() const { return m_wheelCount; }
    bool isOnWater() const;
    bool isInWater() const;
    void persistCollision(int type);
    CollisionMesh* getCollisionMesh() { return reinterpret_cast<CollisionMesh*>(collisionMesh); }
    unsigned char unknown38[0x84 - 0x38];
    int m_wheelCount;               // +0x84
    unsigned char unknown88[0x1c9 - 0x88];
    bool explosionFlag;             // +0x1c9
    unsigned char unknown1ca[0x24c - 0x1ca];
    float m_wheelOffset;            // +0x24c
    unsigned char unknown250[0x280 - 0x250];
    Character* driver;              // +0x280
    unsigned char unknown284[0x2a4 - 0x284];
    int sensorContactCount;         // +0x2a4
    unsigned char unknown2a8[4];
    bool hornPlaying;               // +0x2ac
    unsigned char unknown2ad[0x344 - 0x2ad];
    void* m_collision;              // +0x344
    unsigned char collisionMesh[0x3a4 - 0x348]; // +0x348
    int explosionTimer;             // +0x3a4
    unsigned char unknown3a8[0x458 - 0x3a8];
    float m_roofHeight;             // +0x458
};

// Contact state of characters. The physics code reaches it through the base pointer.
class ContactStateView : public LevelObject {
public:
    unsigned char unknown38[0x3d4 - 0x38];
    bool contactFlag3d4;            // +0x3d4
    unsigned char unknown3d5[2];
    bool contactFlag3d7;            // +0x3d7
    bool contactFlag3d8;            // +0x3d8
    bool contactFlag3d9;            // +0x3d9
    unsigned char unknown3da[2];
    int contactState;               // +0x3dc
    int contactIndex;               // +0x3e0
    float contactAmount;            // +0x3e4
    unsigned char unknown3e8[0x42c - 0x3e8];
    int contactTarget;              // +0x42c
};

class Helicopter : public Vehicle {
public:
    void handleRotorCollision(LevelObject* other, b2Vec2 point, b2Shape* shape);
    void cleanupRotorCollision();
};

class Character : public LevelObject {
public:
    // Inferred override: the receiver of the climbing ray keeps its own temporary with it.
    virtual const aabbox3df& getBoundingBox();
    virtual void v40(); virtual void v41(); virtual void v42(); virtual void v43();
    virtual void v44(); virtual void v45(); virtual void v46(); virtual void v47();
    virtual void v48(); virtual void v49(); virtual void v50(); virtual void v51();
    virtual void v52(); virtual void v53(); virtual void v54(); virtual void v55();
    virtual void v56(); virtual void v57(); virtual void v58(); virtual void v59();
    virtual void v60(); virtual void v61(); virtual void v62(); virtual void v63();
    virtual void v64(); virtual void v65(); virtual void v66();
    virtual Vehicle* getVehicle() const;            // +0x10c
    virtual bool isCovered() const;                 // +0x110
    bool isCurrentPlayer() const;
    bool canClimb();
    void climb(Box2DUserInfo* data, vector3df normal);
    void hurdle(vector3df normal);
    void turnToward(const vector3df& position, bool immediately);
    void roundCorner(const vector3df& normal);
    void collisionWithVehicle(Vehicle* vehicle, vector3df velocity);
    void followWall(const vector3df& direction);
    void onBumped();
    bool isInWater() const;
    bool isInAVehicle() const;
    unsigned char unknown38[0x452 - 0x38];
    bool followsWalls;              // +0x452
    unsigned char unknown453[2];
    bool unknown455;                // +0x455
    bool enterFlags[5];             // +0x456
    unsigned char unknown45b;
    bool ignoresContacts;           // +0x45c
    bool unknown45d;                // +0x45d
    unsigned char unknown45e[0x4bc - 0x45e];
    Vehicle* m_roofVehicle;         // +0x4bc
    unsigned char unknown4c0[0x584 - 0x4c0];
    unsigned int movementFlags;     // +0x584
    unsigned char unknown588[0x6f1 - 0x588];
    bool usesEnterFlags;            // +0x6f1
};

class IMapTrackable {
public:
    virtual void p0(); virtual void p1(); virtual void p2(); virtual void p3();
    virtual void p4(); virtual void p5(); virtual void p6(); virtual void p7();
    virtual void p8(); virtual void p9(); virtual void p10(); virtual void p11();
    virtual void p12(); virtual void p13(); virtual void p14(); virtual void p15();
    virtual void p16();
    virtual Vehicle* getVehicle() const;            // +0x44
};

class Player : public IMapTrackable, public Character {
public:
    virtual void p18(); virtual void p19(); virtual void p20();
    virtual void p21(); virtual void p22(); virtual void p23(); virtual void p24();
    virtual void p25(); virtual void p26(); virtual void p27(); virtual void p28();
    virtual void p29(); virtual void p30(); virtual void p31(); virtual void p32();
    virtual void p33();
    virtual bool isCovered() const;                 // +0x88
    using IMapTrackable::getVehicle;
    static Player* s_player;
    unsigned char unknown6f8[0x718 - 0x6f8];
    float heading;                  // +0x718
};

class CameraManager {
public:
    static CameraManager* getInstance();
    const vector3df& getLookAt() const;
    const vector3df& getPosition() const;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class Rocket : public LevelObject {
public:
    void explode(bool hit);
    unsigned char unknown38[0x58 - 0x38];
    bool exploded;                  // +0x58
};

class Grenade : public LevelObject {
public:
    unsigned char unknown38[0x40 - 0x38];
    int speed;                      // +0x40
    unsigned char unknown44[0x60 - 0x44];
    bool exploded;                  // +0x60
};

class Molotov : public LevelObject {
public:
    void explode(bool hit);
    unsigned char unknown38[0x64 - 0x38];
    bool exploded;                  // +0x64
};

class GameObjectManager {
public:
    static bool isProjectile(const LevelObject* object);
    static bool isVehicle(const LevelObject* object);
    static bool isCharacter(const LevelObject* object);
    static bool isHelicopter(LevelObject* object);
    static bool isCop(LevelObject* object);
};

// Box2D callback adapters. Their first declared virtuals are defined here, so this file emits the
// three vtables. `used` emits the inline destructors, which retail keeps as WEAK copies here (kept_weak).
// Each inlines its Box2D base destructor, so only the base vtable store survives.
class ContactListener : public b2ContactListener {
public:
    __attribute__((used)) virtual ~ContactListener() {}
    virtual void Add(const b2ContactPoint* point);
    virtual void Persist(const b2ContactPoint* point);
    virtual void Remove(const b2ContactPoint* point);
    virtual void Result(const b2ContactResult* result);
};

class ContactFilter : public b2ContactFilter {
public:
    __attribute__((used)) virtual ~ContactFilter() {}
    virtual bool ShouldCollide(b2Shape* first, b2Shape* second);
};

class DestructionListener : public b2DestructionListener {
public:
    __attribute__((used)) virtual ~DestructionListener() {}
    virtual void SayGoodbye(b2Shape* shape);
    virtual void SayGoodbye(b2Joint* joint);
};

struct CollisionBodyDef;

// The leading members of the segment data that GS3DStuff.cpp defines.
class SSegmentExt {
public:
    short getType() const { return type; }
    void Hit();
    void Restore();
    short type;             // +0
    unsigned short flags;   // +2
    CollisionBodyDef* body; // +4
};

namespace glitch {
namespace video {
enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 5 };
enum E_BUFFER_READ_MAP_ACCESS { EBRMA_READ = 1 };

// Only the map state and the slot that commits a written mapping are used.
class IBuffer {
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
    virtual void commitMapped(); // slot 9
    const void* map(E_BUFFER_READ_MAP_ACCESS access) const;
    void* map(E_BUFFER_MAP_ACCESS access);
    void unmap()
    {
        unsigned int count = mapState & 0x1f;
        if (count > 1) {
            mapState = (mapState & ~0x1f) | (count - 1);
            return;
        }
        if (flags22 & 0x20)
            commitMapped();
        mapState = 0;
    }
    unsigned char unknown4[18];
    unsigned char flags22;  // +22
    unsigned char mapState; // +23: the low five bits count the mappings
};

struct SBufferStream {
    IBuffer* buffer;       // +0
    unsigned int offset;   // +4
};

struct SBatchVertexStream : SBufferStream {
    unsigned char unknown8[6];
    unsigned short stride; // +14
};

// The streams follow the header; the first one holds the positions.
struct CBatchVertexStreams {
    SBatchVertexStream* begin() { return reinterpret_cast<SBatchVertexStream*>(this + 1); }
    unsigned char unknown0[20];
};
} // namespace video
} // namespace glitch

class MeshBuffer : public glitch::IReferenceCounted {
public:
    glitch::video::CBatchVertexStreams* streams; // +8
    glitch::video::SBufferStream indices;   // +12
};

// One merged piece of a batch buffer.
struct BatchSegmentRef {
    int buffer;
    int index;
};

struct BatchSegment {
    BatchSegmentRef** refs;     // +0
    int refIndex;               // +4
    int unknown8;
    aabbox3df* box;             // +12
    unsigned char unknown16[16];
    bool visible;               // +32
    unsigned char unknown33[3];
    unsigned short firstVertex; // +36
    unsigned short endVertex;   // +38
};

struct BatchBuffer {
    MeshBuffer* buffer;          // +0
    unsigned char unknown4[8];
    unsigned short firstSegment; // +12
    unsigned char unknown14[6];
};

class BatchMesh : public glitch::IReferenceCounted {
public:
    char* segments; // +8
    char unknown12[8];
    BatchSegmentRef* refs; // +20
    char unknown24[8];
    BatchBuffer* buffers; // +32
    char unknown36[76];
    int segmentStride; // +112
    BatchSegment* getSegment(int index) const
    {
        const BatchSegmentRef& ref = refs[index];
        return reinterpret_cast<BatchSegment*>(
            segments + (buffers[ref.buffer].firstSegment + ref.index) * segmentStride);
    }
    MeshBuffer* getMeshBuffer(const BatchSegment* segment) const
    {
        return buffers[(*segment->refs)[segment->refIndex].buffer].buffer;
    }
    SSegmentExt* getExt(int index) const
    {
        return *reinterpret_cast<SSegmentExt**>(segments + segmentStride * index + 44);
    }
};

template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : p(0) {}
    intrusive_ptr(T* pointer) : p(pointer)
    {
        if (p)
            p->grab();
    }
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    intrusive_ptr& operator=(T* pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* const old = p;
        p = other.p;
        other.p = old;
    }
    intrusive_ptr(const intrusive_ptr& other) : p(other.p)
    {
        if (p)
            p->grab();
    }
    ~intrusive_ptr()
    {
        if (p)
            p->drop();
    }
    T* operator->() const { return p; }
private:
    T* p;
};

class BatchSceneNode {
public:
    const glitch::scene::CBatchMesh* batchMesh() const { return reinterpret_cast<const glitch::scene::CBatchMesh*>(mesh); }
    unsigned char unknown0[300];
    BatchMesh* mesh;                // +0x12c
};

class GS3DStuff {
public:
    static BatchSceneNode* s_batchSceneNode;
    static std::vector<Vehicle*, GameAllocator<Vehicle*> > s_vehicles;
    static intrusive_ptr<BatchMesh> s_batchMesh;
    static void draw3DLineBuffered(const vector3df& start, const vector3df& end,
                                   glitch::video::SColor color);
};

extern bool gDebugCollision;

// A cleared word, the tracked shape at +4, two vectors at +16, the segment index at +40, a
// table of 200 vectors and its cleared count at +0x98c.
class DestructibleInfo {
public:
    DestructibleInfo();
    ~DestructibleInfo();
    void Init();
    void Deinit();
    void Hit();

    void update(unsigned int elapsed);

    b2Shape* staticShape;         // +0
    b2Shape* shape;               // +4
    b2Vec2 velocity;              // +8
    vector3df push;               // +16
    vector3df movement;           // +28
    int segmentIndex;             // +40
    vector3df points[200];        // +44
    int count;                    // +0x98c
};

struct PairNode;

struct ManagedPairList {
    ManagedPairList() : next(this), prev(this) {}
    PairNode* end() { return reinterpret_cast<PairNode*>(this); }
    PairNode* begin();
    PairNode* erase(PairNode* node);
    ManagedPairList* next;
    ManagedPairList* prev;
};

typedef std::pair<b2Shape*, b2Shape*> ShapePair;

// The manager starts with an STLport map<pair<b2Shape*, b2Shape*>, pair<...> >.
class CappingCollisionManager {
public:
    bool pairExist(b2Shape* first, b2Shape* second);
    bool shouldCollide(b2Shape* first, b2Shape* second);
    void removePair(b2Shape* first, b2Shape* second);
    void addPair(b2Shape* first, b2Shape* second);
    bool isGoodPair(b2Shape* first, b2Shape* second);
    std::pair<b2Shape*, b2Shape*> arrange(b2Shape* first, b2Shape* second);
private:
    std::map<ShapePair, ShapePair> pairs; // +0
};

// Body user data of a static collision polygon: a slope marker (999999 when the polygon is
// a flat ground piece), the four corner heights and the batch segment it came from.
struct Box2DUserInfo {
    Box2DUserInfo(LevelObject* owner, float minimum, float maximum, float unknown12,
                  float unknown16, bool unknown20, void* segmentIndex, float third, float fourth);
    ~Box2DUserInfo();
    static void Free(void* pointer);
    static void operator delete(void* pointer) { Free(pointer); }
    LevelObject* owner;
    unsigned char before8[8 - 4];
    float height;                   // +8
    float first;                    // +12
    float second;                   // +16
    unsigned char before24[24 - 20];
    int segmentIndex;               // +24, -1 without a batch segment
    float third;                    // +28
    float fourth;                   // +32
};

struct GroundBody {
    void* vtable;
    b2Vec2 position;                // +4
    unsigned char before90[144 - 12];
    Box2DUserInfo* heights;
};

// Partial view: vertices +88, count +184.
class b2PolygonShape : public b2Shape {
public:
    const b2Vec2* getVertices() const { return vertices; }
    unsigned char before38[56 - 44];
    b2OBB obb;                      // +0x38
    b2Vec2 vertices[12];
    int vertexCount;
};

// Shapes +0/+4, boxes +8/+32, flags +56..+58.
class ManagedBroadPhasePair {
public:
    ManagedBroadPhasePair(b2Shape* shapeA, aabbox3df boxA, b2Shape* shapeB, aabbox3df boxB,
                          bool flagA, bool flagB, bool flagC);
    ~ManagedBroadPhasePair();
    void updateAABB();
    bool isIntersecting2D();
    bool isIntersectingZ();
    float getGroundHeight(const vector3df& point);
    float PointCollisionDistance(vector3df point);
    vector3df GetStaticCollisionNormal();

    b2PolygonShape* shapeA; // +0
    b2PolygonShape* shapeB; // +4
    aabbox3df boxA;     // +8
    aabbox3df boxB;     // +32
    bool flagA;         // +56
    bool flagC;         // +57
    bool flagB;         // +58
};

struct PairNode {
    PairNode* next;
    PairNode* prev;
    ManagedBroadPhasePair pair;
};

inline PairNode* ManagedPairList::begin() { return reinterpret_cast<PairNode*>(this)->next; }

inline PairNode* ManagedPairList::erase(PairNode* node)
{
    PairNode* next = node->next;
    PairNode* prev = node->prev;
    prev->next = next;
    next->prev = prev;
    node->pair.~ManagedBroadPhasePair();
    CustomFree(node, 0);
    return next;
}

namespace glitch {
namespace video {
struct MappedBuffer {
    unsigned char unknown0[12];
    char* data; // +12
};

struct SVertexStream {
    MappedBuffer* buffer;  // +0
    unsigned int offset;   // +4
    unsigned char unknown8[6];
    unsigned short stride; // +14
};

// The streams follow the header; the first one holds the positions.
class CVertexStreams {
public:
    const SVertexStream* begin() const { return reinterpret_cast<const SVertexStream*>(this + 1); }
    mutable int referenceCount; // +0
    unsigned char unknown4[4];
    unsigned int vertexCount;   // +8
    unsigned char unknown12[8];
};
} // namespace video
} // namespace glitch

namespace boost {
template <class T> class intrusive_ptr {
public:
    explicit intrusive_ptr(T* pointer) : px(pointer)
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            px->drop();
    }
    T* get() const { return px; }
    T* operator->() const { return px; }
private:
    T* px;
};

// This destructor stays out of line in retail.
template <> class intrusive_ptr<const glitch::video::CVertexStreams> {
public:
    intrusive_ptr(const glitch::video::CVertexStreams* pointer) : px(pointer)
    {
        if (px)
            ++px->referenceCount;
    }
    ~intrusive_ptr();
    const glitch::video::CVertexStreams* operator->() const { return px; }
private:
    const glitch::video::CVertexStreams* px;
};
} // namespace boost

namespace glitch {
namespace scene {
class CMeshBuffer : public IReferenceCounted {
public:
    boost::intrusive_ptr<const video::CVertexStreams> getVertexStreams() const { return streams; }
    unsigned int getVertexCount() const { return getVertexStreams()->vertexCount; }
    video::CVertexStreams* streams;    // +8
    video::MappedBuffer* indexBuffer;  // +12
    unsigned int indexOffset;          // +16
    int indexCount;                    // +20
    unsigned char unknown24[10];
    unsigned short primitiveType;      // +34: 6 is a triangle list
};

class IMesh {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual int getMeshBufferCount() const;                               // +16
    virtual boost::intrusive_ptr<CMeshBuffer> getMeshBuffer(int i) const; // +20
};
} // namespace scene
} // namespace glitch

// Three GameAllocator vectors of 12-byte elements (+0, +12, +24) and the bounding box
// (+36 minimum, +48 maximum). The element type has a trivial user destructor, so the
// vector destructors keep their element loops; it is read as a vector3d.
struct CollisionVertex {
    ~CollisionVertex() {}
    vector3df& value() { return *reinterpret_cast<vector3df*>(this); }
    const vector3df& value() const { return *reinterpret_cast<const vector3df*>(this); }
    float X, Y, Z;
};

class CollisionMesh {
public:
    struct Triangle {
        Triangle() {}
        Triangle(int first, int second, int third) : a(first), b(second), c(third) {}
        ~Triangle() {}
        int a, b, c;
    };
    void setMesh(boost::intrusive_ptr<glitch::scene::IMesh> mesh);
    CollisionMesh();
    ~CollisionMesh();
    const aabbox3df& getAABB() const;
    void transform(const glitch::core::CMatrix4<float>& matrix);
    bool intersectRayTriangle(const vector3df& origin, const vector3df& direction,
                              unsigned int triangle, float& t, vector3df& hit) const;
    bool intersectLine(const line3df& line, float& outT, vector3df& outPoint) const;
private:
    GameVector<CollisionVertex> vertices;      // +0x00
    GameVector<CollisionVertex> transformed;   // +0x0c
    GameVector<Triangle> triangles;            // +0x18
    aabbox3df box;                       // +0x24
};

struct HeightmapVertex {
    short x, y, z;
};

// 208-byte per-slot physics record.
class PhysicInfo {
public:
    // Header inline; retail keeps the WEAK out-of-line copy at 0x2a51a0 that the
    // PhysicAttributes constructor's array new calls (-finline-limit=72 keeps it
    // out of line, as in retail).
    PhysicInfo()
    {
        lowSentinel = -999999.0f;
        position.Z = 999999.0f;
        for (int i = 0; i < 12; ++i)
            bodies[i] = 0;
        Reset(0);
    }
    ~PhysicInfo() {}
    void Reset(b2World* world);
    unsigned short region;     // +0
    unsigned short surface;    // +2
    vector3df vertex0;         // +4
    vector3df vertex1;         // +16
    vector3df vertex2;         // +28
    vector3df normal;          // +40
    bool active;               // +52
    vector3df position;        // +56: Z (+64) is the 999999 height sentinel
    vector3df lastPosition;    // +68
    unsigned short pathEdge;   // +80, 0xffff without a path
    unsigned short pathSurface; // +82
    unsigned short pathRegion; // +84
    unsigned short lane;       // +86, counted from 1
    bool enteringIntersection; // +88
    b2Body* bodies[12];        // +92
    bool onGround;             // +140
    bool wasOnGround;          // +141
    float minHeight;           // +144
    float maxHeight;           // +148
    vector3df offset;          // +152
    vector3df planeNormal;     // +164
    vector3df vector176;       // +176
    vector3df vector188;       // +188
    bool unknown200;           // +200
    float lowSentinel;         // +204
};

// Path search node. Nodes are compared by triangle and region only.
struct AStarNode {
    AStarNode()
        : surface(0xffff), region(0xffff), parentSurface(0xffff), parentRegion(0xffff), cost(0.0f),
          pathCost(0.0f), unknown16(0), unknown18(0), unknown20(0xffff)
    {
    }
    AStarNode(unsigned short surface, unsigned short region)
        : surface(surface), region(region) {}
    AStarNode(unsigned short surface, unsigned short region, unsigned short parentSurface,
              unsigned short parentRegion, float pathCost, float heuristic)
        : surface(surface), region(region), parentSurface(parentSurface),
          parentRegion(parentRegion), cost(pathCost + heuristic), pathCost(pathCost),
          unknown16(0), unknown18(0), unknown20(0xffff) {}
    ~AStarNode() {}
    bool operator==(const AStarNode& other) const
    {
        return surface == other.surface && region == other.region;
    }
    unsigned short surface;       // +0
    unsigned short region;        // +2
    unsigned short parentSurface; // +4
    unsigned short parentRegion;  // +6
    float cost;                   // +8, path cost plus squared distance to the target
    float pathCost;               // +12
    unsigned short unknown16;
    unsigned short unknown18;
    unsigned short unknown20;     // +20
};

// STLport vector<AStarNode, GameAllocator<AStarNode> > operations used by the path search.
class AStarList : public GameVectorBase<AStarNode> {
public:
    typedef ReverseIterator<AStarNode*> reverse_iterator;
    ~AStarList() { stlp_std::_Destroy_Range(rbegin(), rend()); }
    reverse_iterator rbegin() { return reverse_iterator(end()); }
    reverse_iterator rend() { return reverse_iterator(begin()); }
    AStarNode* begin() { return start; }
    const AStarNode* begin() const { return start; }
    AStarNode* end() { return finish; }
    const AStarNode* end() const { return finish; }
    size_t size() const { return static_cast<size_t>(end() - begin()); }
    AStarNode& operator[](size_t index) { return *(begin() + index); }
    const AStarNode& operator[](size_t index) const { return *(begin() + index); }
    void push_back(const AStarNode& value)
    {
        if (finish != endOfStorage) {
            stlp_std::_Copy_Construct(finish, value);
            ++finish;
        } else {
            _M_insert_overflow(finish, value, std::__false_type(), 1, true);
        }
    }
    void _M_insert_overflow(AStarNode* position, const AStarNode& value, const std::__false_type&,
                            size_t fillLength, bool atEnd = false)
    {
        _M_insert_overflow_aux(position, value, std::__false_type(), fillLength, atEnd);
    }
    void _M_clear_after_move()
    {
        stlp_std::_Destroy_Range(rbegin(), rend());
        this->deallocate(start, endOfStorage - start);
    }
    // GCC specialises the next two for a count of 1, as retail's build did.
    void _M_insert_overflow_aux(AStarNode* position, const AStarNode& value,
                                const std::__false_type&, size_t fillLength, bool atEnd);
    void _M_fill_insert_aux(AStarNode* position, size_t count, const AStarNode& value,
                            const std::__false_type&);
    bool _M_is_inside(const AStarNode& value) const { return &value >= start && &value < finish; }
    void fillInsert(AStarNode* position, size_t count, const AStarNode& value)
    {
        if (count != 0) {
            if (static_cast<size_t>(endOfStorage - finish) >= count)
                _M_fill_insert_aux(position, count, value, std::__false_type());
            else
                _M_insert_overflow(position, value, std::__false_type(), count);
        }
    }
    AStarNode* insert(AStarNode* position, const AStarNode& value)
    {
        const size_t index = position - begin();
        fillInsert(position, 1, value);
        return begin() + index;
    }
    void erase(AStarNode* position)
    {
        if (position + 1 != end())
            stlp_priv::__copy(position + 1, finish, position, std::random_access_iterator_tag(),
                              static_cast<int*>(0));
        --finish;
        stlp_std::_Destroy(finish);
    }
    AStarNode* erase(AStarNode* first, AStarNode* last)
    {
        if (first == last)
            return first;
        AStarNode* const newFinish = stlp_priv::__copy(
            last, finish, first, std::random_access_iterator_tag(), static_cast<int*>(0));
        stlp_std::_Destroy_Range(newFinish, finish);
        finish = newFinish;
        return first;
    }
    void clear() { erase(begin(), end()); }
    int find(const AStarNode& key) const
    {
        for (int i = 0; static_cast<size_t>(i) < size(); ++i) {
            if ((*this)[i] == key)
                return i;
        }
        return -1;
    }
};

// One spawn position taken from a triangle of the navigation heightmap.
struct SpawnPointInfo {
    SpawnPointInfo()
        : surface(0), triangle(0), position(glitch::core::noInit), rotation(glitch::core::noInit)
    {
        __builtin_memset(this, 0, sizeof(*this));
    }
    unsigned char surface;             // +0
    unsigned char laneCount;           // +1
    unsigned short triangle;           // +2
    short linkedId;                    // +4
    vector3df position;                // +8
    glitch::core::quaternion rotation; // +20
    void* owner;                       // +36
    void* link;                        // +40
};

inline void AStarList::_M_insert_overflow_aux(AStarNode* position, const AStarNode& value,
                                              const std::__false_type&, size_t fillLength,
                                              bool atEnd)
{
    const size_t oldSize = size();
    const size_t length = oldSize + stlp_std::max(oldSize, fillLength);
    AStarNode* const newStart = static_cast<AStarNode*>(CustomAlloc(length * sizeof(AStarNode)));
    AStarNode* newFinish = stlp_std::__ucopy(start, position, newStart);
    if (fillLength == 1) {
        stlp_std::_Copy_Construct(newFinish, value);
        ++newFinish;
    } else {
        newFinish = stlp_std::__uninitialized_fill_n(newFinish, fillLength, value);
    }
    if (!atEnd)
        newFinish = stlp_std::__ucopy(position, finish, newFinish);
    _M_clear_after_move();
    start = newStart;
    finish = newFinish;
    endOfStorage = newStart + length;
}

inline void AStarList::_M_fill_insert_aux(AStarNode* position, size_t count, const AStarNode& value,
                                          const std::__false_type&)
{
    if (_M_is_inside(value)) {
        AStarNode copy = value;
        _M_fill_insert_aux(position, count, copy, std::__false_type());
        return;
    }
    AStarNode* const oldFinish = finish;
    const size_t elementsAfter = oldFinish - position;
    if (elementsAfter > count) {
        stlp_std::__ucopy(finish - count, finish, finish);
        finish += count;
        stlp_priv::__copy_backward(position, oldFinish - count, oldFinish,
                                   std::random_access_iterator_tag(), static_cast<int*>(0));
        stlp_std::fill(position, position + count, value);
    } else {
        finish = stlp_std::__uninitialized_fill_n(finish, count - elementsAfter, value);
        stlp_std::__ucopy(position, oldFinish, finish);
        finish += elementsAfter;
        stlp_std::fill(position, oldFinish, value);
    }
}

class PhysicAttributes {
public:
    ~PhysicAttributes();
    PhysicAttributes(int count, b2Body* body, bool pooled);
    // Header inline; retail keeps the WEAK copy at 0x2a2ff0 that GetPathPos calls.
    // `used` keeps GCC from inlining those calls.
    __attribute__((used)) static vector3df GetHeightmapPosition(int row, int column)
    {
        const unsigned short index = s_heightmapIndex[row][column];
        const short* position = &reinterpret_cast<const short*>(s_heightmapPosition)[index * 3];
        return vector3df(position[0] * 4, position[1] * 4, position[2]);
    }
    void ResetPlaneGrounds();
    void ClearBroadPhasePairs();
    glitch::scene::ISceneNode* GetSceneNodeFromID(glitch::scene::ISceneNode* node, int id);
    static bool SegmentsIntersect(const vector3df& a, const vector3df& b,
                                  const vector3df& c, const vector3df& d);
    static bool IntersectRayTriangle(const vector3df& origin, const vector3df& direction,
                                     const vector3df& v0, const vector3df& v1,
                                     const vector3df& v2, float* t, vector3df* point);
    static bool IntersectRayCapping(const vector3df& origin, const vector3df& direction,
                                    b2PolygonShape* shape, Box2DUserInfo* info, float* t,
                                    vector3df* point, vector3df* normal);
    void Update(int elapsed);
    void StartIntersectionTimer();
    void SetIsOnGround(int slot, bool value);
    int GetPhysicInfoCount();
    void ResetPhysicInfo();
    static void InitWorld();
    float GetWaterHeight(const vector3df& position);
    static void Clean();
    static void UpdateManagedBroadPhase();
    static float getCarHeight(const vector3df& position, float top, Vehicle* vehicle, float bottom);
    void SetPhysicInfo(const PhysicAttributes& other, int sourceIndex, int targetIndex);
    void AddCollisionShapes(int slot, unsigned short vertex);
    AStarNode FindLowerCostNode(std::vector<AStarNode, GameAllocator<AStarNode> >* nodes,
                                int* index);
    static void CleanWorld();
    static void FillPointsFromZone(int type, const aabbox3df& zone,
                                   std::vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> >& points);
    void UpdateEdgesCollisions(int index);
    static vector3df GetTriCenter(unsigned short material, unsigned short triangle);
    static vector3df GetRandomDestination(unsigned short material, unsigned short& surface,
                                          const vector3df& origin, float minimum, float maximum);
    void Init(unsigned short region, unsigned short surface, const vector3df& position);
    vector3df GetPathPos(int index);
    float GetHeight(int slot, const vector3df& position, bool crossing, bool exact);
    void SetHeightAttributes(const vector3df& position, PhysicInfo& info);
    float GetHeight(const vector3df& position, float range, int slot, bool exact);
    float GetHeightFrom(int source, float range, const vector3df& position, int slot);
    vector3df GetNextRandomPos(int slot, int mode, vector3df position);
    void AddDynamicCollisionShapes(unsigned short key);
    void UpdateDynamicCollisions();
    void AddCollisionForTri(unsigned short region, unsigned short surface, vector3df normal,
                            unsigned short a, unsigned short b, unsigned short c);
    float IntersectSegmentWithHeightMap(const vector3df& start, const vector3df& end,
                                        vector3df* point, vector3df* normal);
    bool IntersectSegmentWithHeightMap(PhysicInfo& info, const plane3df& plane,
                                       const vector3df& start, const vector3df& end,
                                       vector3df* point, vector3df* normal);

    void ComputeShortestPath(int slot, int mode, vector3df source, vector3df target, float unused);

    static void LoadArrays(const char* path);

    static int MATERIAL_TYPE_ROAD;
    static int MATERIAL_TYPE_SIDEWALK;
    static int MATERIAL_TYPE_PARK;
    static int MATERIAL_TYPE_BUILDING_BASE;
    static int MATERIAL_TYPE_INTERSECTION;
    static int MATERIAL_TYPE_CLIFF;
    static int MATERIAL_TYPE_WATER;
    static int MATERIAL_TYPE_DEATH_WATER;
    static unsigned short s_currentUsed;
    static unsigned char s_PoolID[50] __attribute__((aligned(4)));
    static b2World* s_world;
    static ContactListener* s_contactListener;
    static ContactFilter* s_contactFilter;
    static DestructionListener* s_destructionListener;
    static b2Body* s_groundBody;
    static DestructibleInfo s_destructibleInfos[5];
    static ManagedPairList* s_managedBroadPhasePairList;
    static float s_waterDt;
    static int s_meshBufferCnt;
    static unsigned short*** s_neighbors;
    static unsigned short*** s_overlapping;
    static unsigned short** s_overlappingCnt;
    static unsigned char** s_neighborsWrongWay;
    static unsigned short* s_neighborsCnt;
    static unsigned short* s_cliffVertexKeyMap;
    static unsigned short* s_cliffTriMap;
    static unsigned short** s_heightmapIndex;
    static HeightmapVertex* s_heightmapPosition;
    static float** s_nodeCost;
    static unsigned short m_AStarStatusIncrement;
    static std::vector<vector3df, GameAllocator<vector3df> > s_transformedVector3D;

    int m_poolId;               // +0x00
    b2Body* m_body;             // +0x04
    float m_waterLevel;         // +0x08: also the ground height
    float m_minHeight;          // +0x0c
    float m_maxHeight;          // +0x10
    vector3df m_up;             // +0x14
    GameVectorBase<b2Body*> m_dynamicBodies; // +0x20
    bool m_dirty;               // +0x2c
    PhysicInfo* m_infos;        // +0x30
    int m_infoCount;            // +0x34
    int m_timer;                // +0x38: also the plane ground index
    AStarList m_path;            // +0x3c
    vector3df m_pathTarget;     // +0x48
    int m_pathLength;           // +0x54
};

// An open file of the device's file system; only the read slot is used here.
class ReadFile {
public:
    virtual ~ReadFile();
    virtual void slot2();
    virtual int read(void* buffer, unsigned int size); // slot 3
};

class FileSystem {
public:
    virtual ~FileSystem();
    virtual void slot2();
    virtual ReadFile* open(const char* path); // slot 3
};

namespace glitch {
namespace scene {
class CSceneManager {
public:
    void notifyVisibilityChanged();
};
}
}

struct Device {
    unsigned char unknown0[28];
    glitch::scene::CSceneManager* sceneManager; // +28
    unsigned char unknown32[52 - 32];
    FileSystem* fileSystem; // +52
};

class Application {
public:
    static Application* GetInstance();
    intrusive_ptr<BatchMesh> getBatchMesh() const { return GS3DStuff::s_batchMesh; }
    unsigned char unknown0[0x179bc];
    Device* device; // +0x179bc
};

struct MemBlock;
MemBlock* StartBlock(unsigned int size, char* buffer);
void EndBlock(MemBlock* block);

// ---------------------------------------------------------------------------
// Data of this file, in retail .bss order. The material indices other than the road's are
// initialised data; they stay declared only.

static int numContacts;

int PhysicAttributes::s_meshBufferCnt;
unsigned short*** PhysicAttributes::s_neighbors;
unsigned short*** PhysicAttributes::s_overlapping;
unsigned short** PhysicAttributes::s_overlappingCnt;
unsigned char** PhysicAttributes::s_neighborsWrongWay;
unsigned short* PhysicAttributes::s_neighborsCnt;
unsigned short* PhysicAttributes::s_cliffVertexKeyMap;
unsigned short* PhysicAttributes::s_cliffTriMap;
unsigned short** PhysicAttributes::s_heightmapIndex;
HeightmapVertex* PhysicAttributes::s_heightmapPosition;
ContactListener* PhysicAttributes::s_contactListener;
ContactFilter* PhysicAttributes::s_contactFilter;
DestructionListener* PhysicAttributes::s_destructionListener;
b2World* PhysicAttributes::s_world;
b2Body* PhysicAttributes::s_groundBody;
unsigned short PhysicAttributes::m_AStarStatusIncrement;
float** PhysicAttributes::s_nodeCost;
int PhysicAttributes::MATERIAL_TYPE_ROAD;
// The unit is built with -fno-data-sections, so each initialised object names the section that places it.
#define DATA_SECTION(mangled) __attribute__((section(".data." #mangled)))
int PhysicAttributes::MATERIAL_TYPE_SIDEWALK DATA_SECTION(_ZN16PhysicAttributes22MATERIAL_TYPE_SIDEWALKE) = 1;
int PhysicAttributes::MATERIAL_TYPE_PARK DATA_SECTION(_ZN16PhysicAttributes18MATERIAL_TYPE_PARKE) = 2;
int PhysicAttributes::MATERIAL_TYPE_BUILDING_BASE DATA_SECTION(_ZN16PhysicAttributes27MATERIAL_TYPE_BUILDING_BASEE) = 3;
int PhysicAttributes::MATERIAL_TYPE_INTERSECTION DATA_SECTION(_ZN16PhysicAttributes26MATERIAL_TYPE_INTERSECTIONE) = 4;
int PhysicAttributes::MATERIAL_TYPE_CLIFF DATA_SECTION(_ZN16PhysicAttributes19MATERIAL_TYPE_CLIFFE) = 5;
int PhysicAttributes::MATERIAL_TYPE_WATER DATA_SECTION(_ZN16PhysicAttributes19MATERIAL_TYPE_WATERE) = 6;
int PhysicAttributes::MATERIAL_TYPE_DEATH_WATER DATA_SECTION(_ZN16PhysicAttributes25MATERIAL_TYPE_DEATH_WATERE) = 7;
unsigned char PhysicAttributes::s_PoolID[50];
unsigned short PhysicAttributes::s_currentUsed;
DestructibleInfo PhysicAttributes::s_destructibleInfos[5];
ManagedPairList* PhysicAttributes::s_managedBroadPhasePairList;
std::vector<vector3df, GameAllocator<vector3df> > PhysicAttributes::s_transformedVector3D;
float PhysicAttributes::s_waterDt;

enum { kNoSurface = 0x5ffd };

vector3df GetCenterPos(int triangleList, int first);

static inline float absoluteValue(float value) { return __builtin_fabsf(value); }

template <class T> static inline void cleanPhysicArray(T*& array)
{
    if (array)
        delete[] array;
    array = 0;
}

static inline vector3df heightmapVertex(int region, int index)
{
    const HeightmapVertex& vertex =
        PhysicAttributes::s_heightmapPosition[PhysicAttributes::s_heightmapIndex[region][index]];
    vector3df result;
    result.Y = vertex.y * 4;
    result.Z = vertex.z;
    result.X = vertex.x * 4;
    return result;
}

static inline LevelObject* ShapeOwner(const b2Shape* shape)
{
    const PhysicsBodyData* data = static_cast<const PhysicsBodyData*>(shape->GetBody()->GetUserData());
    return data ? data->owner : 0;
}

// ---------------------------------------------------------------------------
// Functions, in retail address order

bool CappingCollisionManager::pairExist(b2Shape* first, b2Shape* second)
{
    ShapePair key(first, second);
    return !(pairs.find(key) == pairs.end());
}

bool CappingCollisionManager::shouldCollide(b2Shape*, b2Shape*)
{
    return true;
}

ManagedBroadPhasePair::ManagedBroadPhasePair(b2Shape* a, aabbox3df aBox, b2Shape* b, aabbox3df bBox,
                                             bool first, bool second, bool third)
{
    shapeA = static_cast<b2PolygonShape*>(a);
    boxA = aBox;
    shapeB = static_cast<b2PolygonShape*>(b);
    boxB = bBox;
    flagA = first;
    flagB = second;
    flagC = third;
}

ManagedBroadPhasePair::~ManagedBroadPhasePair() {}

// Each pair member's Box2D AABB is converted to world units (x100) and grown by a
// 10-unit margin; the Z range comes from the owner's own bounding box.
void ManagedBroadPhasePair::updateAABB()
{
    const PhysicsBodyData* data1 = static_cast<const PhysicsBodyData*>(shapeA->GetBody()->GetUserData());
    const PhysicsBodyData* data2 = static_cast<const PhysicsBodyData*>(shapeB->GetBody()->GetUserData());
    if (data1->owner) {
        const aabbox3df& bounds = data1->owner->getBoundingBox();
        const float minZ = bounds.MinEdge.Z;
        const float maxZ = bounds.MaxEdge.Z;
        b2AABB aabb;
        shapeA->ComputeAABB(&aabb, shapeA->GetBody()->GetXForm());
        boxA = aabbox3df(
            vector3df(aabb.lowerBound.x * 100.0f - 10.0f, aabb.lowerBound.y * 100.0f - 10.0f, minZ),
            vector3df(aabb.upperBound.x * 100.0f + 10.0f, aabb.upperBound.y * 100.0f + 10.0f, maxZ));
    }
    if (data2->owner) {
        const aabbox3df& bounds = data2->owner->getBoundingBox();
        const float minZ = bounds.MinEdge.Z;
        const float maxZ = bounds.MaxEdge.Z;
        b2AABB aabb;
        shapeB->ComputeAABB(&aabb, shapeB->GetBody()->GetXForm());
        boxB = aabbox3df(
            vector3df(aabb.lowerBound.x * 100.0f - 10.0f, aabb.lowerBound.y * 100.0f - 10.0f, minZ),
            vector3df(aabb.upperBound.x * 100.0f + 10.0f, aabb.upperBound.y * 100.0f + 10.0f, maxZ));
    }
}

bool ManagedBroadPhasePair::isIntersecting2D()
{
    const aabbox3df a = boxA;
    const aabbox3df b = boxB;
    return a.MinEdge.X <= b.MaxEdge.X && a.MinEdge.Y <= b.MaxEdge.Y
        && a.MaxEdge.X >= b.MinEdge.X && a.MaxEdge.Y >= b.MinEdge.Y;
}

// Height of the static triangle under a point, by barycentric interpolation of its corner heights.
float ManagedBroadPhasePair::getGroundHeight(const vector3df& point)
{
    b2PolygonShape* ground = shapeA;
    GroundBody* body = reinterpret_cast<GroundBody*>(ground->body);
    Box2DUserInfo* heights = body->heights;
    const b2Vec2* vertices = ground->getVertices();
    b2Vec2 a = body->position + vertices[0];
    b2Vec2 b = body->position + vertices[1];
    b2Vec2 c = body->position + vertices[2];
    const float base = heights->first;
    b2Vec2 edge = b - a;
    b2Vec2 side = a - c;
    float inv = 1.0f / (-side.y * edge.x + edge.y * side.x);
    float lambda = ((point.X - c.x) * (c.y - a.y) - (c.x - a.x) * (point.Y - c.y)) * inv;
    float mu = ((point.X - b.x) * (b.y - c.y) - (b.x - c.x) * (point.Y - b.y)) * inv;
    return heights->first + (heights->second - base) * lambda
        - (base - heights->third) * (1.0f - lambda - mu);
}

void DestructibleInfo::Init()
{
    staticShape = 0;
    shape = 0;
    segmentIndex = -1;
    count = 0;
}

DestructibleInfo::DestructibleInfo() : staticShape(0), shape(0), segmentIndex(-1), count(0)
{
    Init();
}

void DestructibleInfo::Deinit() {}

DestructibleInfo::~DestructibleInfo()
{
    Deinit();
}

void ContactListener::Result(const b2ContactResult*) {}

void DestructionListener::SayGoodbye(b2Joint*) {}

void PhysicAttributes::ClearBroadPhasePairs()
{
    for (int i = 0; i < m_infoCount; ++i) {
        PhysicInfo& plane = m_infos[i];
        plane.planeNormal.X = 0.0f;
        plane.planeNormal.Y = 0.0f;
        plane.planeNormal.Z = 0.0f;
    }
}

void PhysicAttributes::ResetPlaneGrounds()
{
    for (int i = 0; i < m_infoCount; ++i) {
        m_infos[i].minHeight = -999999.0f;
        m_infos[i].maxHeight = 999999.0f;
        PhysicInfo& plane = m_infos[i];
        plane.planeNormal.X = 0.0f;
        plane.planeNormal.Y = 0.0f;
        plane.planeNormal.Z = 0.0f;
    }
    m_minHeight = -999999.0f;
    m_maxHeight = 999999.0f;
    m_up.X = 0.0f;
    m_up.Y = 0.0f;
    m_up.Z = 1.0f;
    m_waterLevel = 0.0f;
}

glitch::scene::ISceneNode* PhysicAttributes::GetSceneNodeFromID(glitch::scene::ISceneNode* node, int id)
{
    glitch::scene::ChildIterator child = node->childrenBegin();
    if (node->getID() == id)
        return node;
    for (; child != node->childrenEnd(); ++child) {
        glitch::scene::ISceneNode* found = GetSceneNodeFromID(*child, id);
        if (found)
            return found;
    }
    return 0;
}

bool PhysicAttributes::SegmentsIntersect(const vector3df& a, const vector3df& b,
                                         const vector3df& c, const vector3df& d)
{
    if (a.X == b.X && a.Y == b.Y)
        return false;
    if (c.X == d.X && c.Y == d.Y)
        return false;
    const float denominator = (d.Y - c.Y) * (b.X - a.X) - (d.X - c.X) * (b.Y - a.Y);
    const float numeratorA = (d.X - c.X) * (a.Y - c.Y) - (d.Y - c.Y) * (a.X - c.X);
    const float numeratorB = (b.X - a.X) * (a.Y - c.Y) - (b.Y - a.Y) * (a.X - c.X);
    if (denominator == 0.0f)
        return !(numeratorA != 0.0f || numeratorB != 0.0f);
    const float u = numeratorA / denominator;
    const float v = numeratorB / denominator;
    return u >= 0.0f && u <= 1.0f && v >= 0.0f && v <= 1.0f;
}

void PhysicAttributes::Update(int elapsed)
{
    if (m_timer > 0)
        m_timer -= elapsed;
}

void PhysicAttributes::StartIntersectionTimer()
{
}

void PhysicAttributes::SetIsOnGround(int slot, bool value)
{
    m_infos[slot].wasOnGround = m_infos[slot].onGround;
    m_infos[slot].onGround = value;
}

int PhysicAttributes::GetPhysicInfoCount()
{
    return m_infoCount;
}

CollisionMesh::CollisionMesh()
{
    box.MinEdge.X = 3.40282347e+38f;
    box.MinEdge.Y = 3.40282347e+38f;
    box.MinEdge.Z = 3.40282347e+38f;
    box.MaxEdge.X = -3.40282347e+38f;
    box.MaxEdge.Y = -3.40282347e+38f;
    box.MaxEdge.Z = -3.40282347e+38f;
}

// Transforms every local vertex into the world-space vertex array and rebuilds the
// bounding box from the transformed points.
void CollisionMesh::transform(const glitch::core::CMatrix4<float>& matrix)
{
    box.MinEdge.X = 3.40282347e+38f;
    box.MinEdge.Y = 3.40282347e+38f;
    box.MinEdge.Z = 3.40282347e+38f;
    box.MaxEdge.X = -3.40282347e+38f;
    box.MaxEdge.Y = -3.40282347e+38f;
    box.MaxEdge.Z = -3.40282347e+38f;
    for (unsigned int i = 0; i < vertices.size(); ++i) {
        matrix.transformVect(transformed[i].value(), vertices[i].value());
        box.addInternalPoint(transformed[i].value());
    }
}

const aabbox3df& CollisionMesh::getAABB() const
{
    return box;
}

// Plane/box overlap test of the Akenine-Moller triangle/box algorithm: the box corners
// nearest to and farthest from the plane are found per axis.
bool planeBoxOverlap(const vector3df& normal, const vector3df& vert, const vector3df& maxbox)
{
    vector3df vmin;
    vector3df vmax;
    for (int q = 0; q < 3; ++q) {
        const float v = vert[q];
        if (normal[q] > 0.0f) {
            vmin[q] = -maxbox[q] - v;
            vmax[q] = maxbox[q] - v;
        } else {
            vmin[q] = maxbox[q] - v;
            vmax[q] = -maxbox[q] - v;
        }
    }
    if (normal.dotProduct(vmin) > 0.0f)
        return false;
    if (normal.dotProduct(vmax) >= 0.0f)
        return true;
    return false;
}

// Triangle/box overlap test of the Akenine-Moller algorithm: nine edge cross product axes,
// the three box axes and the triangle plane. The bounds are passed by reference.
static inline void findMinMax(float x0, float x1, float x2, float& min, float& max)
{
    min = max = x0;
    if (x1 < min) min = x1;
    if (x1 > max) max = x1;
    if (x2 < min) min = x2;
    if (x2 > max) max = x2;
}

#define AXISTEST_X01(a, b, fa, fb)                                \
    p0 = a * v0.Y - b * v0.Z;                                   \
    p2 = a * v2.Y - b * v2.Z;                                   \
    if (p0 < p2) { min = p0; max = p2; } else { min = p2; max = p0; } \
    rad = fa * boxhalfsize.Y + fb * boxhalfsize.Z;              \
    if (min > rad || max < -rad) return false;

#define AXISTEST_X2(a, b, fa, fb)                                 \
    p0 = a * v0.Y - b * v0.Z;                                   \
    p1 = a * v1.Y - b * v1.Z;                                   \
    if (p0 < p1) { min = p0; max = p1; } else { min = p1; max = p0; } \
    rad = fa * boxhalfsize.Y + fb * boxhalfsize.Z;              \
    if (min > rad || max < -rad) return false;

#define AXISTEST_Y02(a, b, fa, fb)                                \
    p0 = -a * v0.X + b * v0.Z;                                  \
    p2 = -a * v2.X + b * v2.Z;                                  \
    if (p0 < p2) { min = p0; max = p2; } else { min = p2; max = p0; } \
    rad = fa * boxhalfsize.X + fb * boxhalfsize.Z;              \
    if (min > rad || max < -rad) return false;

#define AXISTEST_Y1(a, b, fa, fb)                                 \
    p0 = -a * v0.X + b * v0.Z;                                  \
    p1 = -a * v1.X + b * v1.Z;                                  \
    if (p0 < p1) { min = p0; max = p1; } else { min = p1; max = p0; } \
    rad = fa * boxhalfsize.X + fb * boxhalfsize.Z;              \
    if (min > rad || max < -rad) return false;

#define AXISTEST_Z12(a, b, fa, fb)                                \
    p1 = a * v1.X - b * v1.Y;                                   \
    p2 = a * v2.X - b * v2.Y;                                   \
    if (p2 < p1) { min = p2; max = p1; } else { min = p1; max = p2; } \
    rad = fa * boxhalfsize.X + fb * boxhalfsize.Y;              \
    if (min > rad || max < -rad) return false;

#define AXISTEST_Z0(a, b, fa, fb)                                 \
    p0 = a * v0.X - b * v0.Y;                                   \
    p1 = a * v1.X - b * v1.Y;                                   \
    if (p0 < p1) { min = p0; max = p1; } else { min = p1; max = p0; } \
    rad = fa * boxhalfsize.X + fb * boxhalfsize.Y;              \
    if (min > rad || max < -rad) return false;

bool triBoxOverlap(const vector3df& boxcenter, const vector3df& boxhalfsize, const vector3df* triverts)
{
    vector3df v0, v1, v2;
    float min, max, p0, p1, p2, rad, fex, fey, fez;
    vector3df normal, e0, e1, e2;

    v0 = triverts[0] - boxcenter;
    v1 = triverts[1] - boxcenter;
    v2 = triverts[2] - boxcenter;

    e0 = v1 - v0;
    e1 = v2 - v1;
    e2 = v0 - v2;

    fex = __builtin_fabsf(e0.X);
    fey = __builtin_fabsf(e0.Y);
    fez = __builtin_fabsf(e0.Z);
    AXISTEST_X01(e0.Z, e0.Y, fez, fey);
    AXISTEST_Y02(e0.Z, e0.X, fez, fex);
    AXISTEST_Z12(e0.Y, e0.X, fey, fex);

    fex = __builtin_fabsf(e1.X);
    fey = __builtin_fabsf(e1.Y);
    fez = __builtin_fabsf(e1.Z);
    AXISTEST_X01(e1.Z, e1.Y, fez, fey);
    AXISTEST_Y02(e1.Z, e1.X, fez, fex);
    AXISTEST_Z0(e1.Y, e1.X, fey, fex);

    fex = __builtin_fabsf(e2.X);
    fey = __builtin_fabsf(e2.Y);
    fez = __builtin_fabsf(e2.Z);
    AXISTEST_X2(e2.Z, e2.Y, fez, fey);
    AXISTEST_Y1(e2.Z, e2.X, fez, fex);
    AXISTEST_Z12(e2.Y, e2.X, fey, fex);

    findMinMax(v0.X, v1.X, v2.X, min, max);
    if (min > boxhalfsize.X || max < -boxhalfsize.X) return false;

    findMinMax(v0.Y, v1.Y, v2.Y, min, max);
    if (min > boxhalfsize.Y || max < -boxhalfsize.Y) return false;

    findMinMax(v0.Z, v1.Z, v2.Z, min, max);
    if (min > boxhalfsize.Z || max < -boxhalfsize.Z) return false;

    normal = e1.crossProduct(e0);
    if (!planeBoxOverlap(normal, v0, boxhalfsize)) return false;
    return true;
}
#undef AXISTEST_X01
#undef AXISTEST_X2
#undef AXISTEST_Y02
#undef AXISTEST_Y1
#undef AXISTEST_Z12
#undef AXISTEST_Z0

// Returns the centre of the edge shared by path nodes `index` and `index + 1`, 3 units
// above the ground, or the path target for the last node.
vector3df PhysicAttributes::GetPathPos(int index)
{
    if (index >= m_pathLength - 1) {
        if (index == m_pathLength - 1)
            return m_pathTarget;
    } else {
        const int region = m_path.start[index].region;
        const int surface = m_path.start[index].surface;
        const int nextSurface = m_path.start[index + 1].surface;
        const int nextRegion = m_path.start[index + 1].region;
        bool foundFirst = false;
        int firstIndex;
        for (int i = 0; i < 3; ++i) {
            for (int j = 0; j < 3; ++j) {
                if (s_heightmapIndex[region][surface + i] == s_heightmapIndex[nextRegion][nextSurface + j]) {
                    if (foundFirst) {
                        const vector3df first = GetHeightmapPosition(region, firstIndex);
                        const vector3df second = GetHeightmapPosition(region, surface + i);
                        return (first + second) * 0.5f + vector3df(0.0f, 0.0f, 3.0f);
                    }
                    firstIndex = surface + i;
                    foundFirst = true;
                }
            }
        }
    }
    return vector3df(0.0f, 0.0f, 0.0f);
}

// Clears the record and destroys the bodies it still owns.
// Header inline: retail keeps the WEAK out-of-line copy that the PhysicInfo constructor calls.
inline void PhysicInfo::Reset(b2World* world)
{
    region = static_cast<unsigned short>(-1);
    surface = 0x5ffd;
    vertex0 = vector3df(0, 0, 0);
    vertex1 = vector3df(0, 0, 0);
    vertex2 = vector3df(0, 0, 0);
    normal = vector3df(0, 0, 0);
    active = false;
    lastPosition = vector3df(0, 0, 0);
    pathEdge = static_cast<unsigned short>(-1);
    pathSurface = 0x5ffd;
    pathRegion = static_cast<unsigned short>(-1);
    lane = 1;
    enteringIntersection = false;
    onGround = true;
    wasOnGround = true;
    minHeight = -999999.0f;
    maxHeight = 999999.0f;
    planeNormal = vector3df(0, 0, 0);
    unknown200 = false;
    offset = vector3df(0, 0, 0);
    if (world) {
        for (int i = 0; i < 12; ++i) {
            if (bodies[i]) {
                if (bodies[i]->userData) {
                    delete static_cast<Box2DUserInfo*>(bodies[i]->userData);
                    bodies[i]->userData = 0;
                }
                world->DestroyBody(bodies[i]);
                bodies[i] = 0;
            }
        }
    }
}

void PhysicAttributes::ResetPhysicInfo()
{
    for (int i = 0; i < m_infoCount; ++i) {
        m_infos[i].Reset(s_world);
        bool first = i == 0;
        m_infos[i].onGround = first;
        m_infos[i].wasOnGround = first;
    }
}

// Returns the open node with the lowest cost and its index.
AStarNode PhysicAttributes::FindLowerCostNode(
    std::vector<AStarNode, GameAllocator<AStarNode> >* nodes, int* index)
{
    AStarNode best;
    int lowestCost = 999999999;
    int bestIndex = 0;
    for (int i = 0; static_cast<unsigned int>(i) < nodes->size(); ++i) {
        if ((*nodes)[i].cost < lowestCost) {
            best = (*nodes)[i];
            lowestCost = (int)(*nodes)[i].cost;
            bestIndex = i;
        }
    }
    *index = bestIndex;
    return best;
}

void PhysicAttributes::CleanWorld()
{
    delete s_contactListener;
    s_contactListener = 0;
    delete s_contactFilter;
    s_contactFilter = 0;
    delete s_destructionListener;
    s_destructionListener = 0;
    if (s_world) {
        delete s_world;
        s_world = 0;
    }
    __builtin_memset(s_PoolID, 0, sizeof(s_PoolID));
    s_destructibleInfos[0].Deinit();
    s_destructibleInfos[1].Deinit();
    s_destructibleInfos[2].Deinit();
    s_destructibleInfos[3].Deinit();
    s_destructibleInfos[4].Deinit();
}

void PhysicAttributes::InitWorld()
{
    b2AABB bounds;
    bounds.lowerBound.x = -2000.0f;
    bounds.lowerBound.y = -2000.0f;
    bounds.upperBound.x = 2000.0f;
    bounds.upperBound.y = 2000.0f;
    const b2Vec2 gravity(0.0f, 0.0f);
    s_world = new (PHYSIC_ATTRIBUTES_FILE, 3295, 1) b2World(bounds, gravity, true);
    s_world->SetPositionCorrection(true);
    s_world->SetContinuousPhysics(false);
    s_contactListener = new (PHYSIC_ATTRIBUTES_FILE, 3300, 1) ContactListener;
    s_contactFilter = new (PHYSIC_ATTRIBUTES_FILE, 3301, 1) ContactFilter;
    s_destructionListener = new (PHYSIC_ATTRIBUTES_FILE, 3302, 1) DestructionListener;
    s_world->SetContactListener(s_contactListener);
    s_world->SetContactFilter(s_contactFilter);
    s_world->SetDestructionListener(s_destructionListener);
    s_groundBody = s_world->GetGroundBody();
    for (int i = 0; i < 5; ++i)
        s_destructibleInfos[i].Init();
    s_managedBroadPhasePairList = new (PHYSIC_ATTRIBUTES_FILE, 3317, 1) ManagedPairList;
}

// The surface follows a sine wave of amplitude 15 over 2500 units along |X|, cycling every
// 6 seconds of s_waterDt; +0x8 is the base water level.
float PhysicAttributes::GetWaterHeight(const vector3df& position)
{
    return sinf(fmodf((float)((unsigned int)(s_waterDt * 1000.0f) % 6000) / 6000.0f * 2500.0f
                   + __builtin_fabsf(position.X), 2500.0f)
               / 2500.0f * 6.28318548f)
        * 15.0f
        + m_waterLevel;
}

// Releases rotor sensors first, then decrements a vehicle's sensor contact count only when
// the other body is a vehicle or a character.
void ContactListener::Remove(const b2ContactPoint* point)
{
    LevelObject* first = ShapeOwner(point->shape1);
    LevelObject* second = ShapeOwner(point->shape2);
    if (point->shape1->IsSensor() && point->shape1->GetType() == 0
        && GameObjectManager::isHelicopter(first)) {
        if (!point->shape2->IsSensor())
            static_cast<Helicopter*>(first)->cleanupRotorCollision();
        return;
    }
    if (point->shape2->IsSensor() && point->shape2->GetType() == 0
        && GameObjectManager::isHelicopter(second)) {
        if (!point->shape1->IsSensor())
            static_cast<Helicopter*>(second)->cleanupRotorCollision();
        return;
    }
    if (point->shape1->IsSensor() && first && GameObjectManager::isVehicle(first) && second) {
        if (!point->shape2->IsSensor()
            && (GameObjectManager::isVehicle(second) || GameObjectManager::isCharacter(second)))
            --static_cast<Vehicle*>(first)->sensorContactCount;
        return;
    }
    if (point->shape2->IsSensor() && second && GameObjectManager::isVehicle(second) && first) {
        if (!point->shape1->IsSensor()
            && (GameObjectManager::isVehicle(first) || GameObjectManager::isCharacter(first)))
            --static_cast<Vehicle*>(second)->sensorContactCount;
    }
}

typedef std::vector<vector3df, GameAllocator<vector3df> > PointVector;

// Stands in for retail's local clone of vector<vector3df>::resize with the size folded to
// 0 (a local extra whose linked bytes are verified equal to the clone's; uncredited).
void resizePointsToZero(GameVector<CollisionVertex>* points, const vector3df& value)
{
    if (points->size() != 0) {
        if (points->finish != points->start)
            points->finish = points->start;
    } else {
        reinterpret_cast<PointVector*>(points)->_M_fill_insert(&points->finish->value(), 0, value);
    }
}

// Reads positions from the first vertex stream.
class PositionReader {
public:
    PositionReader(const glitch::video::SVertexStream* source)
        : stream(source), data(reinterpret_cast<const vector3df*>(source->buffer->data + source->offset)) {}
    const vector3df& operator[](int i) const
    {
        return *reinterpret_cast<const vector3df*>(
            reinterpret_cast<const char*>(data) + stream->stride * i);
    }
private:
    const glitch::video::SVertexStream* stream;
    const vector3df* data;
};

// Reads the 16-bit indices of a triangle list. The access returns a reference: GCC then keeps
// the base and steps a byte offset, as retail does.
class IndexReader {
public:
    IndexReader(const glitch::scene::CMeshBuffer* source)
        : data(reinterpret_cast<const unsigned short*>(source->indexBuffer->data + source->indexOffset)) {}
    const unsigned short& operator[](int i) const { return data[i]; }
private:
    const unsigned short* data;
};

// Reads the vertices, the triangles and the bounding box; the last buffer wins.
void CollisionMesh::setMesh(boost::intrusive_ptr<glitch::scene::IMesh> mesh)
{
    const int bufferCount = mesh->getMeshBufferCount();
    for (int i = 0; i < bufferCount; ++i) {
        boost::intrusive_ptr<glitch::scene::CMeshBuffer> buffer(mesh->getMeshBuffer(i).get());
        const int indexCount = buffer->indexCount;
        const int vertexCount = buffer->getVertexCount();
        int triangleCount = 0;
        switch (buffer->primitiveType) {
        case 6:
            triangleCount = indexCount / 3;
            break;
        }
        resizePointsToZero(&vertices, vector3df());
        resizePointsToZero(&transformed, vector3df());
        triangles.clear(Triangle());
        const IndexReader indices(buffer.get());
        const PositionReader positions(buffer->getVertexStreams()->begin());
        box.MaxEdge = vector3df(-3.40282347e+38f, -3.40282347e+38f, -3.40282347e+38f);
        box.MinEdge = vector3df(3.40282347e+38f, 3.40282347e+38f, 3.40282347e+38f);
        for (int j = 0; j < vertexCount; ++j) {
            vertices.push_back(positions[j]);
            transformed.push_back(positions[j]);
            box.addInternalPoint(positions[j]);
        }
        for (int j = 0; j < triangleCount; ++j) {
            Triangle triangle(indices[j * 3], indices[j * 3 + 1], indices[j * 3 + 2]);
            triangles.push_back(triangle);
        }
    }
}

void CappingCollisionManager::removePair(b2Shape* first, b2Shape* second)
{
    ShapePair key(first, second);
    if (!pairExist(first, second))
        pairs.erase(key);
}

void CappingCollisionManager::addPair(b2Shape* first, b2Shape* second)
{
    ShapePair key(first, second);
    if (!pairExist(first, second))
        pairs[key] = key;
}

// The batch mesh is held by an intrusive pointer for the duration of the hit.
void DestructibleInfo::Hit()
{
    intrusive_ptr<BatchMesh> mesh = GS3DStuff::s_batchMesh;
    (*reinterpret_cast<SSegmentExt**>(mesh->segments + mesh->segmentStride * segmentIndex + 44))
        ->Hit();
}

// Inferred only from the branch estimates that retail's block order needs; retail holds no code for
// it. The empty event is a call until late inlining removes it.
template <typename T>
struct PhysicTrace {
    static void event() {}
};
extern template struct PhysicTrace<int>;
static inline void trace(void (*event)())
{
    event();
}

// Inferred helper. Its separate false returns keep the result a flag until GCC threads the jumps,
// which leaves the block that reads the second index with the frequency of the null test alone.
// Retail's block order in arrange needs that. The name and the null test are ours.
static inline bool hasBatchSegment(const PhysicsBodyData* data)
{
    if (!data)
        return false;
    if (data->segmentIndex == -1)
        return false;
    return true;
}

// Orders a shape pair as (moving shape, capping shape). The capping shape is the first one with
// a batch segment, if that segment has type 6; without one, or without a moving owner, both are
// null. The two trace calls are inferred: they leave no code, but retail's block order needs the
// estimate of the first one and its registers that of the second one.
std::pair<b2Shape*, b2Shape*> CappingCollisionManager::arrange(b2Shape* first, b2Shape* second)
{
    const PhysicsBodyData* data1 = static_cast<const PhysicsBodyData*>(first->GetBody()->GetUserData());
    const PhysicsBodyData* data2 = static_cast<const PhysicsBodyData*>(second->GetBody()->GetUserData());
    if (!data1 || !data2) {
        trace(PhysicTrace<int>::event);
        return ShapePair(0, 0);
    }
    intrusive_ptr<BatchMesh> mesh = GS3DStuff::s_batchMesh;
    b2Shape* capping;
    const SSegmentExt* segment;
    if (hasBatchSegment(data1)) {
        capping = first;
        segment = mesh->getExt(data1->segmentIndex);
    } else {
        trace(PhysicTrace<int>::event);
        if (!hasBatchSegment(data2))
            return ShapePair(0, 0);
        capping = second;
        segment = mesh->getExt(data2->segmentIndex);
    }
    if (segment->type != 6)
        return ShapePair(0, 0);
    LevelObject* owner = data1->owner;
    if (!owner) {
        if (!data2->owner || !GameObjectManager::isCharacter(data2->owner))
            return ShapePair(0, 0);
        owner = data2->owner;
        first = second;
    }
    if (!owner)
        return ShapePair(0, 0);
    return ShapePair(first, capping);
}

bool CappingCollisionManager::isGoodPair(b2Shape* first, b2Shape* second)
{
    std::pair<b2Shape*, b2Shape*> arranged = arrange(first, second);
    return arranged.first != 0 && arranged.second != 0;
}

// Drops every managed pair that references a dying shape. The body of the pair's second shape
// may belong to a character, whose contact state is reset first. A destructible slot that
// tracks the shape is cleared.
void DestructionListener::SayGoodbye(b2Shape* shape)
{
    PairNode* node = PhysicAttributes::s_managedBroadPhasePairList->begin();
    while (node != PhysicAttributes::s_managedBroadPhasePairList->end()) {
        if (shape == node->pair.shapeA || shape == node->pair.shapeB) {
            LevelObject** owner = static_cast<LevelObject**>(node->pair.shapeB->body->userData);
            if (owner) {
                LevelObject* object = *owner;
                if (object) {
                    if (GameObjectManager::isCharacter(object)) {
                        static_cast<ContactStateView*>(object)->contactFlag3d4 = false;
                        static_cast<ContactStateView*>(object)->contactFlag3d7 = true;
                        static_cast<ContactStateView*>(object)->contactFlag3d8 = false;
                        static_cast<ContactStateView*>(object)->contactFlag3d9 = false;
                        static_cast<ContactStateView*>(object)->contactState = 4;
                        static_cast<ContactStateView*>(object)->contactIndex = -1;
                        static_cast<ContactStateView*>(object)->contactAmount = 0.0f;
                        static_cast<ContactStateView*>(object)->contactTarget = 0;
                    }
                    if (object->physics)
                        object->physics->ClearBroadPhasePairs();
                }
            }
            node = PhysicAttributes::s_managedBroadPhasePairList->erase(node);
        } else {
            node = node->next;
        }
    }

    for (int i = 0; i < 5; ++i) {
        if (PhysicAttributes::s_destructibleInfos[i].shape == shape) {
            DestructibleInfo& info = PhysicAttributes::s_destructibleInfos[i];
            info.count = 0;
            info.segmentIndex = -1;
            info.movement.X = 0.0f;
            info.movement.Y = 0.0f;
            info.movement.Z = 0.0f;
            info.shape = 0;
            break;
        }
    }
}

vector3df ManagedBroadPhasePair::GetStaticCollisionNormal()
{
    b2PolygonShape* ground = shapeA;
    Box2DUserInfo* heights = reinterpret_cast<GroundBody*>(ground->body)->heights;
    const b2Vec2* vertices = ground->getVertices();
    float average;
    if (ground->vertexCount > 3)
        average = (heights->first + heights->second + heights->third + heights->fourth) * 0.25f;
    else
        average = (heights->first + heights->second + heights->third) / 3.0f;
    vector3df a(vertices[0].x * 100.0f, vertices[0].y * 100.0f, heights->first - average);
    vector3df b(vertices[1].x * 100.0f, vertices[1].y * 100.0f, heights->second - average);
    vector3df c(vertices[2].x * 100.0f, vertices[2].y * 100.0f, heights->third - average);
    vector3df normal = (b - a).crossProduct(c - a);
    return normal.normalize();
}

static inline vector3df raisedPoint(const vector3df& corner, const vector3df& center,
                                    const vector3df& up)
{
    return vector3df(corner.X + center.X + up.X, corner.Y + center.Y + up.Y,
                     corner.Z + center.Z + up.Z);
}

// Signed distance from a point to the plane of the static polygon, in world units.
float ManagedBroadPhasePair::PointCollisionDistance(vector3df point)
{
    b2PolygonShape* ground = shapeA;
    GroundBody* body = reinterpret_cast<GroundBody*>(ground->body);
    Box2DUserInfo* heights = body->heights;
    const b2Vec2* vertices = ground->getVertices();
    float average;
    if (ground->vertexCount > 3)
        average = (heights->first + heights->second + heights->third + heights->fourth) * 0.25f;
    else
        average = (heights->first + heights->second + heights->third) / 3.0f;
    vector3df a(vertices[0].x * 100.0f, vertices[0].y * 100.0f, heights->first - average);
    vector3df b(vertices[1].x * 100.0f, vertices[1].y * 100.0f, heights->second - average);
    vector3df c(vertices[2].x * 100.0f, vertices[2].y * 100.0f, heights->third - average);
    vector3df ab = b - a;
    vector3df ac = c - a;
    vector3df center(body->position.x * 100.0f, body->position.y * 100.0f, average);
    if (gDebugCollision) {
        intrusive_ptr<BatchMesh> mesh = GS3DStuff::s_batchMesh;
        bool special = heights->segmentIndex != -1 && mesh->getExt(heights->segmentIndex)
            && mesh->getExt(heights->segmentIndex)->type == 9;
        const vector3df up(0.0f, 0.0f, 3.0f);
        GS3DStuff::draw3DLineBuffered(raisedPoint(a, center, up),
                                      raisedPoint(b, center, up),
                                      special ? glitch::video::SColor(0, 0, 255, 0)
                                              : glitch::video::SColor(255, 0, 0, 0));
        GS3DStuff::draw3DLineBuffered(raisedPoint(b, center, up),
                                      raisedPoint(c, center, up),
                                      special ? glitch::video::SColor(0, 0, 255, 0)
                                              : glitch::video::SColor(255, 0, 0, 0));
        GS3DStuff::draw3DLineBuffered(raisedPoint(c, center, up),
                                      raisedPoint(a, center, up),
                                      special ? glitch::video::SColor(0, 0, 255, 0)
                                              : glitch::video::SColor(255, 0, 0, 0));
        GS3DStuff::draw3DLineBuffered(point + vector3df(0.0f, 0.0f, 3.0f),
                                      center + vector3df(0.0f, 0.0f, 3.0f),
                                      glitch::video::SColor(255, 0, 0, 0));
    }
    const vector3df normal = ab.crossProduct(ac).normalize();
    return normal.dotProduct(point - center);
}

// Inferred helper. Its two false returns and the test of its result stay separate until GCC threads
// the jumps, which leaves the block behind the test with the frequency of the first one; retail's
// registers in isIntersectingZ need that. The name is ours.
static inline bool isWaterSegment(const SSegmentExt* segment)
{
    if (!segment)
        return false;
    if (segment->type == 10)
        return true;
    return false;
}

// Height test of a pair. A pair with flagB, or whose first shape belongs to a batch segment
// of type 10, compares the two boxes; the others also test the owner's position, moved by
// the margin, against the first shape's surface.
bool ManagedBroadPhasePair::isIntersectingZ()
{
    const PhysicsBodyData* data1 = static_cast<const PhysicsBodyData*>(shapeA->GetBody()->GetUserData());
    const PhysicsBodyData* data2 = static_cast<const PhysicsBodyData*>(shapeB->GetBody()->GetUserData());
    float margin = GameObjectManager::isVehicle(data2->owner) ? 30.0f : 40.0f;
    SSegmentExt* segment = 0;
    if (data1->segmentIndex != -1)
        segment = GS3DStuff::s_batchSceneNode->mesh->getExt(data1->segmentIndex);
    if (!flagB && !isWaterSegment(segment)) {
        const vector3df position = data2->owner->getPosition();
        const float minHeight = data2->owner->physics->m_minHeight;
        const float maxHeight = data2->owner->physics->m_maxHeight;
        if (!flagC) {
            if (boxA.MinEdge.Z < minHeight + 30.0f || boxA.MinEdge.Z + margin > boxB.MaxEdge.Z)
                return false;
            trace(PhysicTrace<int>::event);
            const float height = boxB.MaxEdge.Z - boxB.MinEdge.Z - margin;
            return !(PointCollisionDistance(position + vector3df(0.0f, 0.0f, height)) <= 0.0f);
        }
        if (boxA.MaxEdge.Z > maxHeight || boxA.MaxEdge.Z - margin < boxB.MinEdge.Z)
            return false;
        trace(PhysicTrace<int>::event);
        return !(PointCollisionDistance(position + vector3df(0.0f, 0.0f, margin)) >= 0.0f);
    }
    if (!(boxA.MinEdge.Z <= boxB.MaxEdge.Z))
        return false;
    const float top = boxA.MaxEdge.Z;
    if (GameObjectManager::isVehicle(data2->owner))
        margin = boxB.MinEdge.Z < 1500.0f ? 0.0f : margin + 20.0f;
    return boxB.MinEdge.Z <= top - margin;
}

// A pooled instance returns its pool id, destroys the twelve bodies of every info with their
// user data and frees the info array.
// The early return makes the compiler emit the member destructors once for each way out.
PhysicAttributes::~PhysicAttributes()
{
    if (m_poolId < 0 || m_poolId >= 50)
        return;
    s_PoolID[m_poolId] = 0;
    for (int i = 0; i < m_infoCount; ++i) {
        for (int j = 0; j < 12; ++j) {
            if (m_infos[i].bodies[j]) {
                Box2DUserInfo* info = static_cast<Box2DUserInfo*>(m_infos[i].bodies[j]->userData);
                if (info) {
                    delete info;
                    m_infos[i].bodies[j]->userData = 0;
                }
                s_world->DestroyBody(m_infos[i].bodies[j]);
                m_infos[i].bodies[j] = 0;
            }
        }
    }
    cleanPhysicArray(m_infos);
}

namespace std {
template <class T> struct _Nonconst_traits {};
template <class T> struct _Const_traits {};
}
namespace stlp_priv {
struct _List_node_base {
    _List_node_base* next;
    _List_node_base* prev;
};
template <class T> struct _List_node : public _List_node_base {
    T data;
};
template <class T, class Traits> struct _List_iterator {
    typedef _List_iterator<T, std::_Nonconst_traits<T> > iterator;
    typedef _List_iterator<T, std::_Const_traits<T> > const_iterator;
    _List_iterator(_List_node_base* n) : node(n) {}
    _List_iterator(const iterator& other) : node(other.node) {}
    T& operator*() const { return static_cast<_List_node<T>*>(node)->data; }
    T* operator->() const { return &(operator*()); }
    _List_iterator& operator++() { node = node->next; return *this; }
    bool operator!=(const_iterator other) const { return node != other.node; }
    _List_node_base* node;
};
}
namespace std {
// STLport list; the sentinel node is its first member.
template <class T, class A> class list {
public:
    // Not called here. The number of declarations decides a compare in UpdateDynamicCollisions
    // (see docs/matches/PhysicUpdateManagedBroadPhase-research.md).
    bool empty() const;
    typedef stlp_priv::_List_iterator<T, _Nonconst_traits<T> > iterator;
    iterator begin() { return iterator(head.next); }
    iterator end() { return iterator(&head); }
    iterator insert(iterator position, const T& value);
    iterator erase(iterator position)
    {
        stlp_priv::_List_node_base* next = position.node->next;
        stlp_priv::_List_node_base* prev = position.node->prev;
        stlp_priv::_List_node<T>* node = static_cast<stlp_priv::_List_node<T>*>(position.node);
        prev->next = next;
        next->prev = prev;
        node->data.~T();
        CustomFree(node, 0);
        return iterator(next);
    }
    void push_back(const T& value) { insert(end(), value); }
private:
    stlp_priv::_List_node_base head;
};
}
typedef std::list<ManagedBroadPhasePair, GameAllocator<ManagedBroadPhasePair> > BroadPhasePairs;

static inline bool hasFilter(const b2FilterData& filter)
{
    return filter.categoryBits != 0 || filter.groupIndex != 0 || filter.maskBits != 0;
}

static inline BroadPhasePairs* managedPairs()
{
    return reinterpret_cast<BroadPhasePairs*>(PhysicAttributes::s_managedBroadPhasePairList);
}

// Box2D contact filter. After the category test it skips a character and its own vehicle and
// an object and its carrier. Two game objects collide when their height ranges overlap. An
// object against static geometry is answered by a broad phase pair, which is created and
// queued here the first time the two shapes meet.
// Key function of ContactFilter: retail keeps its vtable between those of DestructionListener and ContactListener.
// ShouldCollide and its helpers hold statements that leave no code and are probably not the original source; see
// docs/matches/ContactFilterShouldCollide-research.md.

// Inferred helper. Each arrangement has its own copy, which GCC inlines after the branch estimates. The null test
// leaves no code; it is inferred only from the place that retail's failing block takes.
template <int Side> struct PairTest {
    static bool getCharacterAndVehicle(const PhysicsBodyData* first, const PhysicsBodyData* second,
                                       Character** character, Vehicle** vehicle)
    {
        if (!character)
            return false;
        if (!GameObjectManager::isCharacter(first->owner))
            return false;
        if (!GameObjectManager::isVehicle(second->owner))
            return false;
        // Retail reads the owner of the first body first in both arrangements.
        if (Side == 1) {
            *character = static_cast<Character*>(first->owner);
            *vehicle = reinterpret_cast<Vehicle*>(second->owner);
        } else {
            *vehicle = reinterpret_cast<Vehicle*>(second->owner);
            *character = static_cast<Character*>(first->owner);
        }
        return true;
    }
};
extern template struct PairTest<1>;
extern template struct PairTest<2>;

// Inferred helper: whether a new pair of an object and static geometry may move the object's height limits. The
// int result, which the caller compares with 1, is inferred only from the branch estimate that retail's order needs.
static int setsHeightLimit(ManagedBroadPhasePair& pair, const SSegmentExt* segment)
{
    if (!pair.flagB) {
        if (isWaterSegment(segment))
            return 0;
        return 1;
    }
    return !segment;
}

// Inferred helper, inlined after the branches are predicted. The second `character && vehicle` and the prefetches in
// the carrier tests leave no code; they are inferred only from the registers and the block order.
static bool ignoresOwner(PhysicsBodyData* info1, PhysicsBodyData* info2)
{
    if (info1->owner && info2->owner) {
        Character* pairCharacter = 0;
        Vehicle* pairVehicle = 0;
        if (!PairTest<1>::getCharacterAndVehicle(info1, info2, &pairCharacter, &pairVehicle))
            PairTest<2>::getCharacterAndVehicle(info2, info1, &pairCharacter, &pairVehicle);
        Character* character = pairCharacter;
        Vehicle* vehicle = pairVehicle;
        if (character && vehicle) {
            const Vehicle* const current = reinterpret_cast<Vehicle*>(character->getVehicle());
            if (current == vehicle && (character->movementFlags & 0x20))
                return true;
        }
        if (character && vehicle) {
            if (vehicle->m_collision && !vehicle->driver && character->usesEnterFlags
                && (!character->enterFlags[0] || !character->enterFlags[1]
                    || !character->enterFlags[2] || !character->enterFlags[3]))
                return true;
        }
        if (LevelObject::s_type[info1->owner->objectType] == 19
            && (__builtin_prefetch(info1), info1->owner->carrier != 0) && info1->owner->carrier == info2->owner)
            return true;
        if (LevelObject::s_type[info2->owner->objectType] == 19
            && (__builtin_prefetch(info2), info2->owner->carrier != 0) && info2->owner->carrier == info1->owner)
            return true;
    }
    return false;
}

static inline bool filtersMatch(const b2FilterData& first, const b2FilterData& second)
{
    if ((first.categoryBits == 0 || second.categoryBits == 0) && first.groupIndex == second.groupIndex)
        return true;
    return (first.maskBits & second.categoryBits) != 0 && (first.categoryBits & second.maskBits) != 0;
}

bool ContactFilter::ShouldCollide(b2Shape* first, b2Shape* second)
{
    const b2FilterData& filter1 = first->filter;
    const b2FilterData& filter2 = second->filter;
    if (filter1.categoryBits == 0 && filter1.groupIndex == 0 && filter1.maskBits == 0)
        return false;
    if (filter2.categoryBits == 0 && filter2.groupIndex == 0 && filter2.maskBits == 0)
        return false;
    const bool collide = filtersMatch(filter1, filter2) || filter1.groupIndex == 999 || filter2.groupIndex == 999;
    if (!collide) {
        // Artificial: keeps the zero result of this return apart from the other ones.
        __builtin_prefetch(first + 1);
        return false;
    }

    // Artificial, like the one behind the first null test: no code, only the branch estimates of retail's order.
    __builtin_prefetch(first);
    PhysicsBodyData* info1 = static_cast<PhysicsBodyData*>(first->GetBody()->GetUserData());
    if (info1) {
        __builtin_prefetch(info1);
        PhysicsBodyData* info2 = static_cast<PhysicsBodyData*>(second->GetBody()->GetUserData());
        if (info2) {
            if (ignoresOwner(info1, info2))
                return false;

            bool ignored = false;
            float low1, high1, low2, high2;
            if (info1->owner) {
                if (GameObjectManager::isCharacter(info1->owner)
                    && static_cast<Character*>(info1->owner)->ignoresContacts)
                    ignored = true;
                const aabbox3df& box = info1->owner->getBoundingBox();
                low1 = box.MinEdge.Z;
                high1 = box.MaxEdge.Z;
            } else {
                low1 = info1->bottom;
                high1 = info1->top;
            }
            if (info2->owner) {
                if (GameObjectManager::isCharacter(info2->owner)
                    && static_cast<Character*>(info2->owner)->ignoresContacts)
                    ignored = true;
                const aabbox3df& box = info2->owner->getBoundingBox();
                low2 = box.MinEdge.Z;
                high2 = box.MaxEdge.Z;
            } else {
                low2 = info2->bottom;
                high2 = info2->top;
            }
            bool overlap = low1 < high2 && high1 > low2;

            intrusive_ptr<BatchMesh> mesh = GS3DStuff::s_batchMesh;
            // Artificial: the prefetch makes no code and only sets the branch estimate that retail's order needs.
            if (!(((first->IsSensor() && info1->owner) || (__builtin_prefetch(info2), second->IsSensor() && info2->owner))
                    && (!first->IsSensor() || first->GetType() != 0) && (!second->IsSensor() || second->GetType() != 0))
                && (!info1->owner || !info2->owner)) {
                b2AABB bounds;
                first->ComputeAABB(&bounds, first->GetBody()->GetXForm());
                const float left1 = bounds.lowerBound.x * 100.0f - 10.0f;
                const float back1 = bounds.lowerBound.y * 100.0f - 10.0f;
                const float right1 = bounds.upperBound.x * 100.0f + 10.0f;
                const float front1 = bounds.upperBound.y * 100.0f + 10.0f;
                second->ComputeAABB(&bounds, second->GetBody()->GetXForm());
                const float left2 = bounds.lowerBound.x * 100.0f - 10.0f;
                const float back2 = bounds.lowerBound.y * 100.0f - 10.0f;
                const float right2 = bounds.upperBound.x * 100.0f + 10.0f;
                const float front2 = bounds.upperBound.y * 100.0f + 10.0f;
                if (!info1->owner) {
                    bool floating = false;
                    if (GameObjectManager::isVehicle(info2->owner)
                        && LevelObject::s_type[info2->owner->objectType] == 5
                        && reinterpret_cast<Vehicle*>(info2->owner)->isOnWater() && info1->bottom == -999999.0f)
                        floating = true;
                    const bool flying = GameObjectManager::isVehicle(info2->owner)
                        && LevelObject::s_type[info2->owner->objectType] == 6 && info1->top == 999999.0f;
                    bool found = false;
                    for (BroadPhasePairs::iterator it = managedPairs()->begin(); it != managedPairs()->end(); ++it) {
                        if (it->shapeA == first && it->shapeB == second) {
                            overlap = it->isIntersectingZ() && !floating && !flying;
                            found = true;
                            break;
                        }
                    }
                    if (!found) {
                        ManagedBroadPhasePair pair(first, aabbox3df(left1, back1, low1, right1, front1, high1),
                                                   second, aabbox3df(left2, back2, low2, right2, front2, high2),
                                                   overlap, !(low1 == -999999.0f) && !(high1 == 999999.0f), low1 == -999999.0f);
                        const int index = static_cast<PhysicsBodyData*>(first->GetBody()->GetUserData())->segmentIndex;
                        SSegmentExt* segment = index != -1 ? mesh->getExt(index) : 0;
                        // The prefetch in the final else has no code either: with it the test has 28 percent instead of 13.7.
                        if (setsHeightLimit(pair, segment) == 1) {
                            const float distance = pair.PointCollisionDistance(info2->owner->getPosition());
                            float margin;
                            // Artificial: the prefetches in the two halves make no code, only the estimate of a branch to a call.
                            if (GameObjectManager::isVehicle(info2->owner)) {
                                __builtin_prefetch(info2);
                                margin = 30.0f;
                            } else {
                                margin = 40.0f;
                            }
                            if (pair.flagC && pair.boxA.MaxEdge.Z > info2->owner->physics->m_minHeight
                                && info2->owner->getPosition().Z - distance > info2->owner->physics->m_minHeight
                                && (pair.boxA.MaxEdge.Z - margin < pair.boxB.MinEdge.Z || margin + distance >= 0.0f)) {
                                info2->owner->physics->m_minHeight = info2->owner->getPosition().Z;
                                info2->owner->physics->m_up = pair.GetStaticCollisionNormal();
                            } else if (!pair.flagC && pair.boxA.MinEdge.Z < info2->owner->physics->m_maxHeight
                                && info2->owner->getPosition().Z - distance < info2->owner->physics->m_maxHeight
                                && (margin + pair.boxA.MinEdge.Z > pair.boxB.MaxEdge.Z
                                    || distance + (pair.boxB.MaxEdge.Z - pair.boxB.MinEdge.Z) - margin <= 0.0f)) {
                                info2->owner->physics->m_maxHeight = info2->owner->getPosition().Z - distance;
                            }
                        } else {
                            __builtin_prefetch(info2);
                        }
                        pair.flagA = pair.isIntersectingZ();
                        managedPairs()->push_back(pair);
                        return pair.flagA && !ignored && !floating && !flying;
                    }
                } else {
                    bool floating = false;
                    if (GameObjectManager::isVehicle(info1->owner)
                        && LevelObject::s_type[info1->owner->objectType] == 5
                        && reinterpret_cast<Vehicle*>(info1->owner)->isOnWater() && info2->bottom == -999999.0f)
                        floating = true;
                    const bool flying = GameObjectManager::isVehicle(info1->owner)
                        && LevelObject::s_type[info1->owner->objectType] == 6 && info2->top == 999999.0f;
                    bool found = false;
                    for (BroadPhasePairs::iterator it = managedPairs()->begin(); it != managedPairs()->end(); ++it) {
                        if (it->shapeA == second && it->shapeB == first) {
                            overlap = it->isIntersectingZ() && !floating && !flying;
                            found = true;
                            break;
                        }
                    }
                    if (!found) {
                        ManagedBroadPhasePair pair(second, aabbox3df(left2, back2, low2, right2, front2, high2),
                                                   first, aabbox3df(left1, back1, low1, right1, front1, high1),
                                                   overlap, !(low2 == -999999.0f) && !(high2 == 999999.0f), low2 == -999999.0f);
                        const int index = static_cast<PhysicsBodyData*>(second->GetBody()->GetUserData())->segmentIndex;
                        SSegmentExt* segment = index != -1 ? mesh->getExt(index) : 0;
                        if (setsHeightLimit(pair, segment) == 1) {
                            const float distance = pair.PointCollisionDistance(info1->owner->getPosition());
                            float margin;
                            if (GameObjectManager::isVehicle(info1->owner)) {
                                __builtin_prefetch(info1);
                                margin = 30.0f;
                            } else {
                                margin = 40.0f;
                            }
                            if (pair.flagC && pair.boxA.MaxEdge.Z > info1->owner->physics->m_minHeight
                                && info1->owner->getPosition().Z - distance > info1->owner->physics->m_minHeight
                                && (pair.boxA.MaxEdge.Z - margin < pair.boxB.MinEdge.Z || margin + distance >= 0.0f)) {
                                info1->owner->physics->m_minHeight = info1->owner->getPosition().Z;
                                info1->owner->physics->m_up = pair.GetStaticCollisionNormal();
                            } else if (!pair.flagC && pair.boxA.MinEdge.Z < info1->owner->physics->m_maxHeight
                                && info1->owner->getPosition().Z - distance < info1->owner->physics->m_maxHeight
                                && (margin + pair.boxA.MinEdge.Z > pair.boxB.MaxEdge.Z
                                    || distance + (pair.boxB.MaxEdge.Z - pair.boxB.MinEdge.Z) - margin <= 0.0f)) {
                                info1->owner->physics->m_maxHeight = info1->owner->getPosition().Z - distance;
                            }
                        } else {
                            __builtin_prefetch(info1);
                        }
                        pair.flagA = pair.isIntersectingZ();
                        managedPairs()->push_back(pair);
                        return pair.flagA && !ignored && !floating && !flying;
                    }
                }
            }
            return overlap && !ignored;
        }
    }
    // Artificial, like the one in the filter test: no code. The two null tests lose their early return estimate.
    __builtin_prefetch(second);
    return true;
}

PhysicAttributes::PhysicAttributes(int count, b2Body* body, bool pooled)
    : m_waterLevel(0)
{
    m_infoCount = count;
    m_infos = new (PHYSIC_ATTRIBUTES_FILE, 1943, 2) PhysicInfo[count];
    m_pathLength = 0;
    m_pathTarget = vector3df(0, 0, 0);
    m_body = body;
    if (pooled) {
        for (int i = 0; i < 50; ++i) {
            if (!s_PoolID[i]) {
                m_poolId = i;
                s_PoolID[i] = 1;
                break;
            }
        }
    }
    m_minHeight = -999999.0f;
    m_maxHeight = 999999.0f;
    m_up = vector3df(0, 0, 1.0f);
    m_dirty = false;
}

// Reads `count` elements into a table that is already allocated.
template <class T> static inline void readTable(ReadFile* file, T* table, int count)
{
    file->read(table, count * sizeof(T));
}

// Reads the packed physics tables of the level through a static memory block. Miami stores
// four neighbour tables per mesh buffer, counted overlap lists and the packed heightmap.
// The line numbers of the allocations are those of the retail listing.
void PhysicAttributes::LoadArrays(const char* path)
{
    static char sPhysicalAttributeBuffer[737280];
    ReadFile* file = Application::GetInstance()->device->fileSystem->open(path);
    MemBlock* block = StartBlock(sizeof(sPhysicalAttributeBuffer), sPhysicalAttributeBuffer);
    file->read(&s_meshBufferCnt, 4);
    s_neighborsCnt = new (PHYSIC_ATTRIBUTES_FILE, 2732, 2) unsigned short[s_meshBufferCnt];
    s_neighbors = new (PHYSIC_ATTRIBUTES_FILE, 2733, 2) unsigned short**[s_meshBufferCnt];
    s_neighborsWrongWay = new (PHYSIC_ATTRIBUTES_FILE, 2734, 2) unsigned char*[s_meshBufferCnt];
    s_overlapping = new (PHYSIC_ATTRIBUTES_FILE, 2735, 2) unsigned short**[s_meshBufferCnt];
    s_overlappingCnt = new (PHYSIC_ATTRIBUTES_FILE, 2736, 2) unsigned short*[s_meshBufferCnt];
    readTable(file, s_neighborsCnt, s_meshBufferCnt);
    for (int i = 0; i < s_meshBufferCnt; ++i) {
        s_neighbors[i] = new (PHYSIC_ATTRIBUTES_FILE, 2741, 2) unsigned short*[4];
        s_neighborsWrongWay[i] = new (PHYSIC_ATTRIBUTES_FILE, 2742, 2)
            unsigned char[static_cast<unsigned short>(s_neighborsCnt[i] / 3)];
        s_overlapping[i] = new (PHYSIC_ATTRIBUTES_FILE, 2743, 2)
            unsigned short*[static_cast<unsigned short>(s_neighborsCnt[i] / 3)];
        s_overlappingCnt[i] = new (PHYSIC_ATTRIBUTES_FILE, 2744, 2)
            unsigned short[static_cast<unsigned short>(s_neighborsCnt[i] / 3)];
    }
    for (int i = 0; i < s_meshBufferCnt; ++i) {
        for (int j = 0; j < 4; ++j) {
            s_neighbors[i][j] = new (PHYSIC_ATTRIBUTES_FILE, 2751, 2)
                unsigned short[static_cast<unsigned short>(s_neighborsCnt[i] / 3)];
            file->read(s_neighbors[i][j], s_neighborsCnt[i] * 2 / 3);
        }
    }
    for (int i = 0; i < s_meshBufferCnt; ++i)
        file->read(s_neighborsWrongWay[i], static_cast<unsigned short>(s_neighborsCnt[i] / 3));
    file->read(&MATERIAL_TYPE_ROAD, 4);
    file->read(&MATERIAL_TYPE_SIDEWALK, 4);
    file->read(&MATERIAL_TYPE_PARK, 4);
    file->read(&MATERIAL_TYPE_BUILDING_BASE, 4);
    file->read(&MATERIAL_TYPE_INTERSECTION, 4);
    file->read(&MATERIAL_TYPE_CLIFF, 4);
    file->read(&MATERIAL_TYPE_WATER, 4);
    file->read(&MATERIAL_TYPE_DEATH_WATER, 4);

    unsigned short length;
    file->read(&length, 2);
    s_cliffVertexKeyMap = new (PHYSIC_ATTRIBUTES_FILE, 2773, 2) unsigned short[length];
    readTable(file, s_cliffVertexKeyMap, length);
    file->read(&length, 2);
    s_cliffTriMap = new (PHYSIC_ATTRIBUTES_FILE, 2779, 2) unsigned short[length];
    readTable(file, s_cliffTriMap, length);

    for (int i = 0; i < s_meshBufferCnt; ++i) {
        for (int j = 0; j < static_cast<unsigned short>(s_neighborsCnt[i] / 3); ++j) {
            unsigned short overlapCount;
            file->read(&overlapCount, 2);
            s_overlappingCnt[i][j] = overlapCount;
            if (overlapCount) {
                s_overlapping[i][j] = new (PHYSIC_ATTRIBUTES_FILE, 2792, 2) unsigned short[overlapCount];
                readTable(file, s_overlapping[i][j], overlapCount);
            }
        }
    }

    unsigned short vertexCount = 0;
    file->read(&vertexCount, 2);
    s_heightmapPosition = new (PHYSIC_ATTRIBUTES_FILE, 2801, 2) HeightmapVertex[vertexCount];
    file->read(s_heightmapPosition, vertexCount * sizeof(HeightmapVertex));
    s_heightmapIndex = new (PHYSIC_ATTRIBUTES_FILE, 2804, 2) unsigned short*[s_meshBufferCnt];
    for (int i = 0; i < s_meshBufferCnt; ++i) {
        s_heightmapIndex[i] = new (PHYSIC_ATTRIBUTES_FILE, 2808, 2) unsigned short[s_neighborsCnt[i]];
        readTable(file, s_heightmapIndex[i], s_neighborsCnt[i]);
    }

    s_nodeCost = new (PHYSIC_ATTRIBUTES_FILE, 2812, 2) float*[2];
    for (int i = 0; i < 2; ++i)
        s_nodeCost[i] = new (PHYSIC_ATTRIBUTES_FILE, 2815, 2) float[s_meshBufferCnt];
    s_nodeCost[0][MATERIAL_TYPE_SIDEWALK] = 1.0f;
    s_nodeCost[0][MATERIAL_TYPE_ROAD] = 999.0f;
    s_nodeCost[0][MATERIAL_TYPE_PARK] = 1.0f;
    s_nodeCost[0][MATERIAL_TYPE_BUILDING_BASE] = 999.0f;
    s_nodeCost[0][MATERIAL_TYPE_INTERSECTION] = 999.0f;
    s_nodeCost[0][MATERIAL_TYPE_CLIFF] = 999.0f;
    s_nodeCost[0][MATERIAL_TYPE_WATER] = 999.0f;
    s_nodeCost[0][MATERIAL_TYPE_DEATH_WATER] = 999.0f;
    s_nodeCost[1][MATERIAL_TYPE_SIDEWALK] = 999.0f;
    s_nodeCost[1][MATERIAL_TYPE_ROAD] = 1.0f;
    s_nodeCost[1][MATERIAL_TYPE_PARK] = 999.0f;
    s_nodeCost[1][MATERIAL_TYPE_BUILDING_BASE] = 999.0f;
    s_nodeCost[1][MATERIAL_TYPE_INTERSECTION] = 1.0f;
    s_nodeCost[1][MATERIAL_TYPE_CLIFF] = 999.0f;
    s_nodeCost[1][MATERIAL_TYPE_WATER] = 999.0f;
    s_nodeCost[1][MATERIAL_TYPE_DEATH_WATER] = 999.0f;
    if (block)
        EndBlock(block);
}

// Maps a buffer stream and releases the mapping at the end of its scope.
template <class T> class StreamMapping {
public:
    StreamMapping() : data(0), stream(0) {}
    ~StreamMapping()
    {
        if (data)
            stream->buffer->unmap();
    }
    template <class Access> void map(const glitch::video::SBufferStream& source, Access access)
    {
        data = reinterpret_cast<T*>((char*)source.buffer->map(access) + source.offset);
        stream = &source;
    }
    T* get() const { return data; }
private:
    T* data;
    const glitch::video::SBufferStream* stream;
};

static inline vector3df& streamVertex(char* vertices, const glitch::video::SBatchVertexStream& stream,
                                      unsigned int index)
{
    return *reinterpret_cast<vector3df*>(vertices + stream.stride * index);
}

// Starts the fall of a hit segment (its shapes stop colliding and its vertices are saved),
// then moves and turns the vertices until the time is over and restores them hidden.
void DestructibleInfo::update(unsigned int elapsed)
{
    if (shape) {
        staticShape->SetFilter(0, 0, 0);
        PhysicAttributes::s_world->Refilter(staticShape);
        b2Body* body = shape->GetBody();
        body->linearVelocity.x = velocity.x;
        body->linearVelocity.y = velocity.y;
        shape = 0;
        Application::GetInstance();
        intrusive_ptr<BatchMesh> mesh = GS3DStuff::s_batchMesh;
        const BatchSegment* segment = mesh->getSegment(segmentIndex);
        intrusive_ptr<MeshBuffer> buffer = mesh->getMeshBuffer(segment);
        StreamMapping<const unsigned short> indices;
        StreamMapping<char> mapped;
        const unsigned short first = segment->firstVertex;
        const unsigned short end = segment->endVertex;
        indices.map(buffer->indices, glitch::video::EBRMA_READ);
        glitch::video::CBatchVertexStreams* streams = buffer->streams;
        glitch::video::SBatchVertexStream& stream = *streams->begin();
        mapped.map(stream, glitch::video::EBMA_WRITE);
        char* const vertices = mapped.get();
        int saved = 0;
        for (int i = first; i < end; ++i)
            points[saved++] = streamVertex(vertices, stream, i);
    }
    if (segmentIndex == -1)
        return;
    intrusive_ptr<BatchMesh> mesh;
    intrusive_ptr<MeshBuffer> buffer;
    StreamMapping<const unsigned short> indices;
    StreamMapping<char> mapped;
    Application::GetInstance();
    mesh = GS3DStuff::s_batchMesh;
    const int extOffset = mesh->segmentStride * segmentIndex;
    const SSegmentExt* ext = *reinterpret_cast<SSegmentExt**>(mesh->segments + extOffset + 44);
    BatchSegment* segment = mesh->getSegment(segmentIndex);
    buffer = mesh->getMeshBuffer(segment);
    const unsigned short first = segment->firstVertex;
    const unsigned short end = segment->endVertex;
    indices.map(buffer->indices, glitch::video::EBRMA_READ);
    glitch::video::CBatchVertexStreams* streams = buffer->streams;
    glitch::video::SBatchVertexStream& stream = *streams->begin();
    mapped.map(stream, glitch::video::EBMA_WRITE);
    char* const vertices = mapped.get();
    if (count > 0) {
        aabbox3df* box = segment->box;
        // Its own test: the threaded copy of the next test holds the assignments of the other arm.
        const float rise = ext->type == 2 ? 0.08f : 0.04f;
        float y;
        float x;
        if (ext->type == 2) {
            x = push.X * 3.0f;
            y = push.Y * 3.0f;
        } else {
            x = push.X;
            y = push.Y;
        }
        const float time = (float)elapsed;
        const float z = rise * time * (absoluteValue(velocity.y) + absoluteValue(velocity.x));
        const vector3df offset(x, y, z);
        box->translate(offset);
        movement += offset;
        vector3df axis(-velocity.y, velocity.x, 0.0f);
        axis.normalize();
        glitch::core::quaternion rotation;
        rotation.fromAngleAxis((ext->type == 2 ? 0.0043633231f : 0.0087266462f) * time, axis);
        int i = first;
        for (int turned = 0; first + turned < end; ++turned, ++i) {
            streamVertex(vertices, stream, i) += offset - box->getCenter();
            streamVertex(vertices, stream, i) = rotation * streamVertex(vertices, stream, i);
            streamVertex(vertices, stream, i) += box->getCenter();
        }
        count -= elapsed;
    } else {
        int saved = 0;
        for (int i = first; i < end; ++i)
            streamVertex(vertices, stream, i) = points[saved++];
        aabbox3df* box = segment->box;
        box->MinEdge -= movement;
        box->MaxEdge -= movement;
        segment->visible = false;
        Application::GetInstance()->device->sceneManager->notifyVisibilityChanged();
        count = 0;
        segmentIndex = -1;
        movement = vector3df(0.0f, 0.0f, 0.0f);
    }
}

// Iterates a stored mesh-buffer count instead of the heightmap node, keeps four neighbour
// tables per buffer, frees overlapping lists through their per-triangle counts, and also
// releases the packed heightmap index and position tables.
void PhysicAttributes::Clean()
{
    for (int i = 0; i < s_meshBufferCnt; ++i) {
        for (int j = 0; j < 4; ++j)
            cleanPhysicArray(s_neighbors[i][j]);
        cleanPhysicArray(s_neighbors[i]);
        cleanPhysicArray(s_neighborsWrongWay[i]);
        for (int j = 0; j < static_cast<unsigned short>(s_neighborsCnt[i] / 3); ++j) {
            if (s_overlappingCnt[i][j])
                cleanPhysicArray(s_overlapping[i][j]);
        }
        cleanPhysicArray(s_overlapping[i]);
        cleanPhysicArray(s_overlappingCnt[i]);
        cleanPhysicArray(s_heightmapIndex[i]);
    }
    cleanPhysicArray(s_neighbors);
    cleanPhysicArray(s_neighborsWrongWay);
    cleanPhysicArray(s_neighborsCnt);
    cleanPhysicArray(s_cliffVertexKeyMap);
    cleanPhysicArray(s_cliffTriMap);
    cleanPhysicArray(s_overlapping);
    cleanPhysicArray(s_overlappingCnt);
    cleanPhysicArray(s_heightmapPosition);
    cleanPhysicArray(s_heightmapIndex);
    if (s_nodeCost) {
        for (int i = 0; i < 2; ++i)
            cleanPhysicArray(s_nodeCost[i]);
        cleanPhysicArray(s_nodeCost);
    }
}

// The free form of the same test takes the three corners as an array. As in the published algorithm,
// u and v are scaled at the end as well; nothing reads them here.
bool intersectRayTriangle(const vector3df& orig, const vector3df& dir, const vector3df* vert,
    float& t, vector3df& out)
{
    const float epsilon = 0.000001f;
    const vector3df v0 = vert[0];
    const vector3df v1 = vert[1];
    const vector3df v2 = vert[2];
    vector3df edge1 = v1 - v0;
    vector3df edge2 = v2 - v0;
    vector3df pvec = edge2.crossProduct(dir);
    float det = edge1.dotProduct(pvec);
    vector3df tvec, qvec;
    float u, v;

    if (det > epsilon) {
        tvec = orig - v0;
        u = tvec.dotProduct(pvec);
        if (u < 0.0f || u > det) return false;
        qvec = edge1.crossProduct(tvec);
        v = dir.dotProduct(qvec);
        if (v < 0.0f || u + v > det) return false;
    } else if (det < -epsilon) {
        tvec = orig - v0;
        u = tvec.dotProduct(pvec);
        if (u > 0.0f || u < det) return false;
        qvec = edge1.crossProduct(tvec);
        v = dir.dotProduct(qvec);
        if (v > 0.0f || u + v < det) return false;
    } else {
        return false;
    }

    float inv_det = 1.0f / det;
    t = edge2.dotProduct(qvec) * inv_det;
    u *= inv_det;
    v *= inv_det;
    out = orig + dir * t;
    return true;
}

// Two-sided Moller-Trumbore test with a deferred division. Hits outside 0..1 are rejected;
// the hit point is optional.
bool PhysicAttributes::IntersectRayTriangle(const vector3df& origin, const vector3df& direction,
                                            const vector3df& v0, const vector3df& v1,
                                            const vector3df& v2, float* t, vector3df* point)
{
    const float epsilon = 0.000001f;
    const vector3df edge1 = v1 - v0;
    const vector3df edge2 = v2 - v0;
    const vector3df p = edge2.crossProduct(direction);
    const float determinant = edge1.dotProduct(p);
    vector3df q;
    if (determinant > epsilon) {
        const vector3df offset = origin - v0;
        const float u = offset.dotProduct(p);
        if (u < 0.0f || u > determinant)
            return false;
        q = edge1.crossProduct(offset);
        const float v = direction.dotProduct(q);
        if (v < 0.0f || u + v > determinant)
            return false;
    } else if (determinant < -epsilon) {
        const vector3df offset = origin - v0;
        const float u = offset.dotProduct(p);
        if (u > 0.0f || u < determinant)
            return false;
        q = edge1.crossProduct(offset);
        const float v = direction.dotProduct(q);
        if (v > 0.0f || u + v < determinant)
            return false;
    } else {
        return false;
    }
    const float distance = edge2.dotProduct(q) * (1.0f / determinant);
    if (distance < 0.0f || distance > 1.0f)
        return false;
    *t = distance;
    if (point)
        *point = origin + direction * distance;
    return true;
}

// Casts a segment against the three- or four-cornered cap of a static polygon. The normal
// faces the other way for polygons marked with the 999999 height.
bool PhysicAttributes::IntersectRayCapping(const vector3df& origin, const vector3df& direction,
                                           b2PolygonShape* shape, Box2DUserInfo* info, float* t,
                                           vector3df* point, vector3df* normal)
{
    const int count = shape->vertexCount;
    const vector3df center(shape->body->xf.position.x * 100.0f, shape->body->xf.position.y * 100.0f, 0.0f);
    const b2Vec2* vertices = shape->getVertices();
    const vector3df v0(vertices[0].x * 100.0f, vertices[0].y * 100.0f, info->first);
    const vector3df v1(vertices[1].x * 100.0f, vertices[1].y * 100.0f, info->second);
    const vector3df v2(vertices[2].x * 100.0f, vertices[2].y * 100.0f, info->third);
    if (!IntersectRayTriangle(origin, direction, center + v0, center + v1, center + v2, t, point)) {
        if (count == 3)
            return false;
        const vector3df v3(vertices[3].x * 100.0f, vertices[3].y * 100.0f, info->fourth);
        if (!IntersectRayTriangle(origin, direction, center + v0, center + v2, center + v3, t, point))
            return false;
        if (info->height == 999999.0f) {
            const vector3df second = v3 - v0;
            const vector3df first = v2 - v0;
            *normal = -first.crossProduct(second).normalize();
        } else {
            const vector3df second = v3 - v0;
            const vector3df first = v2 - v0;
            *normal = first.crossProduct(second).normalize();
        }
        return true;
    }
    if (info->height == 999999.0f) {
        const vector3df second = v2 - v0;
        const vector3df first = v1 - v0;
        *normal = -first.crossProduct(second).normalize();
    } else {
        const vector3df second = v2 - v0;
        const vector3df first = v1 - v0;
        *normal = first.crossProduct(second).normalize();
    }
    return true;
}

CollisionMesh::~CollisionMesh() {}

// Two-sided Moller-Trumbore test of one triangle with a deferred division.
bool CollisionMesh::intersectRayTriangle(const vector3df& origin, const vector3df& direction,
                                         unsigned int triangle, float& t, vector3df& hit) const
{
    const float epsilon = 0.000001f;
    const int a = triangles[triangle].a;
    const int b = triangles[triangle].b;
    const int c = triangles[triangle].c;
    vector3df v0 = transformed[a].value();
    vector3df v1 = transformed[b].value();
    vector3df v2 = transformed[c].value();
    vector3df edge1 = v1 - v0;
    vector3df edge2 = v2 - v0;
    vector3df p = edge2.crossProduct(direction);
    float determinant = edge1.dotProduct(p);
    vector3df q;
    float u, v;
    if (determinant > epsilon) {
        vector3df offset = origin - v0;
        u = offset.dotProduct(p);
        if (u < 0.0f || u > determinant)
            return false;
        q = edge1.crossProduct(offset);
        v = direction.dotProduct(q);
        if (v < 0.0f || u + v > determinant)
            return false;
    } else if (determinant < -epsilon) {
        vector3df offset = origin - v0;
        u = offset.dotProduct(p);
        if (u > 0.0f || u < determinant)
            return false;
        q = edge1.crossProduct(offset);
        v = direction.dotProduct(q);
        if (v > 0.0f || u + v < determinant)
            return false;
    } else {
        return false;
    }
    float inverse = 1.0f / determinant;
    t = edge2.dotProduct(q) * inverse;
    hit = origin + direction * t;
    return true;
}

// After a bounding-box rejection test, the segment is cast as a ray against every
// triangle; the nearest hit in front of the start inside the segment wins.
bool CollisionMesh::intersectLine(const line3df& line, float& outT, vector3df& outPoint) const
{
    float t = 3.40282347e+38f;
    outT = 1.0f;
    float tNear;
    float tFar;
    bool found = false;
    if (box.intersectsWithSegment(line, tNear, tFar)) {
        const vector3df direction = line.end - line.start;
        vector3df hit;
        for (unsigned int i = 0; i < triangles.size(); ++i) {
            if (intersectRayTriangle(line.start, direction, i, t, hit) && t > 0.0f && t < outT) {
                outT = t;
                outPoint = hit;
                found = true;
            }
        }
    }
    return found;
}

// Casts a vertical line against a vehicle's collision mesh (+0x348, valid when +0x344 is set).
float PhysicAttributes::getCarHeight(const vector3df& position, float top, Vehicle* vehicle, float bottom)
{
    if (vehicle->m_collision) {
        CollisionMesh* mesh = vehicle->getCollisionMesh();
        const aabbox3df& box = mesh->getAABB();
        const float minY = box.MinEdge.Y;
        const float maxY = box.MaxEdge.Y;
        const float minX = box.MinEdge.X;
        const float maxX = box.MaxEdge.X;
        const float x = position.X;
        if (x > maxX || x < minX)
            return -999999.0f;
        const float y = position.Y;
        if (y > maxY || y < minY)
            return -999999.0f;
        const line3df line = makeLine(x, y, top, x, y, bottom - 100.0f);
        float distance;
        vector3df point(0.0f, 0.0f, 0.0f);
        if (mesh->intersectLine(line, distance, point) && point.Z > -999999.0f)
            return point.Z;
    }
    return -999999.0f;
}

// Rebuilds the cliff collision bodies around the triangle of one record: its own corners, the
// outer corner of each neighbour, then the triangle fan around each corner.
void PhysicAttributes::UpdateEdgesCollisions(int slot)
{
    PhysicInfo& current = m_infos[slot];
    if (!current.onGround)
        return;
    for (int i = 0; i < 12; ++i) {
        if (current.bodies[i]) {
            if (current.bodies[i]->userData) {
                delete static_cast<Box2DUserInfo*>(current.bodies[i]->userData);
                current.bodies[i]->userData = 0;
            }
            s_world->DestroyBody(current.bodies[i]);
            current.bodies[i] = 0;
        }
    }

    const unsigned short* const indices = s_heightmapIndex[current.region];
    unsigned short vertices[3];
    vertices[0] = indices[current.surface];
    vertices[1] = indices[current.surface + 1];
    vertices[2] = indices[current.surface + 2];
    AddCollisionShapes(slot, vertices[0]);
    AddCollisionShapes(slot, vertices[1]);
    AddCollisionShapes(slot, vertices[2]);

    for (int edge = 0; edge < 3; ++edge) {
        const unsigned short ownSurface = current.surface;
        const unsigned short ownRegion = current.region;
        const unsigned short index = ownSurface / 3;
        const unsigned int link = s_neighbors[ownRegion][edge][index];
        int surface = (link & 0x1fff) * 3;
        if (surface == kNoSurface)
            continue;
        int region = link >> 13;
        const unsigned short* const neighborIndices = s_heightmapIndex[region];
        // Inferred: only the first own corner has a local. Retail loads it once in front of the
        // loop, and the operand order of its test needs a name older than the candidate's.
        const unsigned short firstCorner = s_heightmapIndex[ownRegion][ownSurface];
        for (int k = 0; k < 3; ++k) {
            const unsigned short candidate = neighborIndices[surface + k];
            if (firstCorner != candidate
                && candidate != s_heightmapIndex[ownRegion][ownSurface + 1]
                && candidate != s_heightmapIndex[ownRegion][ownSurface + 2]) {
                AddCollisionShapes(slot, candidate);
                break;
            }
        }

        int previousSurface = ownSurface;
        int previousRegion = ownRegion;
        unsigned short** neighbors = s_neighbors[region];
        bool finished = false;
        while (!finished) {
            for (int j = 0; j < 3; ++j) {
                const unsigned int next = neighbors[j][surface / 3];
                const int nextSurface = (next & 0x1fff) * 3;
                if (nextSurface == kNoSurface) {
                    finished = true;
                    break;
                }
                const int nextRegion = next >> 13;
                if (previousRegion == nextRegion && previousSurface == nextSurface)
                    continue;
                const unsigned short corner = vertices[edge];
                const unsigned short* const nextIndices = s_heightmapIndex[nextRegion];
                for (int k = 0; k < 3; ++k) {
                    if (nextIndices[nextSurface + k] == corner) {
                        const unsigned short candidate = nextIndices[nextSurface + (k + 2) % 3];
                        if (candidate != vertices[0] && candidate != vertices[1]
                            && candidate != vertices[2]) {
                            AddCollisionShapes(slot, candidate);
                            previousRegion = region;
                            region = nextRegion;
                            neighbors = s_neighbors[nextRegion];
                            previousSurface = surface;
                            surface = nextSurface;
                            j = 0;
                        } else {
                            finished = true;
                        }
                        break;
                    }
                }
                if (finished)
                    break;
            }
        }
    }
}

namespace glitch {
namespace core {
namespace detail {
template <class T> class CMatrix4Base {
public:
    void mult34(const CMatrix4Base<T>& other, CMatrix4Base<T>& out) const;
    T M[16];
};
}
// The full matrix with its identity flag.
class Matrix4 : public detail::CMatrix4Base<float> {
public:
    Matrix4()
    {
        __builtin_memset(M, 0, sizeof(M));
        M[0] = 1.0f;
        M[5] = 1.0f;
        M[10] = 1.0f;
        M[15] = 1.0f;
        identity = true;
    }
    bool identity;
};
}
}

namespace glitch { namespace scene {
class CollisionNodeBase;
} }
class CollisionNode {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13();
    virtual const glitch::core::Matrix4& getAbsoluteTransformation();   // +0x38
    virtual void v15();
    virtual const glitch::core::Matrix4& getRelativeTransformation();   // +0x40
};

// Extended data of a segment, or null without a segment.
static inline SSegmentExt* findExt(const BatchMesh* mesh, int index)
{
    return index != -1 && mesh->getExt(index) ? mesh->getExt(index) : 0;
}

// Batch segment behind a static shape, or null. The helper and its repeated tests are inferred; GCC
// removes the repetition. Retail's branch layout points to a helper that is inlined only after the
// branches are predicted, which this one is not (see docs/matches/PhysicUpdateManagedBroadPhase-research.md).
template <class Shape> inline SSegmentExt* segmentOf(Shape* shape)
{
    const int index = static_cast<PhysicsBodyData*>(shape->GetBody()->GetUserData())->segmentIndex;
    if (index == -1)
        return 0;
    return findExt(GS3DStuff::s_batchSceneNode->mesh, index);
}
extern template SSegmentExt* segmentOf(b2PolygonShape* shape);

// Inferred only from the branch estimate that retail's block order needs in the height limit below; retail
// holds no trace of these names. The empty function is inlined after the branches are predicted, so the call leaves no code.
template <typename T>
struct PairTrace {
    static void event() {}
};
extern template struct PairTrace<int>;

static inline void pairTrace(void (*event)())
{
    event();
}

// Inferred helper: a member of an extern template that contains a call is inlined after the branches are
// predicted, so its early return keeps its estimate.
template <typename T>
struct PairMargin {
    static float of(const LevelObject* owner)
    {
        if (GameObjectManager::isVehicle(owner))
            return 30.0f;
        return 40.0f;
    }
};
extern template struct PairMargin<int>;

// True if two boxes overlap in X and Y.
static inline bool overlapsInPlane(const aabbox3df& a, const aabbox3df& b)
{
    return a.MinEdge.X <= b.MaxEdge.X && a.MaxEdge.X >= b.MinEdge.X
        && a.MinEdge.Y <= b.MaxEdge.Y && a.MaxEdge.Y >= b.MinEdge.Y;
}

// Walks the managed pairs of a moving object and a static polygon: drops the pairs that no
// longer overlap, updates the height limits of the object and of each wheel, puts vehicles on
// their wheels, refilters pairs whose height overlap changed, moves the collision meshes and
// finds the car roof below the player.
void PhysicAttributes::UpdateManagedBroadPhase()
{
    for (BroadPhasePairs::iterator it = managedPairs()->begin(); it != managedPairs()->end();) {
        ManagedBroadPhasePair& pair = *it;
        pair.updateAABB();
        if (!pair.isIntersecting2D()) {
            BroadPhasePairs::iterator next = it;
            ++next;
            managedPairs()->erase(it);
            it = next;
            continue;
        }
        Box2DUserInfo* heights = static_cast<Box2DUserInfo*>(pair.shapeA->GetBody()->GetUserData());
        PhysicsBodyData* info = static_cast<PhysicsBodyData*>(pair.shapeB->GetBody()->GetUserData());
        SSegmentExt* segment = segmentOf(pair.shapeA);
        // `!segment` is redundant and inferred from the branch estimates; it leaves no code.
        if (!pair.flagB && (!isWaterSegment(segment) || !segment)) {
            const float distance = pair.PointCollisionDistance(info->owner->getPosition());
            const float margin = PairMargin<int>::of(info->owner);
            if (pair.flagC && pair.boxA.MaxEdge.Z > info->owner->physics->m_minHeight
                && info->owner->getPosition().Z - distance > info->owner->physics->m_minHeight
                && (pair.boxA.MaxEdge.Z - margin < pair.boxB.MinEdge.Z
                    || distance >= 0.0f)) {
                info->owner->physics->m_minHeight = info->owner->getPosition().Z;
                info->owner->physics->m_up = pair.GetStaticCollisionNormal();
            } else if (!pair.flagC && pair.boxA.MinEdge.Z < info->owner->physics->m_maxHeight
                && info->owner->getPosition().Z - distance < info->owner->physics->m_maxHeight
                && (margin + pair.boxA.MinEdge.Z > pair.boxB.MaxEdge.Z
                    || distance + (pair.boxB.MaxEdge.Z - pair.boxB.MinEdge.Z) - margin <= 0.0f)) {
                info->owner->physics->m_maxHeight = info->owner->getPosition().Z - distance;
            }
        }
        const int count = info->owner->physics->GetPhysicInfoCount();
        vector3df point(0.0f, 0.0f, 0.0f);
        for (int i = 0; i < count; ++i) {
            if (i == 0)
                point = info->owner->getPosition() * 0.01f;
            else
                point = reinterpret_cast<Vehicle*>(info->owner)->getWheel(i - 1)->position * 0.01f;
            PhysicInfo* infos = info->owner->physics->m_infos;
            // The two flags of the water test, and the local `character` below, are inferred from the branch
            // estimates only; they leave no code.
            bool inWater = false;
            if (pair.shapeA->TestPoint(pair.shapeA->GetBody()->GetXForm(), b2Vec2(point.X, point.Y))) {
                const bool water = isWaterSegment(segment);
                inWater = water;
                if (!water) {
                    const float height = pair.flagB ? pair.boxA.MaxEdge.Z : pair.getGroundHeight(point);
                    PhysicInfo& slot = infos[i];
                    GameObjectManager::isVehicle(info->owner);
                    if (pair.flagC || pair.flagB) {
                        if (height > slot.minHeight
                            && height < (GameObjectManager::isVehicle(info->owner)
                                             ? point.Z * 100.0f + 100.0f
                                             : (pairTrace(PairTrace<int>::event), (pair.boxB.MinEdge.Z + pair.boxB.MaxEdge.Z) * 0.5f))) {
                            if (GameObjectManager::isVehicle(info->owner)
                                    || (GameObjectManager::isCharacter(info->owner)
                                        && !static_cast<Character*>(info->owner)->unknown455
                                        && !static_cast<Character*>(info->owner)->enterFlags[1]
                                        && !static_cast<Character*>(info->owner)->enterFlags[2]
                                        && !static_cast<Character*>(info->owner)->enterFlags[3])
                                    || GameObjectManager::isProjectile(info->owner)) {
                                const b2PolygonShape* ground = reinterpret_cast<const b2PolygonShape*>(pair.shapeA);
                                const b2Vec2& origin = ground->body->xf.position;
                                const b2Vec2 corner0 = origin + ground->getVertices()[0];
                                const b2Vec2 corner1 = origin + ground->getVertices()[1];
                                const b2Vec2 corner2 = origin + ground->getVertices()[2];
                                slot.planeNormal = vector3df(corner0.x, corner0.y, heights->first);
                                slot.vector176 = vector3df(corner1.x, corner1.y, heights->second);
                                slot.vector188 = vector3df(corner2.x, corner2.y, heights->third);
                                slot.unknown200 = pair.flagB;
                                slot.minHeight = height;
                                slot.normal = pair.GetStaticCollisionNormal();
                                info->owner->physics->m_minHeight = slot.minHeight;
                                info->owner->physics->m_up = slot.normal;
                            }
                        }
                    } else {
                        // The test of flagB is inferred only from the branch estimates; it leaves no code.
                        if (!pair.flagB && height < slot.maxHeight) {
                            if (GameObjectManager::isVehicle(info->owner)
                                    || (GameObjectManager::isCharacter(info->owner)
                                        && !static_cast<Character*>(info->owner)->unknown455
                                        && !static_cast<Character*>(info->owner)->enterFlags[1]
                                        && !static_cast<Character*>(info->owner)->enterFlags[2]
                                        && !static_cast<Character*>(info->owner)->enterFlags[3])
                                    || GameObjectManager::isProjectile(info->owner)) {
                                if (height > point.Z * 100.0f) {
                                    const signed char type = LevelObject::s_type[info->owner->objectType];
                                    if (type == 5)
                                        slot.maxHeight = height - reinterpret_cast<Vehicle*>(info->owner)->m_roofHeight;
                                    else
                                        slot.maxHeight = height - (-point.Z * 100.0f + pair.boxB.MaxEdge.Z + (type == 6 ? 0.0f : 15.0f));
                                    slot.offset = pair.GetStaticCollisionNormal();
                                    info->owner->physics->m_maxHeight = height;
                                }
                            }
                        }
                    }
                }
            }
            if (inWater) {
                const bool character = GameObjectManager::isCharacter(info->owner);
                if (character) {
                    if (static_cast<Character*>(info->owner)->isInWater())
                        info->owner->physics->m_waterLevel = GS3DStuff::s_batchSceneNode->batchMesh()
                            ->getSegmentCenter(reinterpret_cast<void*>(heights->segmentIndex)).Z;
                }
                if (!character && GameObjectManager::isVehicle(info->owner)
                    && reinterpret_cast<Vehicle*>(info->owner)->isOnWater())
                    info->owner->physics->m_waterLevel = GS3DStuff::s_batchSceneNode->batchMesh()
                        ->getSegmentCenter(reinterpret_cast<void*>(heights->segmentIndex)).Z;
            }
        }
        ++it;
    }

    for (int i = 0; i < GS3DStuff::s_vehicles.size(); ++i) {
        Vehicle* vehicle = GS3DStuff::s_vehicles[i];
        LevelObject* object = reinterpret_cast<LevelObject*>(vehicle);
        if (!object->physics)
            continue;
        for (int j = 0; j < vehicle->m_wheelCount; ++j) {
            const int index = j + 1;
            PhysicInfo& slot = object->physics->m_infos[index];
            if (slot.minHeight > vehicle->getWheel(j)->position.Z)
                vehicle->getWheel(j)->position.Z = slot.minHeight;
        }
        vector3df position = object->getPosition();
        float total = 0.0f;
        for (int j = 0; j < vehicle->getWheelCount(); ++j)
            total += vehicle->getWheel(j)->position.Z;
        position.Z = total / (float)vehicle->m_wheelCount - vehicle->m_wheelOffset;
        vehicle->m_node->setPosition(position);
        vehicle->m_node->updateAbsolutePosition(false);
    }

    for (BroadPhasePairs::iterator it = managedPairs()->begin(); it != managedPairs()->end(); ++it) {
        const PhysicsBodyData* data = static_cast<const PhysicsBodyData*>(it->shapeA->GetBody()->GetUserData());
        const int intersecting = (data->segmentIndex != -1
                && GS3DStuff::s_batchSceneNode->mesh->getExt(data->segmentIndex)
                && GS3DStuff::s_batchSceneNode->mesh->getExt(data->segmentIndex)->type == 10)
            || it->isIntersectingZ();
        if (it->flagA && !intersecting) {
            s_world->Refilter(it->shapeA);
            it->flagA = false;
        } else if (!it->flagA) {
            if (intersecting) {
                s_world->Refilter(it->shapeA);
                it->flagA = true;
            }
        }
    }

    for (unsigned int i = 0; i < GS3DStuff::s_vehicles.size(); ++i) {
        Vehicle* vehicle = GS3DStuff::s_vehicles[i];
        if (vehicle && vehicle->m_collision) {
            glitch::core::Matrix4 matrix;
            CollisionNode* node = static_cast<CollisionNode*>(vehicle->m_collision);
            reinterpret_cast<CollisionNode*>(reinterpret_cast<glitch::scene::ISceneNode*>(node)->getParent())->getAbsoluteTransformation()
                .mult34(node->getRelativeTransformation(), matrix);
            vehicle->getCollisionMesh()->transform(reinterpret_cast<const glitch::core::CMatrix4<float>&>(matrix));
        }
    }

    if (!Player::s_player->isInAVehicle() && Player::s_player->getBody()) {
        Player* player = Player::s_player;
        const int count = player->physics->GetPhysicInfoCount();
        for (int i = 0; i < count; ++i)
            player->physics->m_infos[i].lowSentinel = -999999.0f;
        for (unsigned int i = 0; i < GS3DStuff::s_vehicles.size(); ++i) {
            Vehicle* vehicle = GS3DStuff::s_vehicles[i];
            LevelObject* object = reinterpret_cast<LevelObject*>(vehicle);
            if (vehicle && vehicle->m_collision && object->getBody() && !vehicle->driver) {
                PhysicsBodyData* info = static_cast<PhysicsBodyData*>(player->getBody()->GetUserData());
                object->getBody();
                const aabbox3df box = info->owner->getBoundingBox();
                // Declared and then assigned: retail loads the fields of the copy where they are used.
                aabbox3df carBox;
                carBox = vehicle->getCollisionMesh()->getAABB();
                if (!overlapsInPlane(box, carBox))
                    continue;
                const int slots = player->physics->GetPhysicInfoCount();
                for (int j = 0; j < slots; ++j) {
                    PhysicInfo* infos = player->physics->m_infos;
                    // Inferred local: GCC tests the flag apart until it threads the jumps.
                    const bool onRoof = player->usesEnterFlags && !player->enterFlags[0]
                        && player->m_roofVehicle == vehicle;
                    if (onRoof) {
                        const float height = getCarHeight(player->getPosition(), box.MaxEdge.Z, vehicle,
                                                          carBox.MinEdge.Z);
                        if (height == -999999.0f) {
                            if (!player->enterFlags[0]) {
                                player->usesEnterFlags = false;
                                player->m_roofVehicle = 0;
                                for (b2Shape* shape = player->getBody()->GetShapeList(); shape; shape = shape->next)
                                    s_world->Refilter(shape);
                            }
                        } else if (!player->enterFlags[0]) {
                            infos[j].lowSentinel = height;
                        }
                    }
                }
            }
        }
    }
    numContacts = 0;
}

// Inferred helper: a complete getExtent() vector would change the operand order in Persist.
static inline float getHeight(const aabbox3df& box)
{
    return box.MaxEdge.Z - box.MinEdge.Z;
}

// Inferred helper: the lines of Persist are temporaries, not named locals, in retail's schedule.
static inline line3df makeLine(const vector3df& start, const vector3df& end)
{
    line3df line = {start, end};
    return line;
}

// Inferred only from the branch estimates that retail's block order needs; retail holds no
// trace of these names. GCC inlines the empty function after it has estimated the branches,
// so a call leaves no code but makes its branch less likely.
template <typename T>
struct ContactTrace {
    static void event() {}
};
extern template struct ContactTrace<int>;

// Inferred helper, see ContactTrace.
static inline void contactTrace(void (*event)())
{
    event();
}

// Inferred helper: returning the comparison as a value explains the branch estimates of the wall conditions.
static inline bool isClimbable(const LevelObject* object)
{
    contactTrace(ContactTrace<int>::event);
    bool climbable = false;
    if (object->getType() == LevelObject::TYPE_CLIMBABLE)
        climbable = true;
    else
        contactTrace(ContactTrace<int>::event);
    return climbable;
}

// Returns its argument. The null test is inferred: it hides the following call from the branch estimate.
static inline const LevelObject* checkedObject(const LevelObject* object)
{
    if (!object)
        return 0;
    return object;
}

// Inferred helper: GCC inlines it after the branch estimates, which gives the frequencies of the wall blocks.
struct ContactScope {
    ContactScope() {}
};

// Inferred helper. Each side has its own copy, which GCC inlines after the branch estimates.
template <int Side> static bool canPlayerClimb(const LevelObject* object)
{
    if (!((object->physics->m_waterLevel != 0.0f || !Player::s_player->isInWater()) && !Player::s_player->unknown455
          && !Player::s_player->enterFlags[0] && !Player::s_player->isCovered() && !Player::s_player->unknown45d))
        return false;
    ContactScope scope;
    return (Player::s_player->movementFlags & 1) != 0;
}

// Handles a lasting contact: rotor hits, climbing and hurdling of walls and vehicles, rounding of
// corners and vehicle collisions.
void ContactListener::Persist(const b2ContactPoint* point)
{
    PhysicsBodyData* firstData = 0;
    LevelObject* first = 0;
    if (point->shape1->GetBody()->GetUserData()) {
        first = static_cast<PhysicsBodyData*>(point->shape1->GetBody()->GetUserData())->owner;
        firstData = static_cast<PhysicsBodyData*>(point->shape1->GetBody()->GetUserData());
    }
    PhysicsBodyData* secondData = 0;
    LevelObject* second = 0;
    if (point->shape2->GetBody()->GetUserData()) {
        second = static_cast<PhysicsBodyData*>(point->shape2->GetBody()->GetUserData())->owner;
        secondData = static_cast<PhysicsBodyData*>(point->shape2->GetBody()->GetUserData());
    }

    if (point->shape1->IsSensor() && point->shape1->GetType() == 0
        && GameObjectManager::isHelicopter(first)) {
        if (!point->shape2->IsSensor())
            static_cast<Helicopter*>(first)->handleRotorCollision(second, point->position,
                                                                  point->shape2);
        return;
    }
    if (point->shape2->IsSensor() && point->shape2->GetType() == 0
        && GameObjectManager::isHelicopter(second)) {
        if (!point->shape1->IsSensor())
            static_cast<Helicopter*>(second)->handleRotorCollision(first, point->position,
                                                                   point->shape2);
        return;
    }

    bool climb1 = (!second || isClimbable(second)) && first
        && GameObjectManager::isCharacter(checkedObject(first)) && static_cast<Character*>(first)->isCurrentPlayer()
        && !point->shape2->IsSensor()
        && canPlayerClimb<1>(first);
    if (climb1) {
        // Inferred: retail keeps no trace of this second test. GCC removes it after the branch
        // estimates; it halves the frequencies of the wall blocks, and its negated copy
        // decides the operand order of the products below.
        if (!climb1) {
        } else {
            float lift = 0.0f;
            float limit = 110.0f;
            if (Player::s_player->isInWater()) {
                limit = 210.0f;
                lift = 100.0f;
            }
            const float height = secondData->top - Player::s_player->getPosition().Z;
            if (limit >= height && secondData->top - Player::s_player->getPosition().Z >= 40.0f
                && point->shape2->GetType() == 1) {
                glitch::core::quaternion rotation;
                const vector3df inward(-point->normal.x, -point->normal.y, 0.0f);
                if (inward.dotProduct(
                        rotation.fromAngleAxis(-Player::s_player->heading, vector3df(0.0f, 0.0f, 1.0f))
                        * (CameraManager::getInstance()->getLookAt()
                           - CameraManager::getInstance()->getPosition()).normalize()) > 0.707f
                    && Player::s_player->getFront().dotProduct(vector3df(point->normal.x, point->normal.y, 0.0f))
                        <= -0.707f) {
                    const b2Vec2 normal = point->normal;
                    const b2OBB box = reinterpret_cast<const b2PolygonShape*>(point->shape2)->obb;
                    const float thickness = 2.0f * __builtin_fabsf(b2Dot(normal,
                        b2Mul(point->shape2->GetBody()->GetXForm().R, b2Mul(box.R, box.extents))));
                    if (thickness > 0.15f) {
                        vector3df hit;
                        if (!Player::s_player->TestRay(Player::s_player->getPosition() + vector3df(0.0f, 0.0f, lift + 120.0f),
                                         -vector3df(point->normal.x, point->normal.y, 0.0f) * 160.0f,
                                         false, true, false, &hit, 0, 0, 0)) {
                            if ((Player::s_player->getPosition() + vector3df(0.0f, 0.0f, lift + 120.0f) - hit).getLengthSQ()
                                    > 6400.0f
                                && Player::s_player->TestRay(Player::s_player->getPosition() + vector3df(0.0f, 0.0f, lift + 120.0f)
                                            - vector3df(point->normal.x, point->normal.y, 0.0f) * 80.0f,
                                        vector3df(0.0f, 0.0f, getHeight(Player::s_player->getBoundingBox())),
                                        false, false, false, 0, 0, 0, 0)
                                && Player::s_player->canClimb())
                                Player::s_player->climb(reinterpret_cast<Box2DUserInfo*>(secondData),
                                          vector3df(point->normal.x, point->normal.y, 0.0f));
                        } else if (Player::s_player->canClimb()) {
                            if (thickness <= 1.1f
                                && !Player::s_player->TestRay(Player::s_player->getPosition() + vector3df(0.0f, 0.0f, 60.0f)
                                                    - vector3df(point->normal.x, point->normal.y, 0.0f) * 160.0f,
                                                vector3df(30.0f, 0.0f, -120.0f), false, true, false, &hit,
                                                0, 0, 0)) {
                                if ((Player::s_player->getPosition() + vector3df(0.0f, 0.0f, 60.0f)
                                     - vector3df(point->normal.x, point->normal.y, 0.0f) * 160.0f - hit)
                                        .getLengthSQ() > 0.0f)
                                    Player::s_player->hurdle(vector3df(point->normal.x, point->normal.y, 0.0f));
                                else if (Player::s_player->TestRay(Player::s_player->getPosition() + vector3df(0.0f, 0.0f, lift + 120.0f)
                                            - vector3df(point->normal.x, point->normal.y, 0.0f) * 80.0f,
                                        vector3df(0.0f, 0.0f, getHeight(Player::s_player->getBoundingBox())),
                                        false, false, false, 0, 0, 0, 0))
                                    Player::s_player->climb(reinterpret_cast<Box2DUserInfo*>(secondData),
                                              vector3df(point->normal.x, point->normal.y, 0.0f));
                            } else if (Player::s_player->TestRay(Player::s_player->getPosition() + vector3df(0.0f, 0.0f, lift + 120.0f)
                                            - vector3df(point->normal.x, point->normal.y, 0.0f) * 80.0f,
                                        vector3df(0.0f, 0.0f, getHeight(Player::s_player->getBoundingBox())),
                                        false, false, false, 0, 0, 0, 0)) {
                                Player::s_player->climb(reinterpret_cast<Box2DUserInfo*>(secondData),
                                          vector3df(point->normal.x, point->normal.y, 0.0f));
                            }
                        }
                    }
                }
            }
        }
    }
    bool climb2 = (!first || isClimbable(first)) && second
        && GameObjectManager::isCharacter(checkedObject(second)) && static_cast<Character*>(second)->isCurrentPlayer()
        && !point->shape1->IsSensor()
        && canPlayerClimb<2>(second);
    if (climb2) {
        // Inferred second test, as for the first shape.
        if (!climb2) {
        } else {
            float lift = 0.0f;
            float limit = 110.0f;
            if (Player::s_player->isInWater()) {
                limit = 210.0f;
                lift = 100.0f;
            }
            const float height = firstData->top - Player::s_player->getPosition().Z;
            if (limit >= height && firstData->top - Player::s_player->getPosition().Z >= 40.0f
                && point->shape1->GetType() == 1) {
                glitch::core::quaternion rotation;
                const vector3df inward(-point->normal.x, -point->normal.y, 0.0f);
                if (inward.dotProduct(
                        rotation.fromAngleAxis(-Player::s_player->heading, vector3df(0.0f, 0.0f, 1.0f))
                        * (CameraManager::getInstance()->getLookAt()
                           - CameraManager::getInstance()->getPosition()).normalize()) > 0.707f
                    && Player::s_player->getFront().dotProduct(vector3df(point->normal.x, point->normal.y, 0.0f))
                        <= -0.707f) {
                    const b2Vec2 normal = point->normal;
                    const b2OBB box = reinterpret_cast<const b2PolygonShape*>(point->shape1)->obb;
                    const float thickness = 2.0f * __builtin_fabsf(b2Dot(normal,
                        b2Mul(point->shape1->GetBody()->GetXForm().R, b2Mul(box.R, box.extents))));
                    if (thickness > 0.15f) {
                        vector3df hit;
                        if (!Player::s_player->TestRay(Player::s_player->getPosition() + vector3df(0.0f, 0.0f, lift + 120.0f),
                                         -vector3df(point->normal.x, point->normal.y, 0.0f) * 160.0f,
                                         false, true, false, &hit, 0, 0, 0)) {
                            if ((Player::s_player->getPosition() + vector3df(0.0f, 0.0f, lift + 120.0f) - hit).getLengthSQ()
                                    > 6400.0f
                                && Player::s_player->TestRay(Player::s_player->getPosition() + vector3df(0.0f, 0.0f, lift + 120.0f)
                                            - vector3df(point->normal.x, point->normal.y, 0.0f) * 80.0f,
                                        vector3df(0.0f, 0.0f, getHeight(Player::s_player->getBoundingBox())),
                                        false, false, false, 0, 0, 0, 0)
                                && Player::s_player->canClimb())
                                Player::s_player->climb(reinterpret_cast<Box2DUserInfo*>(firstData),
                                          vector3df(point->normal.x, point->normal.y, 0.0f));
                        } else if (Player::s_player->canClimb()) {
                            if (thickness <= 1.1f
                                && !Player::s_player->TestRay(Player::s_player->getPosition() + vector3df(0.0f, 0.0f, 60.0f)
                                                    - vector3df(point->normal.x, point->normal.y, 0.0f) * 160.0f,
                                                vector3df(30.0f, 0.0f, -120.0f), false, true, false, &hit,
                                                0, 0, 0)) {
                                if ((Player::s_player->getPosition() + vector3df(0.0f, 0.0f, 60.0f)
                                     - vector3df(point->normal.x, point->normal.y, 0.0f) * 160.0f - hit)
                                        .getLengthSQ() > 1.0f)
                                    Player::s_player->hurdle(vector3df(point->normal.x, point->normal.y, 0.0f));
                                else if (Player::s_player->TestRay(Player::s_player->getPosition() + vector3df(0.0f, 0.0f, lift + 120.0f)
                                            - vector3df(point->normal.x, point->normal.y, 0.0f) * 80.0f,
                                        vector3df(0.0f, 0.0f, getHeight(Player::s_player->getBoundingBox())),
                                        false, false, false, 0, 0, 0, 0))
                                    Player::s_player->climb(reinterpret_cast<Box2DUserInfo*>(firstData),
                                              vector3df(point->normal.x, point->normal.y, 0.0f));
                            } else if (Player::s_player->TestRay(Player::s_player->getPosition() + vector3df(0.0f, 0.0f, lift + 120.0f)
                                            - vector3df(point->normal.x, point->normal.y, 0.0f) * 80.0f,
                                        vector3df(0.0f, 0.0f, getHeight(Player::s_player->getBoundingBox())),
                                        false, false, false, 0, 0, 0, 0)) {
                                Player::s_player->climb(reinterpret_cast<Box2DUserInfo*>(firstData),
                                          vector3df(point->normal.x, point->normal.y, 0.0f));
                            }
                        }
                    }
                }
            }
        }
    }

    if (!ScriptManager::getInstance()->isInCinematic() && firstData && firstData->owner && secondData
        && secondData->owner) {
        b2Shape* shape1 = point->shape1;
        b2Shape* shape2 = point->shape2;
        b2Vec2 normal = point->normal;
        Character* character = 0;
        Vehicle* vehicle = 0;
        b2Shape* shape = 0;
        if (GameObjectManager::isCharacter(firstData->owner)
            && static_cast<Character*>(firstData->owner)->isCurrentPlayer()
            && GameObjectManager::isVehicle(secondData->owner)) {
            character = static_cast<Character*>(firstData->owner);
            vehicle = static_cast<Vehicle*>(secondData->owner);
            shape = shape2;
            normal = b2Vec2(-normal.x, -normal.y);
        } else if (GameObjectManager::isCharacter(secondData->owner)
                   && static_cast<Character*>(secondData->owner)->isCurrentPlayer()
                   && GameObjectManager::isVehicle(firstData->owner)) {
            vehicle = static_cast<Vehicle*>(firstData->owner);
            character = static_cast<Character*>(secondData->owner);
            shape = shape1;
        }
        if (shape && shape->GetType() == 0 && vehicle->m_collision && !vehicle->driver
            && !vehicle->isInWater()) {
            if (!character->unknown455 && !character->enterFlags[0]
                && !character->isCovered() && !character->unknown45d && (character->movementFlags & 1)) {
                vector3df front = character->getFront();
                front.normalize();
                vector3df direction(normal.x, normal.y, 0.0f);
                direction.normalize();
                if (front.dotProduct(direction) <= -0.866f) {
                    const vector3df from = Player::s_player->getPosition()
                        + vector3df(0.0f, 0.0f, g_collisionUpperDistance) - Player::s_player->getFront() * 30.0f;
                    const vector3df to = from + Player::s_player->getFront() * g_collisionFrontDistance;
                    float distance = 0.0f;
                    vector3df hit;
                    CollisionMesh* mesh = vehicle->getCollisionMesh();
                    bool blocked = mesh->intersectLine(makeLine(from, to), distance, hit);
                    const vector3df below = to + vector3df(0.0f, 0.0f, -g_collisionUpperDistance);
                    bool reached = mesh->intersectLine(makeLine(to, below), distance, hit);
                    if (character->canClimb()) {
                        if (!blocked) {
                            if (reached) {
                                character->enterFlags[0] = true;
                                character->enterFlags[1] = true;
                                character->usesEnterFlags = true;
                                character->turnToward(Player::s_player->getPosition()
                                                          - vector3df(normal.x, normal.y, 0.0f), false);
                                character->m_roofVehicle = vehicle;
                            }
                        }
                    }
                }
            }
        }
    }

    if (first && !second && first->getType() == LevelObject::TYPE_CHARACTER
        && static_cast<Character*>(first)->followsWalls)
        static_cast<Character*>(first)->roundCorner(vector3df(point->normal.x, point->normal.y, 0.0f));
    if (second && !first && second->getType() == LevelObject::TYPE_CHARACTER
        && static_cast<Character*>(second)->followsWalls)
        static_cast<Character*>(second)->roundCorner(vector3df(point->normal.x, point->normal.y, 0.0f));

    if (firstData) {
        contactTrace(ContactTrace<int>::event);
        if (firstData->owner == Player::s_player || Player::s_player == static_cast<Character*>(firstData->owner)) {
            contactTrace(ContactTrace<int>::event);
            ++numContacts;
        }
    }

    if (!point->shape1->IsSensor() && first && GameObjectManager::isVehicle(first)) {
        if (!point->shape2->IsSensor() && second) {
            if (GameObjectManager::isVehicle(second))
                static_cast<Vehicle*>(first)->persistCollision(1);
            else if (GameObjectManager::isCharacter(second))
                static_cast<Vehicle*>(first)->persistCollision(2);
        }
    }
    if (!point->shape2->IsSensor() && second && GameObjectManager::isVehicle(second)) {
        if (!point->shape1->IsSensor() && first) {
            if (GameObjectManager::isVehicle(first))
                static_cast<Vehicle*>(second)->persistCollision(1);
            else if (GameObjectManager::isCharacter(first))
                static_cast<Vehicle*>(second)->persistCollision(2);
        }
    }
}

// Copies one 208-byte record between attribute sets, refreshes its edge collisions, and
// copies the shared header fields at +0xc..+0x1c.
void PhysicAttributes::SetPhysicInfo(const PhysicAttributes& other, int sourceIndex, int targetIndex)
{
    const PhysicInfo& source = other.m_infos[sourceIndex];
    m_infos[targetIndex].vertex0 = source.vertex0;
    m_infos[targetIndex].vertex1 = source.vertex1;
    m_infos[targetIndex].vertex2 = source.vertex2;
    m_infos[targetIndex].region = source.region;
    m_infos[targetIndex].surface = source.surface;
    m_infos[targetIndex].normal = source.normal;
    m_infos[targetIndex].active = true;
    m_infos[targetIndex].position = source.position;
    m_infos[targetIndex].minHeight = source.minHeight;
    m_infos[targetIndex].maxHeight = source.maxHeight;
    m_infos[targetIndex].offset = source.offset;
    UpdateEdgesCollisions(targetIndex);
    m_minHeight = other.m_minHeight;
    m_maxHeight = other.m_maxHeight;
    m_up = other.m_up;
}

// Unpacks a heightmap vertex of three shorts; X and Y are stored in quarter units.
static inline vector3df unpackVertex(const short* vertex)
{
    return vector3df(vertex[0] * 4, vertex[1] * 4, vertex[2]);
}

static inline vector3df packedVertex(int region, int index)
{
    return unpackVertex(reinterpret_cast<const short*>(
        &PhysicAttributes::s_heightmapPosition[PhysicAttributes::s_heightmapIndex[region][index]]));
}

// Finds the walkable heightmap triangle that contains the position in XY and stores its
// region, first index, corners, normal and the queried position.
void PhysicAttributes::SetHeightAttributes(const vector3df& position, PhysicInfo& info)
{
    for (int region = 0; region < s_meshBufferCnt; ++region) {
        for (unsigned int index = 0; index < s_neighborsCnt[region]; index += 3) {
            const unsigned short flags = s_neighbors[region][3][index / 3];
            if ((flags & 3) == 1 || (flags & 3) == 2)
                continue;
            const vector3df a = packedVertex(region, index);
            const vector3df b = packedVertex(region, index + 1);
            const vector3df c = packedVertex(region, index + 2);
            const vector3df pa = position - a;
            const vector3df pb = position - b;
            const vector3df pc = position - c;
            const vector3df ab = b - a;
            const vector3df bc = c - b;
            const vector3df ca = a - c;
            if (pa.Y * ab.X - pa.X * ab.Y < 0.0f || pb.Y * bc.X - pb.X * bc.Y < 0.0f
                || pc.Y * ca.X - pc.X * ca.Y < 0.0f)
                continue;
            info.region = region;
            info.surface = index;
            info.vertex0 = a;
            info.vertex1 = b;
            info.vertex2 = c;
            const vector3df ba = a - b;
            const vector3df cb = c - b;
            info.normal = cb.crossProduct(ba).normalize();
            info.active = true;
            info.position = position;
            return;
        }
    }
}

static inline const float& minReference(const float& a, const float& b) { return a < b ? a : b; }
static inline const float& maxReference(const float& a, const float& b) { return a < b ? b : a; }

// The packed vertex behind an index of a region. This helper and the two below are inferred: the unsigned sum gives
// retail's operand order (triangle + corner) for the first vertex, and the height read through its own accessor gives
// retail's stack slots.
static inline const short* vertexShorts(int region, int index)
{
    return reinterpret_cast<const short*>(
        &PhysicAttributes::s_heightmapPosition[PhysicAttributes::s_heightmapIndex[region][index]]);
}

static inline const short* cornerShorts(int region, unsigned short surface, int corner)
{
    return vertexShorts(region, static_cast<unsigned int>(surface) + corner);
}

static inline float vertexHeight(const short* vertex) { return vertex[2]; }

// Inferred: the velocity of a body by value. It keeps the normal in front of x in the first product, as in retail.
static inline b2Vec2 bodyVelocity(const b2Body& body)
{
    const b2Vec2 velocity = body.GetLinearVelocity();
    return b2Vec2(velocity.x, velocity.y);
}

// Adds a wall polygon for the cliff edges that meet in `vertex` and face the body of `slot`.
void PhysicAttributes::AddCollisionShapes(int slot, unsigned short vertex)
{
    const int count = s_cliffVertexKeyMap[vertex * 2 + 1];
    const int start = s_cliffVertexKeyMap[vertex * 2];
    if (count == 0)
        return;
    vector3df first, second, third, direction;
    b2Vec2 pointA, pointB;

    for (int t = 0; t < count; ++t) {
        const unsigned short triangle = s_cliffTriMap[start + t];
        if (triangle == 0xffff)
            continue;

        int corner = 0;
        for (; corner < 3; ++corner) {
            if (s_heightmapIndex[MATERIAL_TYPE_CLIFF][triangle + corner] == vertex)
                break;
        }

        const short* const a = cornerShorts(MATERIAL_TYPE_CLIFF, triangle, corner);
        first.set(a[0] * 4, a[1] * 4, vertexHeight(a));
        const short* const b = vertexShorts(MATERIAL_TYPE_CLIFF, triangle + (corner + 1) % 3);
        second.set(b[0] * 4, b[1] * 4, vertexHeight(b));
        const short* const c = vertexShorts(MATERIAL_TYPE_CLIFF, triangle + (corner + 2) % 3);
        third.set(c[0] * 4, c[1] * 4, vertexHeight(c));
        const vector3df edge1 = first - second;
        const vector3df edge2 = third - second;
        const vector3df normal = edge2.crossProduct(edge1).normalize();
        // Inferred: the record kept in a pointer, for the test of it at the length test below.
        PhysicInfo* const record = &m_infos[slot];
        if (normal.dotProduct(record->lastPosition - first) < 0.0f)
            continue;
        if (m_body) {
            // Inferred and steering: a second test of m_body. GCC folds it without code, but only after it has lowered
            // the estimated frequency of the code behind it.
            if (!m_body)
                continue;
            if (normal.dotProduct(vector3df(bodyVelocity(*m_body).x, bodyVelocity(*m_body).y, 0.0f)) > 0.0f)
                continue;
        }

        for (int edge = 0; edge < 2; ++edge) {
            switch (edge) {
            default:
                pointB = b2Vec2(first.X, first.Y);
                direction = first - second;
                pointA = b2Vec2(second.X, second.Y);
                if (MATERIAL_TYPE_CLIFF
                    == static_cast<unsigned int>(s_neighbors[MATERIAL_TYPE_CLIFF][corner][static_cast<unsigned short>(triangle / 3)]) >> 13) {
                    // Inferred: the unit's empty trace call. It leaves no code and makes the rejected edge less likely.
                    trace(PhysicTrace<int>::event);
                    continue;
                }
                break;
            case 1:
                direction = third - first;
                pointA = b2Vec2(first.X, first.Y);
                pointB = b2Vec2(third.X, third.Y);
                if (MATERIAL_TYPE_CLIFF
                    == static_cast<unsigned int>(s_neighbors[MATERIAL_TYPE_CLIFF][(corner + 2) % 3][static_cast<unsigned short>(triangle / 3)]) >> 13) {
                    // Inferred: the unit's empty trace call. It leaves no code and makes the rejected edge less likely.
                    trace(PhysicTrace<int>::event);
                    continue;
                }
                break;
            }

            const b2Vec2 position(pointA.x / 100.0f, pointA.y / 100.0f);
            for (int i = 0; i < m_infoCount; ++i) {
                const PhysicInfo* const info = &m_infos[i];
                bool found = false;
                int b = 0;
                do {
                    const b2Body* body = info->bodies[b];
                    if (!body)
                        break;
                    if (position.x == body->GetXForm().position.x
                        && position.y == body->GetXForm().position.y) {
                        found = true;
                        break;
                    }
                // Inferred and steering: an unused label. It keeps the loop latch a block of its own, which gives
                // retail's registers for the body and its offset. Retail's code does not show it.
                nextBody:;
                } while (++b < 12);
                if (found)
                    goto nextEdge;
            // Inferred and steering: an unused label. It keeps the block that counts `i` apart, with its own frequency.
            nextInfo:;
            }

            {
                PhysicInfo* const infos = m_infos;
                // A temporary for the quarter turn. It loads X before Y, as in retail (0x47e).
                const float x = direction.X;
                direction = vector3df(-direction.Y, x, 0.0f);
                direction.normalize();
                const b2Vec2 delta(pointB.x - pointA.x, pointB.y - pointA.y);
                // Inferred: the empty trace call in the arm of the single record, as at the neighbour tests.
                const float width = m_infoCount > 1 ? 300.0f : (trace(PhysicTrace<int>::event), 200.0f);
                // Inferred and steering: GCC folds the test of `record`, which leaves no code.
                if (record && (delta.x * delta.x + delta.y * delta.y) / 10000.0f > 0.0004f) {
                    PhysicInfo& info = infos[slot];
                    if (normal.dotProduct(direction) > 0.0f) {
                        b2BodyDef definition;
                        // Written from the point again, as in West Coast Hustle's iPad version; `position` gives other registers.
                        definition.position.x = pointA.x / 100.0f;
                        definition.position.y = pointA.y / 100.0f;
                        const float minimum = minReference(minReference(second.Z, first.Z), third.Z);
                        const float maximum = maxReference(third.Z, maxReference(first.Z, second.Z));
                        definition.userData = new (PHYSIC_ATTRIBUTES_FILE, 3508, 0)
                            Box2DUserInfo(0, minimum, maximum, 0.0f, 0.0f, false, reinterpret_cast<void*>(-1), 0.0f, 0.0f);
                        b2Body* const created = s_world->CreateBody(&definition);

                        b2PolygonDef shape;
                        shape.vertices[0].x = 0.0f;
                        shape.vertices[0].y = 0.0f;
                        shape.vertices[1].x = width * -direction.X / 100.0f;
                        shape.vertices[1].y = width * -direction.Y / 100.0f;
                        shape.vertices[2].x = (delta.x - width * direction.X) / 100.0f;
                        shape.vertices[2].y = (delta.y - width * direction.Y) / 100.0f;
                        shape.vertices[3].x = delta.x / 100.0f;
                        shape.vertices[3].y = delta.y / 100.0f;
                        shape.vertexCount = 4;
                        shape.density = 1.0f;
                        shape.filter.categoryBits = 0;
                        shape.filter.maskBits = 0xffff;
                        shape.filter.groupIndex = m_poolId + 1;
                        created->CreateShape(&shape);

                        for (int b = 0; b < 12; ++b) {
                            if (!info.bodies[b]) {
                                info.bodies[b] = created;
                                break;
                            }
                        }
                        break;
                    }
                }
            }
        nextEdge:;
        }
    }
}

// Crosses edge `edge` of the current triangle: walks to the neighbour behind it, or to an
// overlapping triangle that contains or is cut by the way from the last position. The centre
// of the triangle is computed and not used.
#define CROSS_HEIGHTMAP_EDGE(edge)                                                                    \
    {                                                                                                 \
        unsigned short* const* const neighbors = s_neighbors[info.region];                            \
        const unsigned short index = info.surface / 3;                                                \
        const unsigned short link = neighbors[edge][index];                                           \
        const unsigned short next = (link & 0x1fff) * 3;                                              \
        const unsigned short region = info.region;                                                    \
        const unsigned short surface = info.surface;                                                  \
        if (next != kNoSurface) {                                                                     \
            const unsigned short nextRegion = link >> 13;                                             \
            const unsigned short flags =                                                              \
                s_neighbors[nextRegion][3][static_cast<unsigned short>(next / 3)];                    \
            if ((flags & 3) != 1)                                                                     \
            if ((flags & 3) != 2)                                                                     \
            if ((flags & 0xfffc) != s_currentUsed)                                                    \
                goto cross##edge;                                                                     \
        }                                                                                             \
        {                                                                                             \
            const int count = s_overlappingCnt[region][index];                                        \
            for (int i = 0; i < count; ++i) {                                                         \
                info.region = s_overlapping[region][index][i] >> 13;                                  \
                info.surface = (s_overlapping[region][index][i] & 0x1fff) * 3;                        \
                const unsigned short flags =                                                          \
                    s_neighbors[info.region][3][static_cast<unsigned short>(info.surface / 3)];       \
                if ((flags & 3) == 1 || (flags & 3) == 2)                                             \
                    continue;                                                                         \
                if ((flags & 0xfffc) == s_currentUsed)                                                \
                    continue;                                                                         \
                const vector3df p0 = packedVertex(info.region, info.surface);                         \
                info.vertex0 = p0;                                                                    \
                const vector3df p1 = packedVertex(info.region, info.surface + 1);                     \
                info.vertex1 = p1;                                                                    \
                const vector3df p2 = packedVertex(info.region, info.surface + 2);                     \
                info.vertex2 = p2;                                                                    \
                pa = position - info.vertex0;                                                         \
                pb = position - info.vertex1;                                                         \
                pc = position - info.vertex2;                                                         \
                ab = info.vertex1 - info.vertex0;                                                     \
                bc = info.vertex2 - info.vertex1;                                                     \
                ca = info.vertex0 - info.vertex2;                                                     \
                if (SegmentsIntersect(info.position, position, info.vertex0, info.vertex1)            \
                    || SegmentsIntersect(info.position, position, info.vertex1, info.vertex2)         \
                    || SegmentsIntersect(info.position, position, info.vertex2, info.vertex0))        \
                    return GetHeight(slot, position, true, false);                                    \
                if (pa.Y * ab.X - pa.X * ab.Y >= 0.0f && pb.Y * bc.X - pb.X * bc.Y >= 0.0f            \
                    && pc.Y * ca.X - pc.X * ca.Y >= 0.0f)                                             \
                    return GetHeight(slot, position, false, false);                                   \
            }                                                                                         \
            if (slot == 0) {                                                                          \
                const vector3df center = (GetHeightmapPosition(region, surface)                       \
                    + GetHeightmapPosition(region, surface + 1)                                       \
                    + GetHeightmapPosition(region, surface + 2)) / 3.0f;                              \
                SetHeightAttributes(position, info);                                                  \
            }                                                                                         \
        }                                                                                             \
        goto done##edge;                                                                              \
    cross##edge: {                                                                                    \
            info.region = static_cast<unsigned short>(link >> 13);                                    \
            info.surface = next;                                                                      \
            info.vertex0 = GetHeightmapPosition(info.region, info.surface);                           \
            info.vertex1 = GetHeightmapPosition(info.region, info.surface + 1);                       \
            info.vertex2 = GetHeightmapPosition(info.region, info.surface + 2);                       \
            const vector3df back = info.vertex0 - info.vertex1;                                       \
            info.normal = (info.vertex2 - info.vertex1).crossProduct(back).normalize();               \
            info.active = true;                                                                       \
            return GetHeight(slot, position, crossing, false);                                        \
        }                                                                                             \
    }                                                                                                 \
    done##edge:

// Height of the ground under `position`, starting from the triangle in `slot`. The walk
// leaves the triangle through the first edge that has the position on its outer side.
float PhysicAttributes::GetHeight(int slot, const vector3df& position, bool crossing, bool exact)
{
    PhysicInfo& info = m_infos[slot];
    vector3df pa = position - info.vertex0;
    vector3df pb = position - info.vertex1;
    vector3df pc = position - info.vertex2;
    vector3df ab = info.vertex1 - info.vertex0;
    vector3df bc = info.vertex2 - info.vertex1;
    vector3df ca = info.vertex0 - info.vertex2;

    unsigned short& visited =
        s_neighbors[info.region][3][static_cast<unsigned short>(info.surface / 3)];
    visited = s_currentUsed | (visited & 3);

    if (pa.Y * ab.X - pa.X * ab.Y < 0.0f
        && (!crossing || SegmentsIntersect(info.position, position, info.vertex0, info.vertex1)))
        CROSS_HEIGHTMAP_EDGE(0)
    if (pb.Y * bc.X - pb.X * bc.Y < 0.0f
        && (!crossing || SegmentsIntersect(info.position, position, info.vertex1, info.vertex2)))
        CROSS_HEIGHTMAP_EDGE(1)
    if (pc.Y * ca.X - pc.X * ca.Y < 0.0f
        && (!crossing || SegmentsIntersect(info.position, position, info.vertex2, info.vertex0)))
        CROSS_HEIGHTMAP_EDGE(2)

    if (info.active || (info.onGround && !info.wasOnGround))
        UpdateEdgesCollisions(slot);
    const float inverse = 1.0f / (ab.X * -ca.Y + ab.Y * ca.X);
    const float u = ((position.X - info.vertex1.X) * (info.vertex1.Y - info.vertex2.Y)
        - (info.vertex1.X - info.vertex2.X) * (position.Y - info.vertex1.Y)) * inverse;
    const float v = ((position.X - info.vertex2.X) * (info.vertex2.Y - info.vertex0.Y)
        - (info.vertex2.X - info.vertex0.X) * (position.Y - info.vertex2.Y)) * inverse;
    const float w = 1.0f - v - u;
    if (u < 0.0f || u > 1.0f || v < 0.0f || v > 1.0f || w < 0.0f || w > 1.0f) {
        if (slot == 0 || !exact)
            SetHeightAttributes(position, info);
        return 999999.0f;
    }
    return ab.Z * v + info.vertex0.Z - w * ca.Z;
}

#undef CROSS_HEIGHTMAP_EDGE

// Copies the ground sample `source` into `slot`, then refreshes it for `position`.
float PhysicAttributes::GetHeightFrom(int source, float range, const vector3df& position, int slot)
{
    if (m_infos[source].surface != kNoSurface) {
        m_infos[slot].region = m_infos[source].region;
        m_infos[slot].surface = m_infos[source].surface;
        m_infos[slot].vertex0 = m_infos[source].vertex0;
        m_infos[slot].vertex1 = m_infos[source].vertex1;
        m_infos[slot].vertex2 = m_infos[source].vertex2;
        m_infos[slot].pathEdge = m_infos[source].pathEdge;
        m_infos[slot].pathSurface = m_infos[source].pathSurface;
        m_infos[slot].pathRegion = m_infos[source].pathRegion;
        m_infos[slot].position = m_infos[source].position;
        m_infos[slot].minHeight = m_infos[source].minHeight;
        m_infos[slot].maxHeight = m_infos[source].maxHeight;
        m_infos[slot].planeNormal = m_infos[source].planeNormal;
        m_infos[slot].vector176 = m_infos[source].vector176;
        m_infos[slot].vector188 = m_infos[source].vector188;
        m_infos[slot].unknown200 = m_infos[source].unknown200;
        m_infos[slot].offset = m_infos[source].offset;
    }
    return GetHeight(position, range, slot, true);
}

// Centre of a heightmap triangle. Positions are stored as shorts; X and Y are in quarter units.
vector3df GetCenterPos(int triangleList, int first)
{
    const short* positions = reinterpret_cast<const short*>(PhysicAttributes::s_heightmapPosition);
    const unsigned short* index = PhysicAttributes::s_heightmapIndex[triangleList];
    const short* p0 = &positions[index[first] * 3];
    const short* p1 = &positions[index[first + 1] * 3];
    const short* p2 = &positions[index[first + 2] * 3];
    float y = ((float)(p0[1] * 4) + (float)(p1[1] * 4) + (float)(p2[1] * 4)) * (1.0f / 3.0f);
    float z = ((float)p0[2] + (float)p1[2] + (float)p2[2]) * (1.0f / 3.0f);
    float x = ((float)(p0[0] * 4) + (float)(p1[0] * 4) + (float)(p2[0] * 4)) * (1.0f / 3.0f);
    return vector3df(x, y, z);
}

// Averages the three heightmap vertices of a triangle; X and Y are stored in quarter units.
vector3df PhysicAttributes::GetTriCenter(unsigned short mesh, unsigned short index)
{
    const HeightmapVertex* positions = s_heightmapPosition;
    const unsigned short* indices = s_heightmapIndex[mesh];
    const HeightmapVertex& a = positions[indices[index]];
    const HeightmapVertex& b = positions[indices[index + 1]];
    const HeightmapVertex& c = positions[indices[index + 2]];
    const float y = ((float)(a.y * 4) + (float)(b.y * 4) + (float)(c.y * 4)) * (1.0f / 3.0f);
    const float z = ((float)a.z + (float)b.z + (float)c.z) * (1.0f / 3.0f);
    const float x = ((float)(a.x * 4) + (float)(b.x * 4) + (float)(c.x * 4)) * (1.0f / 3.0f);
    return vector3df(x, y, z);
}

template <class T> static inline const T& max_(const T& a, const T& b) { return a > b ? a : b; }

// Inferred only from the branch estimates that retail's block order needs; retail holds no code for
// it. The end label of the empty constructor keeps a call out of the block in front of it.
struct PhysicScope {
    PhysicScope() {}
};

// Inferred helper: the comparison of an int with zero makes the flat case the likely one.
static inline int isFlat(const PhysicInfo& info)
{
    return info.unknown200;
}

// Height of the ground under a position for one slot, clamped to the slot's plane or
// minimum height and to its low sentinel. Returns the stored height when the slot has no
// surface or the heightmap gives no result.
float PhysicAttributes::GetHeight(const vector3df& position, float range, int slot, bool exact)
{
    m_infos[slot].lastPosition = position;
    if (m_infos[slot].position.Z == 999999.0f)
        m_infos[slot].position = position;
    m_infos[slot].active = false;
    PhysicInfo* current = &m_infos[slot];
    float height;
    if (current->surface == kNoSurface)
        goto unchanged;
    {
        s_currentUsed += 4;
        PhysicScope scope;
        height = GetHeight(slot, position, true, exact);
    }
    current = &m_infos[slot];
    if (height == 999999.0f) {
    unchanged:
        return current->position.Z;
    }
    current->position = position;
    const PhysicInfo& info = m_infos[slot];
    if (info.planeNormal != vector3df(0.0f, 0.0f, 0.0f)) {
        trace(PhysicTrace<int>::event);
        PhysicScope scope2;
        float ground;
        if (isFlat(info) > 0) {
            trace(PhysicTrace<int>::event);
            ground = info.minHeight;
        } else {
            const float x = position.X * 0.01f;
            const float y = position.Y * 0.01f;
            const vector3df& a = info.planeNormal;
            const vector3df& b = info.vector176;
            const vector3df& c = info.vector188;
            const vector3df ab = b - a;
            const vector3df ca = a - c;
            const float inverse = 1.0f / (ab.X * -ca.Y + ab.Y * ca.X);
            const float u = ((x - c.X) * (c.Y - a.Y) - (c.X - a.X) * (y - c.Y)) * inverse;
            const float v = ((x - b.X) * (b.Y - c.Y) - (b.X - c.X) * (y - b.Y)) * inverse;
            ground = ab.Z * u + a.Z - ca.Z * (1.0f - u - v);
        }
        if (ground > height)
            height = ground;
    }
    if (m_infos[slot].maxHeight < height && m_infos[slot].maxHeight + range > m_infos[slot].minHeight)
        m_dirty = true;
    height = max_(height, m_infos[slot].lowSentinel);
    m_infos[slot].position.Z = height;
    return m_infos[slot].position.Z;
}

// A* search over the triangle neighbour tables from the triangle of `slot` to that of a default
// PhysicInfo. The retail code reads neighbour tables 3 to 6, which LoadArrays never fills, looks
// the target up in the open list, and follows the parent of closed[-1].
void PhysicAttributes::ComputeShortestPath(int slot, int mode, vector3df source, vector3df target,
                                           float)
{
    AStarList closed;
    AStarList open;
    PhysicInfo goal;
    m_AStarStatusIncrement += 3;
    if (m_infos[slot].surface == 0xffff)
        return;
    m_pathTarget = target;
    AStarNode first(m_infos[slot].surface, m_infos[slot].region, 0xffff, 0xffff, 0.0f,
                    source.getDistanceFromSQ(target));
    open.push_back(first);
    int found = -1;
    while (found == -1 && open.size() != 0) {
        int index;
        AStarNode current = FindLowerCostNode(
            reinterpret_cast<std::vector<AStarNode, GameAllocator<AStarNode> >*>(&open), &index);
        s_neighbors[current.region][6][static_cast<unsigned short>(current.surface / 3)] =
            m_AStarStatusIncrement + 2;
        closed.push_back(current);
        open.erase(open.begin() + index);
        for (int edge = 0; edge < 3; ++edge) {
            const unsigned short next =
                s_neighbors[current.region][edge][static_cast<unsigned short>(current.surface / 3)];
            const unsigned short region =
                s_neighbors[current.region][edge + 3][static_cast<unsigned short>(current.surface / 3)];
            if (next == 0xffff || s_nodeCost[mode][region] == 999.0f)
                continue;
            if (mode == 1) {
                const int wrongWay =
                    s_neighborsWrongWay[current.region][static_cast<unsigned short>(current.surface / 3)];
                if ((wrongWay & 3) == edge + 1 || ((wrongWay >> 2) & 3) == edge + 1)
                    continue;
            }
            const unsigned short state =
                s_neighbors[region][6][static_cast<unsigned short>(next / 3)];
            if (state == m_AStarStatusIncrement + 2)
                continue;
            const vector3df a = GetTriCenter(current.region, current.surface);
            const vector3df b = GetTriCenter(region, next);
            if (state != m_AStarStatusIncrement + 1) {
                AStarNode node(next, region, current.surface, current.region,
                               current.pathCost + a.getDistanceFromSQ(b) * s_nodeCost[mode][region],
                               b.getDistanceFromSQ(target));
                s_neighbors[region][6][static_cast<unsigned short>(next / 3)] =
                    m_AStarStatusIncrement + 1;
                open.push_back(node);
            } else {
                const AStarNode key(next, region);
                const int i = open.find(key);
                const float cost = current.pathCost
                    + a.getDistanceFromSQ(b) * s_nodeCost[mode][region];
                if (open[i].pathCost > cost) {
                    open[i].parentSurface = current.surface;
                    open[i].parentRegion = current.region;
                    open[i].cost = cost + b.getDistanceFromSQ(target);
                    open[i].pathCost = cost;
                }
            }
        }
        found = -1;
        const AStarNode key(goal.surface, goal.region);
        for (int i = 0; static_cast<size_t>(i) < open.size(); ++i) {
            if (open[i] == key) {
                found = i;
                break;
            }
        }
    }
    m_pathLength = 0;
    m_path.clear();
    if (found != -1) {
        int step = found;
        while (step != -1) {
            ++m_pathLength;
            m_path.insert(m_path.begin(), closed[step]);
            step = -1;
            const AStarNode parent(closed[step].parentSurface, closed[step].parentRegion);
            const size_t count = open.size();
            for (int i = 0; static_cast<size_t>(i) < count; ++i) {
                if (open[i] == parent) {
                    step = i;
                    break;
                }
            }
            if (step == found)
                break;
        }
    }
}

// Walks the triangles of one navigation material from a random start and returns the first
// triangle centre whose squared distance from the origin lies in [minimum^2, maximum^2],
// otherwise the centre closest to the middle of that band.
vector3df PhysicAttributes::GetRandomDestination(unsigned short material, unsigned short& surface,
                                                 const vector3df& origin, float minimum, float maximum)
{
    const int start = static_cast<int>(lrand48() % s_neighborsCnt[material]) / 3;
    minimum *= minimum;
    maximum *= maximum;
    const float middle = (minimum + maximum) * 0.5f;
    vector3df best(0.0f, 0.0f, 0.0f);
    vector3df center;
    float bestDistance = 1.0e9f;
    if (start > 1) {
        for (int i = start; i != start - 1; ++i) {
            if (i >= static_cast<unsigned short>(s_neighborsCnt[material] / 3))
                i = 0;
            const unsigned short triangle = i * 3;
            center = GetTriCenter(material, triangle);
            const float distance = center.getDistanceFromSQ(origin);
            if (minimum <= distance && maximum >= distance) {
                surface = triangle;
                return center;
            }
            if (absoluteValue(distance - middle) < bestDistance) {
                surface = triangle;
                bestDistance = absoluteValue(distance - middle);
                best = center;
            }
        }
    } else {
        for (int i = 0; i < static_cast<unsigned short>(s_neighborsCnt[material] / 3); ++i) {
            const unsigned short triangle = i * 3;
            center = GetTriCenter(material, triangle);
            const float distance = center.getDistanceFromSQ(origin);
            if (minimum <= distance && maximum >= distance) {
                surface = triangle;
                return center;
            }
            if (absoluteValue(distance - middle) < bestDistance) {
                surface = triangle;
                bestDistance = absoluteValue(distance - middle);
                best = center;
            }
        }
    }
    return best;
}

// Reads packed heightmap vertices through the global index tables, stores the position
// twice and resets the plane grounds after updating edge collisions.
void PhysicAttributes::Init(unsigned short region, unsigned short surface, const vector3df& position)
{
    m_infos->region = region;
    m_infos->surface = surface;
    m_infos->vertex0 = heightmapVertex(m_infos->region, m_infos->surface);
    m_infos->vertex1 = heightmapVertex(m_infos->region, m_infos->surface + 1);
    m_infos->vertex2 = heightmapVertex(m_infos->region, m_infos->surface + 2);
    vector3df first = m_infos->vertex0 - m_infos->vertex1;
    vector3df second = m_infos->vertex2 - m_infos->vertex1;
    const vector3df negated = -first;
    m_infos->normal = vector3df(
        second.Z * negated.Y + first.Z * second.Y,
        second.X * negated.Z + first.X * second.Z,
        second.Y * negated.X + first.Y * second.X).normalize();
    m_infos->position = position;
    m_infos->lastPosition = position;
    UpdateEdgesCollisions(0);
    ResetPlaneGrounds();
    m_timer = -1;
}

// Returns the rotation that points along the triangle edge marked as wrong way.
glitch::core::quaternion GetRotationFromTri(int region, int triangle)
{
    int edge = (PhysicAttributes::s_neighborsWrongWay[region][triangle / 3] >> 4) & 3;
    vector3df direction(0.0f, 0.0f, 0.0f);
    if (edge != 0) {
        const int first = (edge + 1) % 3;
        const int second = (first + 1) % 3;
        const HeightmapVertex& a = PhysicAttributes::s_heightmapPosition
            [PhysicAttributes::s_heightmapIndex[region][triangle + first]];
        const HeightmapVertex& b = PhysicAttributes::s_heightmapPosition
            [PhysicAttributes::s_heightmapIndex[region][triangle + second]];
        const float y = (float)(a.y * 4) - (float)(b.y * 4);
        const float x = (float)(a.x * 4) - (float)(b.x * 4);
        direction.X = x;
        direction.Y = y;
    } else {
        edge = (PhysicAttributes::s_neighborsWrongWay[region][triangle / 3] & 3) - 1;
        if (edge < 0)
            return glitch::core::quaternion(0.0f, 0.0f, 0.0f);
        const int first = (edge + 1) % 3;
        const HeightmapVertex& a = PhysicAttributes::s_heightmapPosition
            [PhysicAttributes::s_heightmapIndex[region][triangle + first]];
        const HeightmapVertex& b = PhysicAttributes::s_heightmapPosition
            [PhysicAttributes::s_heightmapIndex[region][triangle + edge]];
        const float y = (float)(a.y * 4) - (float)(b.y * 4);
        const float x = (float)(a.x * 4) - (float)(b.x * 4);
        direction.X = x;
        direction.Y = y;
    }
    direction.Z = 0.0f;
    glitch::core::quaternion rotation;
    rotation.rotationFromTo(vector3df(0.0f, 1.0f, 0.0f), direction);
    rotation.toEulerDegree(direction);
    direction.Z = -direction.Z;
    glitch::core::quaternion result(direction * 0.017453292f);
    return result;
}

// Batch grid scene node; only the member used here.
class CCustomBatchGridSceneNode {
public:
    static void CreateCollisions(const vector3df& a, const vector3df& b, const vector3df& c, bool facesUp,
                                 void* segment, std::vector<b2Body*, GameAllocator<b2Body*> >* bodies,
                                 const vector3df& offset, int index, bool flag);
};

// Whether a neighbouring triangle exists and is not part of a cliff itself.
static inline bool isWallCandidate(unsigned short region, unsigned short surface)
{
    if (surface == kNoSurface)
        return false;
    return region != PhysicAttributes::MATERIAL_TYPE_CLIFF;
}

// Creates the wall collision of a triangle that shares an edge with the cliff triangle
// (a, b, c), unless its third vertex lies on the side the cliff normal points to, it is
// too small or it is too flat.
void PhysicAttributes::AddCollisionForTri(unsigned short region, unsigned short surface,
                                          vector3df normal, unsigned short a, unsigned short b,
                                          unsigned short c)
{
    if (!isWallCandidate(region, surface))
        return;
    const unsigned short i0 = s_heightmapIndex[region][surface];
    const unsigned short i1 = s_heightmapIndex[region][surface + 1];
    const unsigned short i2 = s_heightmapIndex[region][surface + 2];
    const vector3df p0 = GetHeightmapPosition(region, surface);
    const vector3df p1 = GetHeightmapPosition(region, surface + 1);
    const vector3df p2 = GetHeightmapPosition(region, surface + 2);
    if ((i0 == a || i0 == b || i0 == c)
        && (i1 == a || i1 == b || i1 == c)) {
        if ((p2 - p0).dotProduct(normal) >= 0.0f)
            return;
        if (i2 == a || i2 == b || i2 == c) {
            if ((p1 - p2).dotProduct(normal) >= 0.0f)
                return;
            if ((i1 == a || i1 == b || i1 == c)
                && (i2 == a || i2 == b || i2 == c)) {
                if ((p0 - p1).dotProduct(normal) >= 0.0f)
                    return;
            }
        }
    }
    const vector3df edge1 = p1 - p0;
    const vector3df edge2 = p2 - p0;
    const vector3df offset(0.0f, 0.0f, 0.0f);
    vector3df wall = edge1.crossProduct(edge2);
    if (!(wall.getLengthSQ() * 0.5f > 100000000.0f))
        return;
    wall.normalize();
    if (wall.Z <= -0.173648223f || !(wall.Z >= 0.173648223f))
        return;
    CCustomBatchGridSceneNode::CreateCollisions(
        p0, p1, p2, true, reinterpret_cast<void*>(-1),
        reinterpret_cast<std::vector<b2Body*, GameAllocator<b2Body*> >*>(&m_dynamicBodies), offset, -1, false);
}

// Adds the collision triangles next to the cliff triangles registered under a vertex key.
void PhysicAttributes::AddDynamicCollisionShapes(unsigned short key)
{
    const int count = s_cliffVertexKeyMap[key * 2 + 1];
    const int first = s_cliffVertexKeyMap[key * 2];
    for (int i = 0; i < count; ++i) {
        const unsigned short triangle = s_cliffTriMap[first + i];
        if (triangle == 0xffff)
            continue;
        const vector3df p0 = packedVertex(MATERIAL_TYPE_CLIFF, triangle);
        const vector3df p1 = packedVertex(MATERIAL_TYPE_CLIFF, triangle + 1);
        const vector3df p2 = packedVertex(MATERIAL_TYPE_CLIFF, triangle + 2);
        const vector3df edge1 = p1 - p0;
        const vector3df edge2 = p2 - p0;
        const vector3df normal = edge1.crossProduct(edge2);
        const unsigned short index = triangle / 3;
        for (int k = 0; k < 3; ++k) {
            const unsigned short neighbor = s_neighbors[MATERIAL_TYPE_CLIFF][k][index];
            AddCollisionForTri(neighbor >> 13, (neighbor & 0x1fff) * 3, normal,
                               s_heightmapIndex[MATERIAL_TYPE_CLIFF][triangle],
                               s_heightmapIndex[MATERIAL_TYPE_CLIFF][triangle + 1],
                               s_heightmapIndex[MATERIAL_TYPE_CLIFF][triangle + 2]);
        }
    }
}

// Heightmap vertex of one corner of a triangle. The name is inferred; the register order
// of the search loop below shows that corners 1 and 2 come from an inlined function.
static inline unsigned short triangleVertex(unsigned int region, unsigned int surface, unsigned int corner)
{
    return PhysicAttributes::s_heightmapIndex[region][surface + corner];
}

// Rebuilds the dynamic collision bodies around the current triangle: the shapes registered for
// its three vertices and for the far vertex of each neighbouring triangle.
void PhysicAttributes::UpdateDynamicCollisions()
{
    for (int i = 0; i < m_dynamicBodies.size(); ++i) {
        b2Body* body = m_dynamicBodies[i];
        if (body->GetUserData()) {
            delete static_cast<Box2DUserInfo*>(body->GetUserData());
            body->SetUserData(0);
        }
        s_world->DestroyBody(body);
    }
    m_dynamicBodies.clear();

    PhysicInfo* info = m_infos;
    AddDynamicCollisionShapes(s_heightmapIndex[info->region][info->surface]);
    AddDynamicCollisionShapes(s_heightmapIndex[info->region][info->surface + 1]);
    AddDynamicCollisionShapes(s_heightmapIndex[info->region][info->surface + 2]);
    for (int side = 0; side < 3; ++side) {
        const unsigned short region = info->region;
        const unsigned short surface = info->surface;
        const unsigned int neighbor = s_neighbors[region][side][(unsigned short)(surface / 3)];
        const int neighborSurface = (neighbor & 0x1fff) * 3;
        if (neighborSurface == 0x1fff * 3)
            continue;
        unsigned short vertex;
        int k;
        for (k = 0; k < 3; ++k) {
            vertex = s_heightmapIndex[neighbor >> 13][neighborSurface + k];
            if (vertex != s_heightmapIndex[region][surface])
                if (vertex != triangleVertex(region, surface, 1))
                    if (vertex != triangleVertex(region, surface, 2))
                        break;
        }
        if (k != 3)
            AddDynamicCollisionShapes(vertex);
    }
}

// Position of a heightmap vertex; X and Y are stored in quarter units.
static inline vector3df vertexPosition(int region, int index)
{
    const HeightmapVertex& vertex =
        PhysicAttributes::s_heightmapPosition[PhysicAttributes::s_heightmapIndex[region][index]];
    return vector3df(vertex.x * 4, vertex.y * 4, vertex.z);
}

// Lanes of a road triangle, at least one.
static inline int getLaneCount(const PhysicInfo& info)
{
    const int lanes = (PhysicAttributes::s_neighborsWrongWay[info.pathRegion]
                           [(unsigned short)(info.pathSurface / 3)] & 0xc0) >> 6;
    if (lanes != 0)
        return lanes;
    return 1;
}

static inline void limitLane(PhysicInfo& info, int count)
{
    if (count < info.lane)
        info.lane = count;
}

// Whether `edge` is one of the two wrong-way edges recorded in `flags`.
static inline bool isWrongWay(unsigned char flags, int edge)
{
    if ((flags & 3) == edge + 1)
        return true;
    if (((flags >> 2) & 3) == edge + 1)
        return true;
    return false;
}

// Next waypoint of a walker (mode 0) or a vehicle (mode 1). The record keeps the triangle and the
// edge it leaves by; the point lies on that edge, moved to the walker's lane. The edge scans and the
// lane arithmetic are adapted from gangstar-wch (WCH-LICENSE.txt).
vector3df PhysicAttributes::GetNextRandomPos(int slot, int mode, vector3df position)
{
    PhysicInfo& info = m_infos[slot];
    if (info.surface == kNoSurface)
        return position;
    const unsigned short region = info.pathRegion;
    const int previous = info.pathSurface;
    const int side = info.pathEdge;
    if (side == 0xffff) {
        int i;
        float best = 9999999.0f;
        int bestEdge = 0;
        for (i = 0; i < 3; ++i) {
            const unsigned short triangle = info.surface / 3;
            const unsigned short link = s_neighbors[info.region][i][triangle];
            const unsigned short next = (link & 0x1fff) * 3;
            const unsigned short neighbor = link >> 13;
            if (next == kNoSurface || s_nodeCost[mode][neighbor] == 999.0f)
                continue;
            bool blocked = false;
            if (mode == 1)
                blocked = isWrongWay(s_neighborsWrongWay[info.region][triangle], i);
            if (blocked)
                continue;
            const vector3df a = vertexPosition(info.region, info.surface + i);
            const vector3df b = vertexPosition(info.region, (i + 1) % 3 + info.surface);
            const vector3df middle = (a + b) * 0.5f;
            const float distance = middle.getDistanceFromSQ(position);
            if (distance < best) {
                best = distance;
                bestEdge = i;
            }
        }
        info.pathEdge = bestEdge;
        info.pathSurface = info.surface;
        info.pathRegion = info.region;
    } else {
        const int triangle = previous / 3;
        info.pathSurface = (s_neighbors[region][side][triangle] & 0x1fff) * 3;
        info.pathRegion = static_cast<unsigned int>(s_neighbors[region][info.pathEdge][triangle]) >> 13;
    }

    // Tries each edge once from a random start. The way back is kept as the last resort.
    const int start = lrand48() % 3;
    bool wrapped = false;
    int chosen = -1;
    for (int i = start; !(wrapped && i == start); ++i) {
        if (i > 2) {
            i = 0;
            wrapped = true;
            if (i == start)
                break;
        }
        const unsigned short triangle = info.pathSurface / 3;
        const unsigned short link = s_neighbors[info.pathRegion][i][triangle];
        const unsigned short next = (link & 0x1fff) * 3;
        const unsigned short neighbor = link >> 13;
        if (next == kNoSurface || s_nodeCost[mode][neighbor] == 999.0f)
            continue;
        if (next == previous) {
            chosen = i;
            continue;
        }
        if (mode == 1) {
            // Inferred: the repeated test leaves no code, but it sets retail's block frequencies.
            if (next == previous)
                continue;
            if (i + 1 == (s_neighborsWrongWay[info.pathRegion][triangle] & 3))
                continue;
            if (i + 1 == ((s_neighborsWrongWay[info.pathRegion][triangle] >> 2) & 3))
                continue;
        }
        chosen = i;
        break;
    }

    int edge = chosen;
    if (mode != 1 && chosen == -1) {
        unsigned short surface;
        const vector3df destination =
            GetRandomDestination(MATERIAL_TYPE_SIDEWALK, surface, position, 0.0f, 0.0f);
        info.pathRegion = MATERIAL_TYPE_SIDEWALK;
        info.pathSurface = surface;
        info.pathEdge = 0xffff;
        return destination;
    }
    if (chosen == -1)
        edge = 0;
    if (mode == 1
        && edge + 1
            == ((s_neighborsWrongWay[info.pathRegion][(unsigned short)(info.pathSurface / 3)] >> 4) & 3)) {
        const unsigned int oldSurface = info.pathSurface;
        const unsigned short oldRegion = info.pathRegion;
        const unsigned short triangle = info.pathSurface / 3;
        const int nextSurface = (s_neighbors[oldRegion][edge][triangle] & 0x1fff) * 3;
        info.pathSurface = nextSurface;
        info.pathRegion = s_neighbors[oldRegion][edge][triangle] >> 13;
        const unsigned short nextTriangle = info.pathSurface / 3;
        for (int j = 0; j < 3; ++j) {
            const unsigned short link = s_neighbors[info.pathRegion][j][nextTriangle];
            const unsigned short next = (link & 0x1fff) * 3;
            const unsigned short neighbor = link >> 13;
            if (next == oldSurface) {
                if (oldRegion == neighbor) {
                    info.pathEdge = (j + 1) % 3;
                    break;
                }
            }
        }
    } else {
        info.pathEdge = edge;
    }
    if (info.pathRegion == MATERIAL_TYPE_ROAD
        && MATERIAL_TYPE_INTERSECTION
            == static_cast<unsigned int>(
                   s_neighbors[info.pathRegion][info.pathEdge][(unsigned short)(info.pathSurface / 3)]) >> 13
        && m_timer <= 0) {
        info.enteringIntersection = true;
        m_timer = 5000;
    }

    const vector3df direction =
        vertexPosition(info.pathRegion, info.pathSurface + (info.pathEdge + 1) % 3)
        - vertexPosition(info.pathRegion, info.pathEdge + info.pathSurface);
    const int lanes = getLaneCount(info);
    limitLane(info, lanes);
    return vertexPosition(info.pathRegion, info.pathSurface + info.pathEdge)
        + direction * (info.lane * 2.0f - 1.0f) / (lanes * 2.0f);
}

// One step of the segment walk: marks the current triangle as visited, tests it against the
// segment when the segment's vertical plane crosses it, and otherwise recurses into the
// neighbour or overlapping triangle behind the edge through which the segment leaves.
bool PhysicAttributes::IntersectSegmentWithHeightMap(PhysicInfo& info, const plane3df& plane,
                                                     const vector3df& start, const vector3df& end,
                                                     vector3df* point, vector3df* normal)
{
    vector3df a = info.vertex0;
    vector3df b = info.vertex1;
    vector3df c = info.vertex2;
    vector3df pa = end - a;
    vector3df pb = end - b;
    vector3df pc = end - c;
    vector3df ab = b - a;
    vector3df bc = c - b;
    vector3df ca = a - c;
    const vector3df direction = end - start;
    const vector3df sa = a - start;
    const vector3df sb = b - start;
    const vector3df sc = c - start;

    unsigned short& visited =
        s_neighbors[info.region][3][static_cast<unsigned short>(info.surface / 3)];
    visited = s_currentUsed | (visited & 3);

    if (plane.classifyPointRelation(a) == glitch::core::ISREL3D_BACK
        || plane.classifyPointRelation(b) == glitch::core::ISREL3D_BACK
        || plane.classifyPointRelation(c) == glitch::core::ISREL3D_BACK) {
        const glitch::core::triangle3d<float> triangle(a, b, c);
        const line3df line = {start, end};
        vector3df hit;
        if (triangle.getIntersectionWithLimitedLine(line, hit)) {
            if (normal)
                *normal = ab.crossProduct(bc).normalize();
            if (point)
                *point = hit;
            return true;
        }
    }

    if (pa.Y * ab.X - pa.X * ab.Y < 0.0f
        && (direction.X * sa.Y - direction.Y * sa.X) * (direction.X * sb.Y - direction.Y * sb.X)
            < 0.0f) {
        const unsigned short region = info.region;
        unsigned short* const* const neighbors = s_neighbors[region];
        const unsigned short index = info.surface / 3;
        const unsigned short link = neighbors[0][index];
        const unsigned short next = (link & 0x1fff) * 3;
        if (next != kNoSurface) {
            const unsigned short nextRegion = link >> 13;
            const unsigned short flags =
                s_neighbors[nextRegion][3][static_cast<unsigned short>(next / 3)];
            if ((flags & 3) != 1)
            if ((flags & 3) != 2)
            if ((flags & 0xfffc) != s_currentUsed) {
                goto cross0;
            }
        }
        for (int i = 0; i < s_overlappingCnt[region][index]; ++i) {
            info.region = s_overlapping[region][index][i] >> 13;
            info.surface = (s_overlapping[region][index][i] & 0x1fff) * 3;
            const unsigned short flags =
                s_neighbors[info.region][3][static_cast<unsigned short>(info.surface / 3)];
            if ((flags & 3) == 1 || (flags & 3) == 2)
                continue;
            if ((flags & 0xfffc) == s_currentUsed)
                continue;
            const vector3df p0 = packedVertex(info.region, info.surface);
            info.vertex0 = p0;
            const vector3df p1 = packedVertex(info.region, info.surface + 1);
            info.vertex1 = p1;
            const vector3df p2 = packedVertex(info.region, info.surface + 2);
            info.vertex2 = p2;
            pa = end - info.vertex0;
            pb = end - info.vertex1;
            pc = end - info.vertex2;
            ab = info.vertex1 - info.vertex0;
            bc = info.vertex2 - info.vertex1;
            ca = info.vertex0 - info.vertex2;
            if (SegmentsIntersect(start, end, info.vertex0, info.vertex1)
                || SegmentsIntersect(start, end, info.vertex1, info.vertex2)
                || SegmentsIntersect(start, end, info.vertex2, info.vertex0))
                return IntersectSegmentWithHeightMap(info, plane, start, end, point, normal);
            if (pa.Y * ab.X - pa.X * ab.Y >= 0.0f && pb.Y * bc.X - pb.X * bc.Y >= 0.0f
                && pc.Y * ca.X - pc.X * ca.Y >= 0.0f)
                return IntersectSegmentWithHeightMap(info, plane, start, end, point, normal);
        }
        goto done0;

    cross0:
        info.region = static_cast<unsigned short>(link >> 13);
        info.surface = next;
        info.vertex0 = GetHeightmapPosition(info.region, info.surface);
        info.vertex1 = GetHeightmapPosition(info.region, info.surface + 1);
        info.vertex2 = GetHeightmapPosition(info.region, info.surface + 2);
        const vector3df back = info.vertex0 - info.vertex1;
        info.normal = (info.vertex2 - info.vertex1).crossProduct(back).normalize();
        info.active = true;
        return IntersectSegmentWithHeightMap(info, plane, start, end, point, normal);
    }
done0:
    if (pb.Y * bc.X - pb.X * bc.Y < 0.0f
        && (direction.X * sb.Y - direction.Y * sb.X) * (direction.X * sc.Y - direction.Y * sc.X)
            < 0.0f) {
        unsigned short*** const tables = s_neighbors;
        const unsigned short region = info.region;
        unsigned short* const* const neighbors = tables[region];
        const unsigned short surface = info.surface;
        const unsigned short index = surface / 3;
        const unsigned short link = neighbors[1][index];
        const unsigned short next = (link & 0x1fff) * 3;
        if (next != kNoSurface) {
            const unsigned short nextRegion = link >> 13;
            const unsigned short flags =
                s_neighbors[nextRegion][3][static_cast<unsigned short>(next / 3)];
            if ((flags & 3) != 1)
            if ((flags & 3) != 2)
            if ((flags & 0xfffc) != s_currentUsed) {
                goto cross1;
            }
        }
        for (int i = 0; i < s_overlappingCnt[region][index]; ++i) {
            info.region = s_overlapping[region][index][i] >> 13;
            info.surface = (s_overlapping[region][index][i] & 0x1fff) * 3;
            const unsigned short flags =
                s_neighbors[info.region][3][static_cast<unsigned short>(info.surface / 3)];
            if ((flags & 3) == 1 || (flags & 3) == 2)
                continue;
            if ((flags & 0xfffc) == s_currentUsed)
                continue;
            const vector3df p0 = packedVertex(info.region, info.surface);
            info.vertex0 = p0;
            const vector3df p1 = packedVertex(info.region, info.surface + 1);
            info.vertex1 = p1;
            const vector3df p2 = packedVertex(info.region, info.surface + 2);
            info.vertex2 = p2;
            pa = end - info.vertex0;
            pb = end - info.vertex1;
            pc = end - info.vertex2;
            ab = info.vertex1 - info.vertex0;
            bc = info.vertex2 - info.vertex1;
            ca = info.vertex0 - info.vertex2;
            if (SegmentsIntersect(start, end, info.vertex0, info.vertex1)
                || SegmentsIntersect(start, end, info.vertex1, info.vertex2)
                || SegmentsIntersect(start, end, info.vertex2, info.vertex0))
                return IntersectSegmentWithHeightMap(info, plane, start, end, point, normal);
            if (pa.Y * ab.X - pa.X * ab.Y >= 0.0f && pb.Y * bc.X - pb.X * bc.Y >= 0.0f
                && pc.Y * ca.X - pc.X * ca.Y >= 0.0f)
                return IntersectSegmentWithHeightMap(info, plane, start, end, point, normal);
        }
        // The results are not used again.
        a = GetHeightmapPosition(region, surface);
        b = GetHeightmapPosition(region, surface + 1);
        c = GetHeightmapPosition(region, surface + 2);
        goto done1;

    cross1:
        info.region = static_cast<unsigned short>(link >> 13);
        info.surface = next;
        info.vertex0 = GetHeightmapPosition(info.region, info.surface);
        info.vertex1 = GetHeightmapPosition(info.region, info.surface + 1);
        info.vertex2 = GetHeightmapPosition(info.region, info.surface + 2);
        const vector3df back = info.vertex0 - info.vertex1;
        info.normal = (info.vertex2 - info.vertex1).crossProduct(back).normalize();
        info.active = true;
        return IntersectSegmentWithHeightMap(info, plane, start, end, point, normal);
    }
done1:
    if (!(pc.Y * ca.X - pc.X * ca.Y < 0.0f
        && (direction.X * sc.Y - direction.Y * sc.X) * (direction.X * sa.Y - direction.Y * sa.X)
            < 0.0f))
        return false;
    const unsigned short region = info.region;
    unsigned short* const* const neighbors = s_neighbors[region];
    const unsigned short index = info.surface / 3;
    const unsigned short link = neighbors[2][index];
    const unsigned short next = (link & 0x1fff) * 3;
    if (next != kNoSurface) {
        const unsigned short nextRegion = link >> 13;
        const unsigned short flags =
            s_neighbors[nextRegion][3][static_cast<unsigned short>(next / 3)];
        if ((flags & 3) != 1)
        if ((flags & 3) != 2)
        if ((flags & 0xfffc) != s_currentUsed) {
            goto cross;
        }
    }
    // Inferred: the second counter always equals the first, and GCC merges the two. Only the operand
    // order of an earlier test (0x2b1928) shows that this loop carries one more value; no symbol proves it.
    for (int i = 0, entry = 0; i < s_overlappingCnt[region][index]; ++i, ++entry) {
        info.region = s_overlapping[region][index][entry] >> 13;
        info.surface = (s_overlapping[region][index][entry] & 0x1fff) * 3;
        const unsigned short flags =
            s_neighbors[info.region][3][static_cast<unsigned short>(info.surface / 3)];
        if ((flags & 3) == 1 || (flags & 3) == 2)
            continue;
        if ((flags & 0xfffc) == s_currentUsed)
            continue;
        const vector3df p0 = packedVertex(info.region, info.surface);
        info.vertex0 = p0;
        const vector3df p1 = packedVertex(info.region, info.surface + 1);
        info.vertex1 = p1;
        const vector3df p2 = packedVertex(info.region, info.surface + 2);
        info.vertex2 = p2;
        pa = end - info.vertex0;
        pb = end - info.vertex1;
        pc = end - info.vertex2;
        ab = info.vertex1 - info.vertex0;
        bc = info.vertex2 - info.vertex1;
        ca = info.vertex0 - info.vertex2;
        if (SegmentsIntersect(start, end, info.vertex0, info.vertex1)
            || SegmentsIntersect(start, end, info.vertex1, info.vertex2)
            || SegmentsIntersect(start, end, info.vertex2, info.vertex0))
            return IntersectSegmentWithHeightMap(info, plane, start, end, point, normal);
        if (pa.Y * ab.X - pa.X * ab.Y >= 0.0f && pb.Y * bc.X - pb.X * bc.Y >= 0.0f
            && pc.Y * ca.X - pc.X * ca.Y >= 0.0f)
            return IntersectSegmentWithHeightMap(info, plane, start, end, point, normal);
    }
    return false;

cross:
    info.region = static_cast<unsigned short>(link >> 13);
    info.surface = next;
    info.vertex0 = GetHeightmapPosition(info.region, info.surface);
    info.vertex1 = GetHeightmapPosition(info.region, info.surface + 1);
    info.vertex2 = GetHeightmapPosition(info.region, info.surface + 2);
    const vector3df back = info.vertex0 - info.vertex1;
    info.normal = (info.vertex2 - info.vertex1).crossProduct(back).normalize();
    info.active = true;
    return IntersectSegmentWithHeightMap(info, plane, start, end, point, normal);
}

// Walks the heightmap from the current triangle along the vertical plane through the
// segment. Returns the hit distance as a fraction of the segment length, or 1.
float PhysicAttributes::IntersectSegmentWithHeightMap(const vector3df& start, const vector3df& end,
                                                      vector3df* point, vector3df* normal)
{
    const vector3df direction = end - start;
    vector3df across = vector3df(direction.Y, -direction.X, 0.0f).crossProduct(direction);
    across.normalize();
    const plane3df plane(start, across);
    PhysicInfo info;
    if (m_infos->surface == kNoSurface)
        return 1.0f;
    info.region = m_infos->region;
    info.surface = m_infos->surface;
    info.vertex0 = m_infos->vertex0;
    info.vertex1 = m_infos->vertex1;
    info.vertex2 = m_infos->vertex2;
    info.pathEdge = m_infos->pathEdge;
    info.pathSurface = m_infos->pathSurface;
    info.pathRegion = m_infos->pathRegion;
    s_currentUsed += 4;
    if (IntersectSegmentWithHeightMap(info, plane, start, end, point, normal) && point) {
        float fraction = (*point - start).getLength();
        fraction /= (end - start).getLength();
        return fraction;
    }
    return 1.0f;
}

// Centre of a heightmap triangle.
static inline vector3df heightmapCenter(int region, int first)
{
    const vector3df a = PhysicAttributes::GetHeightmapPosition(region, first);
    const vector3df b = PhysicAttributes::GetHeightmapPosition(region, first + 1);
    const vector3df c = PhysicAttributes::GetHeightmapPosition(region, first + 2);
    vector3df center;
    center.X = (a.X + b.X + c.X) * (1.0f / 3.0f);
    center.Y = (a.Y + b.Y + c.Y) * (1.0f / 3.0f);
    center.Z = (a.Z + b.Z + c.Z) * (1.0f / 3.0f);
    return center;
}

static inline float clampToRange(float value, float low, float high)
{
    return high < value ? high : (low > value ? low : value);
}

// Appends one spawn point per triangle centre inside the zone: pavements and parks for
// pedestrians (8), roads for cars (3) and water for boats (5). Only every fourth park
// triangle is used, and only road points carry a rotation.
void PhysicAttributes::FillPointsFromZone(int type, const aabbox3df& zone,
                                          std::vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> >& points)
{
    unsigned int materialCount = 0;
    const int* materials = 0;
    if (type == 8) {
        static int civMatIds[] = { MATERIAL_TYPE_SIDEWALK, MATERIAL_TYPE_PARK };
        materials = civMatIds;
        materialCount = 2;
    } else if (type == 3) {
        static int carMatIds[] = { MATERIAL_TYPE_ROAD };
        materials = carMatIds;
        materialCount = 1;
    } else if (type == 5) {
        static int boatMatIds[] = { MATERIAL_TYPE_WATER };
        materials = boatMatIds;
        materialCount = 1;
    }
    for (int m = 0; m < materialCount; ++m) {
        const int material = materials[m];
        const unsigned int indexCount = s_neighborsCnt[material];
        int found = 0;
        for (int i = 0; i < indexCount; i += 3) {
            const vector3df center = heightmapCenter(material, i);
            const float height = clampToRange(center.Z, zone.MinEdge.Z, zone.MaxEdge.Z);
            bool inside = zone.MinEdge.X <= center.X && zone.MaxEdge.X >= center.X;
            inside &= zone.MinEdge.Y <= center.Y && zone.MaxEdge.Y >= center.Y;
            inside &= zone.MinEdge.Z <= height && zone.MaxEdge.Z >= height;
            if (inside) {
                glitch::core::quaternion rotation(0.0f, 0.0f, 0.0f, 0.0f);
                if (material == MATERIAL_TYPE_ROAD)
                    rotation = GetRotationFromTri(material, i);
                ++found;
                if (material == MATERIAL_TYPE_PARK && found % 4 != 0)
                    continue;
                SpawnPointInfo info;
                info.surface = material;
                info.laneCount = 1;
                info.triangle = i;
                info.position = center;
                __builtin_memcpy(&info.rotation, &rotation, sizeof(info.rotation));
                points.push_back(info);
            }
        }
    }
}

// Dispatches a new contact: rotor hits, projectiles, horn sensors, characters hit by vehicles,
// vehicle damage, wall following, bumps, and hits on destructible batch segments.
void ContactListener::Add(const b2ContactPoint* point)
{
    const PhysicsBodyData* firstData = 0;
    LevelObject* first = 0;
    if (point->shape1->GetBody()->GetUserData()) {
        first = static_cast<const PhysicsBodyData*>(point->shape1->GetBody()->GetUserData())->owner;
        firstData = static_cast<const PhysicsBodyData*>(point->shape1->GetBody()->GetUserData());
    }
    const PhysicsBodyData* secondData = 0;
    LevelObject* second = 0;
    if (point->shape2->GetBody()->GetUserData()) {
        second = static_cast<const PhysicsBodyData*>(point->shape2->GetBody()->GetUserData())->owner;
        secondData = static_cast<const PhysicsBodyData*>(point->shape2->GetBody()->GetUserData());
    }

    if (point->shape1->IsSensor() && point->shape1->GetType() == 0
        && GameObjectManager::isHelicopter(first)) {
        if (!point->shape2->IsSensor())
            static_cast<Helicopter*>(first)->handleRotorCollision(second, point->position,
                                                                  point->shape2);
        return;
    }
    if (point->shape2->IsSensor() && point->shape2->GetType() == 0
        && GameObjectManager::isHelicopter(second)) {
        if (!point->shape1->IsSensor())
            static_cast<Helicopter*>(second)->handleRotorCollision(first, point->position,
                                                                   point->shape1);
        return;
    }

    if (first && first->getType() == LevelObject::TYPE_ROCKET) {
        Rocket* rocket = static_cast<Rocket*>(first);
        if (second && (static_cast<Character*>(rocket->carrier) == second || point->shape2->IsSensor()))
            return;
        if (!rocket->exploded) {
            rocket->explode(true);
            if (second && GameObjectManager::isVehicle(second) && second->isDead()
                && !static_cast<Vehicle*>(second)->explosionFlag)
                static_cast<Vehicle*>(second)->explosionTimer = 6000;
            return;
        }
    }
    if (second && second->getType() == LevelObject::TYPE_ROCKET) {
        Rocket* rocket = static_cast<Rocket*>(second);
        if (first && (static_cast<Character*>(rocket->carrier) == first || point->shape1->IsSensor()))
            return;
        if (!rocket->exploded) {
            rocket->explode(true);
            if (first && GameObjectManager::isVehicle(first) && first->isDead()
                && !static_cast<Vehicle*>(first)->explosionFlag)
                static_cast<Vehicle*>(first)->explosionTimer = 6000;
            return;
        }
    }
    if (first && first->getType() == LevelObject::TYPE_GRENADE) {
        Grenade* grenade = static_cast<Grenade*>(first);
        if (second && (static_cast<Character*>(grenade->carrier) == second || point->shape2->IsSensor()))
            return;
        if (!grenade->exploded) {
            b2Vec2 velocity = grenade->getBody()->GetLinearVelocity();
            const float restitution = grenade->getBody()->GetShapeList()->GetRestitution();
            const float length = powf(velocity.x * velocity.x + velocity.y * velocity.y, 0.5f);
            const float speed = grenade->speed;
            const float ratio = length / speed;
            const float x = (velocity.x - speed * point->normal.x * ratio) * restitution;
            const float y = (velocity.y - speed * point->normal.y * ratio) * restitution;
            velocity.Set(x, y);
            grenade->getBody()->SetLinearVelocity(velocity);
            return;
        }
    }
    if (second && second->getType() == LevelObject::TYPE_GRENADE) {
        Grenade* grenade = static_cast<Grenade*>(second);
        if (first && (static_cast<Character*>(grenade->carrier) == first || point->shape1->IsSensor()))
            return;
        if (!grenade->exploded) {
            b2Vec2 velocity = grenade->getBody()->GetLinearVelocity();
            const float restitution = grenade->getBody()->GetShapeList()->GetRestitution();
            const float length = powf(velocity.x * velocity.x + velocity.y * velocity.y, 0.5f);
            const float speed = grenade->speed;
            const float ratio = length / speed;
            const float x = (speed * point->normal.x * ratio + velocity.x) * restitution;
            const float y = (speed * point->normal.y * ratio + velocity.y) * restitution;
            velocity.Set(x, y);
            grenade->getBody()->SetLinearVelocity(velocity);
            return;
        }
    }
    if (first && first->getType() == LevelObject::TYPE_MOLOTOV) {
        Molotov* molotov = static_cast<Molotov*>(first);
        if (second && (static_cast<Character*>(molotov->carrier) == second || point->shape2->IsSensor()))
            return;
        if (!molotov->exploded) {
            molotov->explode(true);
            if (second && GameObjectManager::isVehicle(second) && second->isDead()
                && !static_cast<Vehicle*>(second)->explosionFlag)
                static_cast<Vehicle*>(second)->explosionTimer = 6000;
            return;
        }
    }
    if (second && second->getType() == LevelObject::TYPE_MOLOTOV) {
        Molotov* molotov = static_cast<Molotov*>(second);
        if (first && (static_cast<Character*>(molotov->carrier) == first || point->shape1->IsSensor()))
            return;
        if (!molotov->exploded) {
            molotov->explode(true);
            if (first && GameObjectManager::isVehicle(first) && first->isDead()
                && !static_cast<Vehicle*>(first)->explosionFlag)
                static_cast<Vehicle*>(first)->explosionTimer = 6000;
            return;
        }
    }

    if (point->shape1->IsSensor() && first && GameObjectManager::isVehicle(first)) {
        if (!point->shape2->IsSensor() && second
            && (GameObjectManager::isVehicle(second) || GameObjectManager::isCharacter(second))) {
            Vehicle* vehicle = static_cast<Vehicle*>(first);
            ++vehicle->sensorContactCount;
            if (!vehicle->hornPlaying && vehicle->driver && !vehicle->isDead()) {
                Player* player = Player::s_player;
                if (player == second || player->getVehicle() == second)
                    vehicle->playHorn();
            }
        }
        return;
    }
    if (point->shape2->IsSensor() && second && GameObjectManager::isVehicle(second)) {
        if (!point->shape1->IsSensor() && first
            && (GameObjectManager::isVehicle(first) || GameObjectManager::isCharacter(first))) {
            Vehicle* vehicle = static_cast<Vehicle*>(second);
            ++vehicle->sensorContactCount;
            if (!vehicle->hornPlaying && vehicle->driver && !vehicle->isDead()) {
                Player* player = Player::s_player;
                if (player == first || player->getVehicle() == first)
                    vehicle->playHorn();
            }
        }
        return;
    }

    if (first && GameObjectManager::isVehicle(first) && second
        && GameObjectManager::isCharacter(second)) {
        static_cast<Character*>(second)->collisionWithVehicle(
            static_cast<Vehicle*>(first), vector3df(point->velocity.x, point->velocity.y, 0.0f));
    } else if (second && GameObjectManager::isVehicle(second) && first
               && GameObjectManager::isCharacter(first)) {
        static_cast<Character*>(first)->collisionWithVehicle(
            static_cast<Vehicle*>(second), vector3df(point->velocity.x, point->velocity.y, 0.0f));
    }

    bool firstVehicle = false;
    if (first && GameObjectManager::isVehicle(first) && !point->shape2->IsSensor()) {
        const float dot = -point->velocity.x * point->normal.x + -point->velocity.y * point->normal.y;
        static_cast<Vehicle*>(first)->collision(
            vector3df(point->normal.x * dot, point->normal.y * dot, 0.0f),
            second ? second->getType() : -1,
            second && GameObjectManager::isVehicle(second) ? static_cast<Vehicle*>(second) : 0);
        firstVehicle = true;
    }
    if (second && GameObjectManager::isVehicle(second)) {
        if (firstVehicle) {
            Player* player = Player::s_player;
            Vehicle* firstCar = static_cast<Vehicle*>(first);
            Vehicle* secondCar = static_cast<Vehicle*>(second);
            if ((GameObjectManager::isCop(first) && player->getVehicle() == second)
                || (GameObjectManager::isCop(second) && player->getVehicle() == first)) {
                // Retail does nothing when the player and a police car collide.
            } else if (firstCar->driver && player->getVehicle() == second) {
                firstCar->driver->movementFlags |= 0x40;
            } else if (secondCar->driver && player->getVehicle() == first) {
                secondCar->driver->movementFlags |= 0x40;
            }
        }
        if (!point->shape1->IsSensor()) {
            const float dot = point->normal.x * point->velocity.x + point->normal.y * point->velocity.y;
            static_cast<Vehicle*>(second)->collision(
                vector3df(point->normal.x * dot, point->normal.y * dot, 0.0f),
                first ? first->getType() : -1,
                first && GameObjectManager::isVehicle(first) ? static_cast<Vehicle*>(first) : 0);
        }
    }

    if (first && !second) {
        if (first->getType() == LevelObject::TYPE_CHARACTER
            && static_cast<Character*>(first)->followsWalls)
            static_cast<Character*>(first)->followWall(
                vector3df(point->normal.y, -point->normal.x, 0.0f));
    }
    if (second && !first) {
        if (second->getType() == LevelObject::TYPE_CHARACTER
            && static_cast<Character*>(second)->followsWalls)
            static_cast<Character*>(second)->followWall(
                vector3df(point->normal.y, -point->normal.x, 0.0f));
    }
    if (first && GameObjectManager::isCharacter(first) && second
        && GameObjectManager::isCharacter(second)) {
        if (absoluteValue(point->velocity.x * point->normal.x + point->velocity.y * point->normal.y)
            > 15.0f / 3.6f) {
            static_cast<Character*>(first)->onBumped();
            static_cast<Character*>(second)->onBumped();
        }
    }

    if (firstData && firstData->segmentIndex != -1) {
        intrusive_ptr<BatchMesh> mesh;
        Application::GetInstance();
        mesh = GS3DStuff::s_batchMesh;
        const SSegmentExt* ext = *reinterpret_cast<SSegmentExt**>(
            mesh->segments + mesh->segmentStride * firstData->segmentIndex + 44);
        if (ext->getType() == 3 || ext->getType() == 5) {
            const b2Body* body = point->shape2->GetBody();
            const float scale = body->GetMass() / 1000.0f;
            float energy = body->GetLinearVelocity().LengthSquared();
            energy *= scale;
            if (energy > 30.8641942f) {
                int i;
                for (i = 0; i < 5; ++i) {
                    if (PhysicAttributes::s_destructibleInfos[i].segmentIndex == -1)
                        break;
                }
                if (i != 5) {
                    DestructibleInfo& info = PhysicAttributes::s_destructibleInfos[i];
                    info.staticShape = point->shape1;
                    info.shape = point->shape2;
                    const b2Body* own = point->shape1->GetBody();
                    const b2Body* other = point->shape2->GetBody();
                    const float x = (own->GetPosition().x - other->GetPosition().x) * 100.0f;
                    const float y = (own->GetPosition().y - other->GetPosition().y) * 100.0f;
                    info.velocity = other->GetLinearVelocity();
                    info.push = vector3df(x, y, 50.0f).normalize() * info.velocity.Length();
                    info.segmentIndex = firstData->segmentIndex;
                    info.count = 2000;
                    info.Hit();
                }
            }
        }
    }
    if (secondData && secondData->segmentIndex != -1) {
        intrusive_ptr<BatchMesh> mesh;
        Application::GetInstance();
        mesh = GS3DStuff::s_batchMesh;
        const SSegmentExt* ext = *reinterpret_cast<SSegmentExt**>(
            mesh->segments + mesh->segmentStride * secondData->segmentIndex + 44);
        if (ext->getType() == 3 || ext->getType() == 5) {
            const b2Body* body = point->shape1->GetBody();
            const float scale = body->GetMass() / 1000.0f;
            float energy = body->GetLinearVelocity().LengthSquared();
            energy *= scale;
            if (energy > 30.8641942f) {
                int i;
                for (i = 0; i < 5; ++i) {
                    if (PhysicAttributes::s_destructibleInfos[i].segmentIndex == -1)
                        break;
                }
                if (i != 5) {
                    DestructibleInfo& info = PhysicAttributes::s_destructibleInfos[i];
                    info.staticShape = point->shape2;
                    info.shape = point->shape1;
                    const b2Body* own = point->shape2->GetBody();
                    const b2Body* other = point->shape1->GetBody();
                    const float x = (own->GetPosition().x - other->GetPosition().x) * 100.0f;
                    const float y = (own->GetPosition().y - other->GetPosition().y) * 100.0f;
                    info.velocity = other->GetLinearVelocity();
                    info.push = vector3df(x, y, 50.0f).normalize() * info.velocity.Length();
                    info.segmentIndex = secondData->segmentIndex;
                    info.count = 2000;
                    info.Hit();
                }
            }
        }
    }
}
