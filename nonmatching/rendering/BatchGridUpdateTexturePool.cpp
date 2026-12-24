// Research candidate for CCustomBatchGridSceneNode::updateTexturePool (0x2d5f3c). See
// BatchGridUpdateTexturePool.md. This is the whole source of unit tu-batch-grid with the
// candidate (attempt 5) added.
//
// CCustomBatchGridSceneNode.cpp: one source for the retail translation unit
// CCustomBatchGridSceneNode.cpp (STT_FILE #5060, retail path
// sources/Game/GLitchExtensions/CCustomBatchGridSceneNode.cpp), verified in per-TU
// mode (miami_tu_v1). It merges the former units
// CCustomBatchGridSceneNodeIsAllDoneLoading, BatchGridSetReleased,
// CCustomBatchGridSceneNodeSetLoaded,
// CustomBatchGridDoRelease, CollisionCallbackCreate and CollisionCallbackDestroy, and
// this file's functions from BatchGridRegisterAndSpriteRenderer and WorldFreeStubs,
// on one class view. Functions appear in retail address order.
//
// The retail-WEAK copies that no matched code of this file references are selected
// too: SViewRectSub, buildTextureMatIdMap<256> and the SToProcess destructors and out
// as kept_weak; the IViewCallback and SToDelete destructors, in and out through their
// weak vtables (declared COMDAT referrers). Their D2s are discarded. Not selected
// here: SToProcess::in (unmatched; nonmatching/rendering/BatchGridSToProcess.md),
// removeCollisions, buildCollisions and createCollisions
// (nonmatching/rendering/BatchGridCollisions.md) and the large unmatched members (billboards, cells, texture pool, destructor).
//
// The constructors call a local IPA clone of vector<bool>::push_back (value folded to
// false); pushBackFalse stands in for it in the same way (verified equal, uncredited).
//
// setReleased calls a local IPA clone of vector<SSegment*>::resize (size argument
// folded to 0); resizeSegmentsToZero stands in for it (a local extra whose linked
// bytes and relocations are verified equal to the clone's; uncredited).
//
// Reconstructed from Miami retail assembly. Class view: offsets are those of the
// retail loads and stores; gaps are unobserved.

void operator delete(void*) throw();
extern "C" float ceilf(float value);
extern "C" float floorf(float value);
extern "C" void* memset(void* destination, int value, __SIZE_TYPE__ size);
inline void* operator new(__SIZE_TYPE__, void* place) { return place; }
void* CustomAlloc(unsigned int size, const char* file, int line, int category);
inline void* operator new(__SIZE_TYPE__ size, const char* file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace glitch {
namespace core {
template <typename T>
struct vector2d {
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d<T>& other) : X(other.X), Y(other.Y) {}
    T X;
    T Y;
};

template <typename T>
struct position2d {
    position2d(T x, T y) : X(x), Y(y) {}
    position2d(const position2d<T>& other) : X(other.X), Y(other.Y) {}
    T X;
    T Y;
};

template <typename T>
struct dimension2d {
    T Width;
    T Height;
};

template <typename T>
struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    bool operator!=(const vector3d<T>& other) const { return X != other.X || Y != other.Y || Z != other.Z; }
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    bool operator<=(const vector3d<T>& other) const
    {
        return X <= other.X && Y <= other.Y && Z <= other.Z;
    }
    bool operator>=(const vector3d<T>& other) const
    {
        return X >= other.X && Y >= other.Y && Z >= other.Z;
    }
    T X;
    T Y;
    T Z;
};

template <typename T>
struct aabbox3d {
    aabbox3d(const vector3d<T>& min, const vector3d<T>& max) : MinEdge(min), MaxEdge(max) {}
    aabbox3d(const aabbox3d<T>& other) : MinEdge(other.MinEdge), MaxEdge(other.MaxEdge) {}
    bool intersectsWithBox(const aabbox3d<T>& other) const
    {
        return MinEdge <= other.MaxEdge && MaxEdge >= other.MinEdge;
    }
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}

// The reference count and its vtable belong to another translation unit.
struct SReferenceCount {
    SReferenceCount() : referenceCount(1) {}
    int referenceCount;
};

class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

namespace io {
class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes();
    virtual void deserializeAttributes();
    virtual ~IAttributeExchangingObject() {}
};
}

namespace video {
class CMaterial {
public:
    int referenceCount;
};
}
}

namespace boost {
inline void intrusive_ptr_add_ref(glitch::video::CMaterial* material)
{
    ++material->referenceCount;
}

template <class T>
class intrusive_ptr {
    typedef intrusive_ptr this_type;
public:
    typedef T* this_type::*unspecified_bool_type;
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr();
    T* get() const { return px; }
    operator unspecified_bool_type() const { return px == 0 ? 0 : &this_type::px; }
private:
    T* px;
};
}

struct SSegmentExt;

namespace glitch {
namespace scene {
// Virtual lists sized to the retail vtables; the slot names are placeholders.
class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    ISceneNode();
    virtual ~ISceneNode();
    virtual void s0(); virtual void s1(); virtual void s2(); virtual void s3();
    virtual void s4(); virtual void s5(); virtual void s6(); virtual void s7();
    virtual void s8(); virtual void s9(); virtual void s10(); virtual void s11();
    virtual void s12(); virtual void s13(); virtual void s14(); virtual void s15();
    virtual void s16(); virtual void s17(); virtual void s18(); virtual void s19();
    virtual void s20(); virtual void s21(); virtual void s22(); virtual void s23();
    virtual void s24(); virtual void s25(); virtual void s26(); virtual void s27();
    virtual void s28(); virtual void s29(); virtual void s30(); virtual void s31();
    virtual void s32(); virtual void s33(); virtual void s34(); virtual void s35();
    virtual void s36(); virtual void s37(); virtual void s38(); virtual void s39();
    virtual void s40(); virtual void s41(); virtual void s42(); virtual void s43();
    virtual void s44(); virtual void s45(); virtual void s46(); virtual void s47();
    virtual void s48(); virtual void s49(); virtual void s50(); virtual void s51();
    virtual void s52(); virtual void s53(); virtual void s54(); virtual void s55();
    virtual void s56();
};

class SViewFrustum;

class IMeshSceneNode : public ISceneNode {
public:
    IMeshSceneNode();
    virtual void m0(); virtual void m1();
};

class CBatchMesh {
public:
    // One batch segment (stride bytes apart in the pool).
    struct SSegment {
        void* reference;                       // +0
        int index;                             // +4
        unsigned char unknown8[4];
        core::aabbox3d<float>* bounds;         // +12
        unsigned char unknown16[16];
        bool active;                           // +32
        unsigned char unknown33[11];
        SSegmentExt* ext;                      // +44
    };

    struct SRange {
        int group;
        int index;
    };

    struct SGroup {
        unsigned char unknown0[12];
        unsigned short firstSegment;           // +12
        unsigned char unknown14[6];
    };

    SSegment* getSegment(int index)
    {
        return reinterpret_cast<SSegment*>(segments + index * segmentStride);
    }

    // Maps a compiled segment handle to its source segment.
    SSegment* getSourceSegment(void* handle) const
    {
        const SRange& range = ranges[reinterpret_cast<int>(handle)];
        return reinterpret_cast<SSegment*>(
            segments + (groups[range.group].firstSegment + range.index) * segmentStride);
    }

    unsigned char unknown0[8];
    char* segments;                            // +8
    unsigned char unknown12[8];
    SRange* ranges;                            // +20
    unsigned char unknown24[8];
    SGroup* groups;                            // +32
    unsigned char unknown36[76];
    int segmentStride;                         // +112
};

class CBatchSceneNode : public IMeshSceneNode {
public:
    CBatchSceneNode();
    virtual ~CBatchSceneNode();
    virtual void b0(); virtual void b1(); virtual void b2(); virtual void b3(); virtual void b4();

    unsigned char unknown4[0x12c - 4];
    CBatchMesh* m_segments;                    // +0x12c
    unsigned char unknown130[0x15c - 0x130];
    core::dimension2d<unsigned int> gridSize;  // +0x15c
    unsigned char unknown164[0x170 - 0x164];
    core::vector2d<float> gridOrigin;          // +0x170
    core::vector2d<float> gridExtent;          // +0x178
};

template <class Node, class Mesh> class CBatchGridSceneNodeTmpl : public Node {
public:
    CBatchGridSceneNodeTmpl(const core::dimension2d<unsigned int>& size, unsigned int first, int second);
    CBatchGridSceneNodeTmpl(const core::dimension2d<unsigned int>& size, unsigned int first, int second,
                            boost::intrusive_ptr<Mesh>& mesh);
    virtual ~CBatchGridSceneNodeTmpl();
    void onRegisterSceneNode();

    void* gridCells;                           // +0x180
    void* gridVisible;                         // +0x184
};
}
}

void CustomFree(void* pointer, int flags);

namespace std {
struct random_access_iterator_tag {};

template <typename T>
class allocator {
public:
    T* allocate(unsigned int count, const void* hint);
};

class __node_alloc {
public:
    static void _M_deallocate(void* pointer, unsigned int bytes);
};

}

// STLport's bit iterators and vector<bool> storage.
namespace stlp_priv {
struct _Bit_reference {
    _Bit_reference(unsigned int* p, unsigned int mask) : _M_p(p), _M_mask(mask) {}
    unsigned int* _M_p;
    unsigned int _M_mask;

    operator bool() const { return (*_M_p & _M_mask) != 0; }
    _Bit_reference& operator=(bool value)
    {
        if (value)
            *_M_p |= _M_mask;
        else
            *_M_p &= ~_M_mask;
        return *this;
    }
};

struct _Bit_iterator_base {
    _Bit_iterator_base(unsigned int* p, unsigned int offset) : _M_p(p), _M_offset(offset) {}
    void _M_bump_up()
    {
        if (_M_offset++ == 31) {
            _M_offset = 0;
            ++_M_p;
        }
    }
    void _M_advance(int count)
    {
        int offset = count + _M_offset;
        _M_p += offset / 32;
        offset = offset % 32;
        if (offset < 0) {
            offset += 32;
            --_M_p;
        }
        _M_offset = offset;
    }
    int _M_subtract(const _Bit_iterator_base& other) const
    {
        return 32 * (_M_p - other._M_p) + _M_offset - other._M_offset;
    }

    unsigned int* _M_p;
    unsigned int _M_offset;
};

template <class Ref, class Ptr>
struct _Bit_iter : public _Bit_iterator_base {
    _Bit_iter() : _Bit_iterator_base(0, 0) {}
    _Bit_iter(unsigned int* p, unsigned int offset) : _Bit_iterator_base(p, offset) {}
    _Bit_iter(const _Bit_iter& other) : _Bit_iterator_base(other) {}
    Ref operator*() const { return Ref(_M_p, 1U << _M_offset); }
    _Bit_iter& operator++()
    {
        _M_bump_up();
        return *this;
    }
    _Bit_iter operator++(int)
    {
        _Bit_iter old = *this;
        _M_bump_up();
        return old;
    }
    _Bit_iter& operator+=(int count)
    {
        _M_advance(count);
        return *this;
    }
    _Bit_iter operator+(int count) const
    {
        _Bit_iter result = *this;
        return result += count;
    }
    int operator-(const _Bit_iter& other) const { return _M_subtract(other); }
};

template <class InputIter, class OutputIter, class Distance>
OutputIter __copy(InputIter first, InputIter last, OutputIter result,
                  const std::random_access_iterator_tag&, Distance*);

template <class BidirectionalIter1, class BidirectionalIter2, class Distance>
BidirectionalIter2 __copy_backward(BidirectionalIter1 first, BidirectionalIter1 last,
                                   BidirectionalIter2 result,
                                   const std::random_access_iterator_tag&, Distance*);

template <class InputIter, class OutputIter>
inline OutputIter __copy_aux(InputIter first, InputIter last, OutputIter result)
{
    return __copy(first, last, result, std::random_access_iterator_tag(), (int*)0);
}

template <class InputIter, class OutputIter>
inline OutputIter copy(InputIter first, InputIter last, OutputIter result)
{
    return __copy_aux(first, last, result);
}

// The allocator proxy: the allocator base and the storage end share one word.
template <class Value, class Alloc>
struct _STLP_alloc_proxy : public Alloc {
    _STLP_alloc_proxy(Value value) : _M_data(value) {}
    Value _M_data;
};

template <class Alloc>
struct _Bvector_base {
    typedef _Bit_iter<_Bit_reference, _Bit_reference*> iterator;
    _Bvector_base() : _M_start(), _M_finish(), _M_end_of_storage(0) {}
    unsigned int* _M_bit_alloc(unsigned int count)
    {
        return _M_end_of_storage.allocate((count + 31) / 32, 0);
    }
    void _M_deallocate();

    iterator _M_start;
    iterator _M_finish;
    _STLP_alloc_proxy<unsigned int*, std::allocator<unsigned int> > _M_end_of_storage;
};
}

// Minimal STLport-shaped containers: vector, the vector<bool> bit
// reference, and deque<void*> (start iterator at +0, finish iterator at +16).
namespace std {
struct __false_type {};
struct __true_type {};

template <typename T, typename A = allocator<T> >
class vector : private A {
public:
    vector() : _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    ~vector()
    {
        if (_M_start)
            CustomFree(_M_start, 0);
    }

    unsigned int size() const { return _M_finish - _M_start; }
    T& operator[](unsigned int index) { return _M_start[index]; }
    void clear()
    {
        if (_M_finish != _M_start)
            _M_finish = _M_start;
    }

    void push_back(const T& value)
    {
        if (_M_finish != _M_end_of_storage) {
            new (_M_finish) T(value);
            ++_M_finish;
        } else {
            _M_insert_overflow_aux(_M_finish, value, __false_type(), 1, true);
        }
    }
    void resize(unsigned int count, const T& value)
    {
        T* finish = _M_finish;
        T* start = _M_start;
        const unsigned int size = finish - start;
        if (count < size) {
            if (finish != start + count)
                _M_finish = start + count;
        } else {
            _M_fill_insert(finish, count - size, value);
        }
    }

    void _M_insert_overflow_aux(T* position, const T& value, const __false_type&,
                                unsigned int count, bool atEnd);
    void _M_insert_overflow(T* position, const T& value, const __true_type&,
                            unsigned int count, bool atEnd);
    void _M_fill_insert(T* position, unsigned int count, const T& value);

    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};

template <typename A>
class vector<bool, A> : public stlp_priv::_Bvector_base<A> {
public:
    typedef typename stlp_priv::_Bvector_base<A>::iterator iterator;
    stlp_priv::_Bit_reference operator[](unsigned int index);
    iterator begin() { return this->_M_start; }
    iterator end() { return this->_M_finish; }
    unsigned int size() { return (unsigned int)(end() - begin()); }

    void push_back(bool value)
    {
        if (this->_M_finish._M_p != this->_M_end_of_storage._M_data) {
            *this->_M_finish = value;
            ++this->_M_finish;
        } else {
            _M_insert_aux(this->_M_finish, value);
        }
    }

    // push_back takes only the reallocating branch; GCC drops the other one.
    void _M_insert_aux(iterator position, bool value)
    {
        if (this->_M_finish._M_p != this->_M_end_of_storage._M_data) {
            stlp_priv::__copy_backward(position, this->_M_finish, this->_M_finish + 1,
                                       random_access_iterator_tag(), (int*)0);
            *position = value;
            ++this->_M_finish;
        } else {
            unsigned int length = size() ? 2 * size() : 32;
            unsigned int* storage = this->_M_bit_alloc(length);
            iterator it = stlp_priv::copy(begin(), position, iterator(storage, 0));
            *it++ = value;
            this->_M_finish = stlp_priv::copy(position, end(), it);
            this->_M_deallocate();
            this->_M_end_of_storage._M_data = storage + (length + 31) / 32;
            this->_M_start = iterator(storage, 0);
        }
    }
};

// A deque iterator; a node holds 32 pointers.
template <class T>
struct _Deque_iterator {
    _Deque_iterator(const _Deque_iterator& other)
        : cur(other.cur), first(other.first), last(other.last), node(other.node) {}
    int operator-(const _Deque_iterator& other) const
    {
        return 32 * (node - other.node - 1) + (cur - first) + (other.last - other.cur);
    }
    void setNode(T** newNode)
    {
        node = newNode;
        first = *newNode;
        last = first + 32;
    }

    T* cur;    // +0
    T* first;  // +4
    T* last;   // +8
    T** node;  // +12
};

template <class T, class A = allocator<T> > class deque {
public:
    typedef _Deque_iterator<T> iterator;
    iterator begin() const { return start; }
    iterator end() const { return finish; }
    unsigned int size() const
    {
        const iterator first = start;
        return finish - first;
    }
    T& front() { return *start.cur; }
    void push_back(const T& value)
    {
        if (finish.cur != finish.last - 1) {
            *finish.cur = value;
            ++finish.cur;
        } else {
            _M_push_back_aux_v(value);
        }
    }
    void pop_front()
    {
        if (start.cur != start.last - 1) {
            ++start.cur;
        } else {
            if (start.first)
                __node_alloc::_M_deallocate(start.first, 128);
            start.setNode(start.node + 1);
            start.cur = start.first;
        }
    }
    void _M_push_back_aux_v(const T& value);

private:
    iterator start;   // +0
    iterator finish;  // +16
};

template <class T1, class T2> struct pair { T1 first; T2 second; };

template <class T, class C = deque<T> > class queue {
public:
    unsigned int size() const { return c.size(); }
    T& front() { return c.front(); }
    void push(const T& value) { c.push_back(value); }
    void pop() { c.pop_front(); }

private:
    C c;
};
}

template <class T> class GameAllocator {};

class CStreamTexture {
public:
    bool isStreamed();
    int getPoolMaterialID();
    void resetStream(bool release);
};

typedef std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> > TextureVector;
typedef std::vector<glitch::core::position2d<int>, GameAllocator<glitch::core::position2d<int> > > SafeCellVector;

namespace std {
template <>
inline void TextureVector::push_back(CStreamTexture* const& value)
{
    if (_M_finish != _M_end_of_storage) {
        *_M_finish = value;
        ++_M_finish;
    } else {
        _M_insert_overflow(_M_finish, value, __true_type(), 1, true);
    }
}
}

extern TextureVector safeTextures;
extern SafeCellVector newSafeCells;

// Stands in for the retail clone of SafeCellVector::_M_insert_overflow_aux, which only serves
// newSafeCells.
void insertSafeCellOverflow(glitch::core::position2d<int>* position, const glitch::core::position2d<int>& value,
                            unsigned int count, bool atEnd);

namespace std {
template <>
inline void SafeCellVector::push_back(const glitch::core::position2d<int>& value)
{
    if (_M_finish != _M_end_of_storage) {
        new (_M_finish) glitch::core::position2d<int>(value);
        ++_M_finish;
    } else {
        insertSafeCellOverflow(_M_finish, value, 1, true);
    }
}
}

// Indexes the streamed textures by pool material id. Retail keeps the <256>
// instantiation as a weak copy here; its caller is not matched yet (kept_weak).
template <unsigned int N>
void buildTextureMatIdMap(std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >& textures,
                          CStreamTexture* (&map)[N])
{
    for (int i = 0; i < textures.size(); ++i)
        map[textures[i]->getPoolMaterialID()] = textures[i];
}

template void buildTextureMatIdMap<256u>(std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >& textures,
                                         CStreamTexture* (&map)[256]);

struct StreamTextureVector {
    CStreamTexture** first;
    CStreamTexture** last;
    unsigned int size() const { return last - first; }
};

class CStreamTextureManager {
public:
    static CStreamTextureManager* Get();
    StreamTextureVector& getTexturesToStream();
};

struct b2Vec2 {
    b2Vec2() {}
    void SetZero()
    {
        x = 0.0f;
        y = 0.0f;
    }
    void Set(float newX, float newY)
    {
        x = newX;
        y = newY;
    }
    float x, y;
};

struct b2FilterData {
    unsigned short categoryBits;   // +26
    unsigned short maskBits;       // +28
    short groupIndex;              // +30
};

enum b2ShapeType { e_unknownShape = -1, e_circleShape, e_polygonShape };

// The shape definitions get placeholder key functions so that their vtables stay
// external.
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
    int type;              // +4: a b2ShapeType
    void* userData;        // +8
    float friction;        // +12
    float restitution;     // +16
    float density;         // +20
    bool isSensor;         // +24
    b2FilterData filter;   // +26
};

struct b2PolygonDef : public b2ShapeDef {
    b2PolygonDef()
    {
        type = e_polygonShape;
        vertexCount = 0;
    }
    virtual void keyFunction();   // placeholder, defined elsewhere
    b2Vec2 vertices[4];   // +32: b2_maxPolygonVertices is 4
    int vertexCount;      // +64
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
    b2MassData massData;    // +0
    void* userData;         // +16
    b2Vec2 position;        // +20
    float angle;            // +28
    float linearDamping;    // +32
    float angularDamping;   // +36
    bool allowSleep;        // +40
    bool isSleeping;        // +41
    bool fixedRotation;     // +42
    bool isBullet;          // +43
};

class b2Shape;
class b2Body {
public:
    b2Shape* CreateShape(b2ShapeDef* def);
};

class b2World {
public:
    b2Body* CreateBody(const b2BodyDef* def);
};

struct PhysicAttributes {
    static b2World* s_world;
};

// The height range of a body and the heights of its four corners.
class LevelObject;
class Box2DUserInfo {
public:
    Box2DUserInfo(LevelObject* owner, float minHeight, float maxHeight, float first, float second, bool flag,
                  void* data, float third, float fourth);
    unsigned char unknown0[36];
};

typedef std::vector<b2Body*, GameAllocator<b2Body*> > BodyVector;

namespace std {
template <>
inline void vector<b2Body*, GameAllocator<b2Body*> >::push_back(b2Body* const& value)
{
    if (_M_finish != _M_end_of_storage) {
        *_M_finish = value;
        ++_M_finish;
    } else {
        _M_insert_overflow(_M_finish, value, __true_type(), 1, true);
    }
}

template <typename T>
inline const T& max(const T& a, const T& b)
{
    return a < b ? b : a;
}

template <typename T>
inline const T& min(const T& a, const T& b)
{
    return b < a ? b : a;
}
}

// A pooled Box2D body definition and the bodies built from it.
struct CollisionBodyDef {
    BodyVector bodies;                         // +0
    b2BodyDef bodyDef;                         // +12
    b2ShapeDef* shape;                         // +56
};

// The collision types 2, 3 and 5 are restored after their bodies are rebuilt; types
// 6, 9 and 10 build one body per triangle.
struct SSegmentExt {
    void Restore();
    short getType() const { return type; }

    short type;                                // +0
    unsigned short flags;                      // +2
    CollisionBodyDef* body;                    // +4
};

typedef std::vector<glitch::scene::CBatchMesh::SSegment*, GameAllocator<glitch::scene::CBatchMesh::SSegment*> >
    SegmentList;

// Stands in for the retail clone of SegmentList::resize(0, value), GCC's IPA
// specialisation with the size folded in; its body reproduces the clone's code
// (erase(begin(), end()) when not empty, otherwise an empty fill-insert at the end).
void resizeSegmentsToZero(SegmentList* list, glitch::scene::CBatchMesh::SSegment* const& value);

// The same clone for vector<position2d<int> >::resize(0, value).
void resizePositionsToZero(std::vector<glitch::core::position2d<int> >* list,
                           const glitch::core::position2d<int>& value);

extern SegmentList segmentToProcess;
extern bool g_createCollisions;
extern std::queue<void*> gCollisionSegmentHandles;
extern std::queue<void*> g_removedCollisionSegmentHandles;

// Stands in for the retail clone of vector<bool>::push_back(bool) with the value folded
// to false.
void pushBackFalse(std::vector<bool>* bits);

void DestroyCollisionCallback(int unused, void* handle, void* user);

// The materials of a cell, by pool material id.
typedef std::pair<int, boost::intrusive_ptr<glitch::video::CMaterial> > MaterialRef;
typedef std::vector<MaterialRef> MaterialRefVector;

class CCustomBatchGridSceneNode;
void createCollisions(CCustomBatchGridSceneNode* node, glitch::core::vector3d<float>& position, float radius,
                      const glitch::core::aabbox3d<float>& box);
void removeCollisions(CCustomBatchGridSceneNode* node, glitch::core::vector3d<float>& position,
                      const glitch::core::aabbox3d<float>& box);

// s0 stands for the class's key function, so its vtable is not emitted here. The retail
// virtuals are declared non-virtual until their slots are established.
class CCustomBatchGridSceneNode
    : public glitch::scene::CBatchGridSceneNodeTmpl<glitch::scene::CBatchSceneNode, glitch::scene::CBatchMesh> {
public:
    // The grid visitors are header inlines: retail keeps their D1, D0, in, out and
    // vtables as weak copies and has no D2 (discarded here). Nothing matched in this
    // file constructs them, so `used` emits them (kept_weak).
    class IViewCallback {
    public:
        virtual __attribute__((used)) ~IViewCallback() {}
        virtual void in(int x, int y, int width, int height) = 0;
        virtual void out(int x, int y, int width, int height) = 0;
    };

    // Queues each still-unvisited cell inside the grid and marks it visited (in() is
    // not reconstructed yet).
    struct SToProcess : public IViewCallback {
        virtual __attribute__((used)) ~SToProcess() {}
        virtual void in(int x, int y, int width, int height);
        virtual __attribute__((used)) void out(int, int, int, int) {}

        std::vector<bool>* visited;                             // +4
        std::vector<glitch::core::vector2d<int> >* cells;       // +8
    };

    // Queues each visited cell inside the grid and clears its visited bit.
    struct SToDelete : public IViewCallback {
        virtual __attribute__((used)) ~SToDelete() {}
        virtual __attribute__((used)) void in(int x, int y, int width, int height)
        {
            if (y < 0 || x < 0 || y >= height || x >= width)
                return;
            int index = width * y + x;
            if (!(*visited)[index])
                return;
            (*visited)[index] = false;
            cells->push_back(glitch::core::vector2d<int>(x, y));
        }
        virtual __attribute__((used)) void out(int, int, int, int) {}

        std::vector<bool>* visited;                             // +4
        std::vector<glitch::core::vector2d<int> >* cells;       // +8
    };

    struct SViewRect {
        float X0;   // +0
        float Y0;   // +4
        float X1;   // +8
        float Y1;   // +0xc
    };

    // Visits the cells of view: out() for those also inside other, in() for the rest.
    // A header inline that retail keeps as a weak copy; its callers are not matched yet,
    // so `used` emits it (kept_weak).
    __attribute__((used)) void SViewRectSub(const SViewRect& view, const SViewRect& other,
                                            IViewCallback& callback, int first, int second)
    {
        if (view.X1 - view.X0 == 0.0f && view.Y1 - view.Y0 == 0.0f)
            return;

        const int startY = (int)view.Y0;
        const int endY = (int)ceilf(view.Y1);
        const int startX = (int)view.X0;
        const int endX = (int)ceilf(view.X1);
        const int otherStartY = (int)other.Y0;
        const int otherEndY = (int)ceilf(other.Y1);
        const int otherStartX = (int)other.X0;
        const int otherEndX = (int)ceilf(other.X1);

        for (int y = startY; y < endY; ++y) {
            for (int x = startX; x < endX; ++x) {
                if (x >= otherStartX && x < otherEndX && y >= otherStartY && y < otherEndY)
                    callback.out(x, y, first, second);
                else
                    callback.in(x, y, first, second);
            }
        }
    }

    CCustomBatchGridSceneNode(const glitch::core::dimension2d<unsigned int>& size, unsigned int first,
                              int second);
    CCustomBatchGridSceneNode(const glitch::core::dimension2d<unsigned int>& size, unsigned int first,
                              int second, boost::intrusive_ptr<glitch::scene::CBatchMesh>& mesh);
    virtual void s0();
    virtual ~CCustomBatchGridSceneNode();

    bool IsAllDoneLoading();
    void onRegisterSceneNode();
    void updateBillboards();
    void setLoaded(int x, int y);
    void setReleased(int x, int y);
    bool doRelease(void* segment) const;
    void CreateCollisions(void* segment);
    static void CreateCollisions(const glitch::core::vector3d<float>& a, const glitch::core::vector3d<float>& b,
                                 const glitch::core::vector3d<float>& c, bool oneSided, void* data,
                                 BodyVector* bodies, const glitch::core::vector3d<float>& d, int triangle,
                                 bool sensor);

    void updateCells(glitch::core::vector3d<float>& position, float radius, float margin);
    void updateTexturePool(const glitch::scene::SViewFrustum* frustum, glitch::core::vector3d<float>& position,
                           float radius, float margin, float unused, TextureVector& textures,
                           TextureVector& streams);

    float toCellX(float x) const { return (x - gridOrigin.X) * gridSize.Width / gridExtent.X; }
    float toCellY(float y) const { return (y - gridOrigin.Y) * gridSize.Height / gridExtent.Y; }
    unsigned int cellIndex(const glitch::core::position2d<int>& cell) const
    {
        return cell.Y * gridSize.Width + cell.X;
    }
    MaterialRefVector& getMaterials(const glitch::core::position2d<int>& cell)
    {
        return materials[cellIndex(cell)];
    }

    SToProcess toProcess;                                           // +0x188
    SToDelete toDelete;                                             // +0x194
    std::vector<glitch::core::vector2d<int> > cellsToProcess;       // +0x1a0
    std::vector<glitch::core::vector2d<int> > cellsToDelete;        // +0x1ac
    glitch::core::vector3d<float> lastPosition;                     // +0x1b8
    std::vector<bool> visited;                                      // +0x1c4
    std::vector<SegmentList, GameAllocator<SegmentList> > cellSegments;   // +0x1d8
    std::vector<MaterialRefVector> materials;                       // +0x1e4
    int lastLoadedX;                                                // +0x1f0
    int lastLoadedY;                                                // +0x1f4
    std::vector<glitch::core::position2d<int> > loaded;            // +0x1f8
    std::vector<glitch::core::position2d<int> > released;          // +0x204
};

namespace std {
// Out-of-line weak copies.
template <>
void vector<SegmentList, GameAllocator<SegmentList> >::push_back(const SegmentList& value);
template <>
void vector<SegmentList, GameAllocator<SegmentList> >::resize(unsigned int count, const SegmentList& value);
}

bool isSegmentLoaded(CCustomBatchGridSceneNode* node, void* segment)
{
    return true;
}

bool CCustomBatchGridSceneNode::IsAllDoneLoading()
{
    return CStreamTextureManager::Get()->getTexturesToStream().size() == 0;
}

void resizeSegmentsToZero(SegmentList* list, glitch::scene::CBatchMesh::SSegment* const& value)
{
    glitch::scene::CBatchMesh::SSegment** start = list->_M_start;
    glitch::scene::CBatchMesh::SSegment** finish = list->_M_finish;
    unsigned int size = finish - start;
    if (0 < size) {
        if (finish != start)
            list->_M_finish = start;
    } else {
        list->_M_fill_insert(finish, 0, value);
    }
}

// Builds the static body of one collision triangle, or of a quad when d is not zero. The
// body sits at the centre of the corners, in metres.
void CCustomBatchGridSceneNode::CreateCollisions(const glitch::core::vector3d<float>& a,
                                                 const glitch::core::vector3d<float>& b,
                                                 const glitch::core::vector3d<float>& c, bool oneSided,
                                                 void* data, BodyVector* bodies,
                                                 const glitch::core::vector3d<float>& d, int triangle,
                                                 bool sensor)
{
    static int count = 0;
    b2BodyDef bodyDef;
    b2Vec2 center;
    const bool quad = d.X != 0.0f || d.Y != 0.0f || d.Z != 0.0f;
    if (quad) {
        center.x = (a.X + b.X + c.X + d.X) * 0.25f;
        center.y = (a.Y + b.Y + c.Y + d.Y) * 0.25f;
    } else {
        center.x = (a.X + b.X + c.X) * (1.0f / 3.0f);
        center.y = (a.Y + b.Y + c.Y) * (1.0f / 3.0f);
    }
    bodyDef.position.x = center.x / 100.0f;
    bodyDef.position.y = center.y / 100.0f;

    b2PolygonDef shape;
    if (oneSided) {
        shape.vertices[0].x = (a.X - center.x) / 100.0f;
        shape.vertices[0].y = (a.Y - center.y) / 100.0f;
        shape.vertices[1].x = (b.X - center.x) / 100.0f;
        shape.vertices[1].y = (b.Y - center.y) / 100.0f;
        shape.vertices[2].x = (c.X - center.x) / 100.0f;
        shape.vertices[2].y = (c.Y - center.y) / 100.0f;
        const float height = std::max(a.Z, std::max(b.Z, c.Z));
        bodyDef.userData = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CCustomBatchGridSceneNode.cpp", 1611, 0)
            Box2DUserInfo(0, -999999.0f, height, a.Z, b.Z, false, data, c.Z, d.Z);
    } else {
        shape.vertices[0].x = (c.X - center.x) / 100.0f;
        shape.vertices[0].y = (c.Y - center.y) / 100.0f;
        shape.vertices[1].x = (b.X - center.x) / 100.0f;
        shape.vertices[1].y = (b.Y - center.y) / 100.0f;
        shape.vertices[2].x = (a.X - center.x) / 100.0f;
        shape.vertices[2].y = (a.Y - center.y) / 100.0f;
        const float height = std::min(a.Z, std::min(b.Z, c.Z));
        bodyDef.userData = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CCustomBatchGridSceneNode.cpp", 1621, 0)
            Box2DUserInfo(0, height, 999999.0f, c.Z, b.Z, false, data, a.Z, d.Z);
    }

    if (d != glitch::core::vector3d<float>(0.0f, 0.0f, 0.0f)) {
        shape.vertices[3].x = (d.X - center.x) / 100.0f;
        shape.vertices[3].y = (d.Y - center.y) / 100.0f;
        shape.vertexCount = 4;
        ++count;
    } else {
        shape.vertexCount = 3;
    }

    shape.density = 1.0f;
    shape.restitution = 0.0f;
    shape.filter.maskBits = 0xFFFF;
    shape.filter.categoryBits = 0x0001;
    shape.filter.groupIndex = 999;
    shape.isSensor = sensor;
    b2Body* body = PhysicAttributes::s_world->CreateBody(&bodyDef);
    body->CreateShape(&shape);
    bodies->push_back(body);
}

// Billboards are refreshed only while collision creation is enabled.
void CCustomBatchGridSceneNode::onRegisterSceneNode()
{
    if (g_createCollisions)
        updateBillboards();
    glitch::scene::CBatchGridSceneNodeTmpl<glitch::scene::CBatchSceneNode,
                                           glitch::scene::CBatchMesh>::onRegisterSceneNode();
}

// Queues the loaded cell and remembers it as the last one.
void CCustomBatchGridSceneNode::setLoaded(int x, int y)
{
    loaded.push_back(glitch::core::position2d<int>(x, y));
    lastLoadedX = x;
    lastLoadedY = y;
}

// Queues the released cell and clears its segment list.
void CCustomBatchGridSceneNode::setReleased(int x, int y)
{
    released.push_back(glitch::core::position2d<int>(x, y));
    resizeSegmentsToZero(&cellSegments[y * gridSize.Width + x], 0);
}

void resizePositionsToZero(std::vector<glitch::core::position2d<int> >* list,
                           const glitch::core::position2d<int>& value)
{
    glitch::core::position2d<int>* start = list->_M_start;
    glitch::core::position2d<int>* finish = list->_M_finish;
    unsigned int size = finish - start;
    if (0 < size) {
        if (finish != start)
            list->_M_finish = start;
    } else {
        list->_M_fill_insert(finish, 0, value);
    }
}

void pushBackFalse(std::vector<bool>* bits)
{
    bits->push_back(false);
}

CCustomBatchGridSceneNode::CCustomBatchGridSceneNode(
    const glitch::core::dimension2d<unsigned int>& size, unsigned int first, int second)
    : glitch::scene::CBatchGridSceneNodeTmpl<glitch::scene::CBatchSceneNode, glitch::scene::CBatchMesh>(
          size, first, second),
      lastPosition(0.0f, 0.0f, 0.0f), lastLoadedX(0xffff), lastLoadedY(0xffff)
{
    const glitch::core::dimension2d<unsigned int> cells = gridSize;
    for (unsigned int y = 0; y < cells.Height; ++y)
        for (unsigned int x = 0; x < cells.Width; ++x)
            cellSegments.push_back(SegmentList());

    for (unsigned int y = 0; y < size.Height; ++y)
        for (unsigned int x = 0; x < size.Width; ++x)
            pushBackFalse(&visited);

    toProcess.cells = &cellsToProcess;
    toProcess.visited = &visited;
    toDelete.cells = &cellsToDelete;
    toDelete.visited = &visited;
}

CCustomBatchGridSceneNode::CCustomBatchGridSceneNode(
    const glitch::core::dimension2d<unsigned int>& size, unsigned int first, int second,
    boost::intrusive_ptr<glitch::scene::CBatchMesh>& mesh)
    : glitch::scene::CBatchGridSceneNodeTmpl<glitch::scene::CBatchSceneNode, glitch::scene::CBatchMesh>(
          size, first, second, mesh),
      lastPosition(0.0f, 0.0f, 0.0f), lastLoadedX(0xffff), lastLoadedY(0xffff)
{
    cellSegments.resize(gridSize.Width * gridSize.Height, SegmentList());

    for (unsigned int y = 0; y < size.Height; ++y)
        for (unsigned int x = 0; x < size.Width; ++x)
            pushBackFalse(&visited);

    toProcess.cells = &cellsToProcess;
    toProcess.visited = &visited;
    toDelete.cells = &cellsToDelete;
    toDelete.visited = &visited;
}

void DestroyCollisionCallback(int unused, void* handle, void* user)
{
    g_removedCollisionSegmentHandles.push(handle);
}

// A segment whose collision shape is of type 1 is queued for collision removal and
// kept; any other segment may be released.
bool CCustomBatchGridSceneNode::doRelease(void* segment) const
{
    SSegmentExt* collision = m_segments->getSegment(reinterpret_cast<int>(segment))->ext;
    if (collision && collision->type == 1) {
        DestroyCollisionCallback(0, segment, (void*)this);
        return false;
    }
    return true;
}

// Segment handles are queued only while collision creation is enabled.
void CreateCollisionCallback(int unused, void* handle, void* user)
{
    if (__builtin_expect(g_createCollisions, 0))
        gCollisionSegmentHandles.push(handle);
}

// Loads and releases the cells around the position, then collects the textures the visible cells
// need: those of newly loaded cells that do not stream go to streams, and every texture of a
// visited cell is marked safe. The streamed textures nothing needs any more are reset.
void CCustomBatchGridSceneNode::updateTexturePool(const glitch::scene::SViewFrustum* frustum,
                                                  glitch::core::vector3d<float>& position, float radius,
                                                  float margin, float unused, TextureVector& textures,
                                                  TextureVector& streams)
{
    typedef glitch::core::position2d<int> Cell;
    typedef glitch::core::vector3d<float> Vector;

    const float range = radius + margin;
    const float left = toCellX(position.X - range);
    const float top = toCellY(position.Y - range);
    const float right = toCellX(position.X + range);
    const float bottom = toCellY(position.Y + range);
    const float x0 = floorf(left);
    const float y0 = floorf(top);
    const float x1 = ceilf(right);
    const float y1 = ceilf(bottom);
    const Vector min((int)x0 * gridExtent.X / gridSize.Width + gridOrigin.X,
                     (int)y0 * gridExtent.Y / gridSize.Height + gridOrigin.Y, -999999.0f);
    const float endX = ceilf(x1);
    const float endY = ceilf(y1);
    const Vector max(endX * gridExtent.X / gridSize.Width + gridOrigin.X,
                     endY * gridExtent.Y / gridSize.Height + gridOrigin.Y, 999999.0f);
    const glitch::core::aabbox3d<float> box(min, max);
    createCollisions(this, position, radius, box);
    removeCollisions(this, position, box);

    resizePositionsToZero(&loaded, Cell(0, 0));
    resizePositionsToZero(&released, Cell(0, 0));
    if (safeTextures.size() != 0)
        safeTextures.clear();
    lastLoadedX = 0xffff;
    lastLoadedY = 0xffff;
    updateCells(position, radius, margin);
    if (loaded.size() != 0 || released.size() != 0) {
        resizeSegmentsToZero(&segmentToProcess, 0);
        CStreamTexture* textureById[256];
        CStreamTexture* safeById[256];
        CStreamTexture* streamById[256];
        memset(textureById, 0, sizeof(textureById));
        memset(safeById, 0, sizeof(safeById));
        memset(streamById, 0, sizeof(streamById));
        buildTextureMatIdMap(textures, textureById);

        for (int i = 0; i < loaded.size(); ++i) {
            const Cell cell = loaded[i];
            for (unsigned int j = 0; j < getMaterials(cell).size(); ++j) {
                const MaterialRef material = getMaterials(cell)[j];
                if (material.second) {
                    const int id = material.first;
                    CStreamTexture* texture = textureById[id];
                    if (texture) {
                        if (!texture->isStreamed()) {
                            if (!streamById[id]) {
                                streams.push_back(texture);
                                streamById[id] = texture;
                                safeTextures.push_back(texture);
                                safeById[id] = texture;
                            }
                        }
                    }
                }
            }
        }

        const glitch::core::dimension2d<unsigned int> size = gridSize;
        if (newSafeCells.size() != 0)
            newSafeCells.clear();
        for (int y = 0; y < size.Height; ++y) {
            for (int x = 0; x < size.Width; ++x) {
                if (*(visited.begin() + (y * size.Width + x)))
                    newSafeCells.push_back(Cell(x, y));
            }
        }

        for (int i = 0; i < newSafeCells.size(); ++i) {
            const Cell cell = newSafeCells[i];
            for (unsigned int j = 0; j < getMaterials(cell).size(); ++j) {
                const MaterialRef material = getMaterials(cell)[j];
                if (material.second) {
                    const int id = material.first;
                    CStreamTexture* texture = textureById[id];
                    if (texture && !safeById[id]) {
                        safeTextures.push_back(texture);
                        safeById[id] = texture;
                    }
                }
            }
        }

        for (int i = 0; i < textures.size(); ++i) {
            if (textures[i]->isStreamed() && !safeById[textures[i]->getPoolMaterialID()]
                && !streamById[textures[i]->getPoolMaterialID()]) {
                textures[i]->getPoolMaterialID();
                textures[i]->resetStream(true);
            }
        }
    }
}
