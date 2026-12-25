// Research candidate for CCustomBatchGridSceneNode::updateBillboards (0x2d1084), attempt 8. See
// BatchGridUpdateBillboards.md. This is the whole source of unit tu-batch-grid with attempt 8 of the
// candidate and the near miss of CreateCollisionsList (0x2d161c), the second user of IBuffer::unmap.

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
extern "C" float cosf(float value);
extern "C" float sinf(float value);
extern "C" float acosf(float value);
extern "C" float sqrtf(float value);
extern "C" double sqrt(double value);
extern "C" void* memmove(void* target, const void* source, __SIZE_TYPE__ size);
inline void* operator new(__SIZE_TYPE__, void* place) { return place; }
void* CustomAlloc(unsigned int size, const char* file, int line, int category);
inline void* operator new(__SIZE_TYPE__ size, const char* file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace glitch {
namespace core {
template <class T>
inline const T& min_(const T& a, const T& b)
{
    return a < b ? a : b;
}

template <class T>
inline const T& max_(const T& a, const T& b)
{
    return a < b ? b : a;
}

template <class T>
inline const T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}

template <typename T>
struct vector2d {
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d<T>& other) : X(other.X), Y(other.Y) {}
    T getLengthSQ() const { return X * X + Y * Y; }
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
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    bool operator!=(const vector3d<T>& other) const { return X != other.X || Y != other.Y || Z != other.Z; }
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T> operator-() const { return vector3d<T>(-X, -Y, -Z); }
    vector3d<T> operator*(T scale) const { return vector3d<T>(X * scale, Y * scale, Z * scale); }
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    bool operator==(const vector3d<T>& other) const { return X == other.X && Y == other.Y && Z == other.Z; }
    T dotProduct(const vector3d<T>& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return (T)sqrt((double)(X * X + Y * Y + Z * Z)); }
    vector3d<T> crossProduct(const vector3d<T>& other) const
    {
        return vector3d<T>(-other.Y * Z + other.Z * Y, -other.Z * X + Z * other.X, Y * -other.X + other.Y * X);
    }
    vector3d<T>& normalize();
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

typedef vector3d<float> vector3df;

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

template <typename T>
struct aabbox3d {
    aabbox3d(const vector3d<T>& min, const vector3d<T>& max) : MinEdge(min), MaxEdge(max) {}
    aabbox3d(const aabbox3d<T>& other) : MinEdge(other.MinEdge), MaxEdge(other.MaxEdge) {}
    bool intersectsWithBox(const aabbox3d<T>& other) const
    {
        return MinEdge <= other.MaxEdge && MaxEdge >= other.MinEdge;
    }
    vector3d<T> getCenter() const { return (MinEdge + MaxEdge) * 0.5f; }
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
    void drop() const;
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
class CMaterial;

enum E_BUFFER_MAP_ACCESS { EBMA_READ_WRITE = 5 };
enum E_BUFFER_READ_MAP_ACCESS { EBRMA_READ = 1 };

class IBuffer : public IReferenceCounted {
public:
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void commitMapped();               // slot 9

    void* map(E_BUFFER_MAP_ACCESS access);
    void* map(E_BUFFER_READ_MAP_ACCESS access) const;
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

    unsigned char unknown8[0x16 - 8];
    unsigned char flags22;                     // +0x16
    unsigned char mapState;                    // +0x17: low 5 bits = map count
};

// The mapped vertices of one stream, for the lifetime of the scope object.
struct SVertexStream {
    IBuffer* buffer;                           // +0
    unsigned int offset;                       // +4
    unsigned char unknown8[6];
    unsigned short stride;                     // +14

    struct SMapPositions {
        explicit SMapPositions(SVertexStream& target)
            : stream(&target), data(static_cast<char*>(target.buffer->map(EBMA_READ_WRITE)) + target.offset)
        {
        }
        ~SMapPositions()
        {
            if (data)
                stream->buffer->unmap();
        }
        core::vector3d<float>& operator[](unsigned int index) const
        {
            return *reinterpret_cast<core::vector3d<float>*>(data + index * stream->stride);
        }

        SVertexStream* stream;
        char* data;
    };
};

// The stream records follow this 20-byte header, the position stream first.
class CVertexStreams {
public:
    SVertexStream& getPositionStream() { return *reinterpret_cast<SVertexStream*>(this + 1); }
    const SVertexStream* getPositionStream() const { return reinterpret_cast<const SVertexStream*>(this + 1); }

private:
    unsigned char unknown0[20];
};

struct CPrimitiveStream {
    IBuffer* indexBuffer;       // +0
    unsigned int indexOffset;   // +4
    unsigned char unknown8[4];
    unsigned int firstVertex;   // +12
};
}

namespace scene {
class CMeshBuffer : public IReferenceCounted {
public:
    video::CVertexStreams* vertexStreams;      // +8
};
}
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(T* pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T* operator->() const { return px; }

private:
    T* px;
};
}

namespace glitch {
inline void intrusive_ptr_add_ref(IReferenceCounted* object) { ++object->referenceCount; }
inline void intrusive_ptr_release(IReferenceCounted* object) { object->drop(); }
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

class IMeshSceneNode : public ISceneNode {
public:
    IMeshSceneNode();
    virtual void m0(); virtual void m1();
};

// The source geometry of a compiled batch segment.
struct SCompileInfo {
    const video::CVertexStreams* vertexStreams;   // +0
    const video::CPrimitiveStream* primitives;    // +4
};

class CBatchMesh : public IReferenceCounted {
public:
    struct SRange {
        int group;
        int index;
    };

    struct SReference {
        SRange* ranges;
    };

    // One batch segment (stride bytes apart in the pool).
    struct SSegment {
        SReference* reference;                 // +0
        int index;                             // +4
        unsigned char unknown8[4];
        core::aabbox3d<float>* bounds;         // +12
        unsigned int firstIndex;               // +16
        unsigned int endIndex;                 // +20
        unsigned char unknown24[8];
        bool active;                           // +32
        unsigned char unknown33[3];
        unsigned short firstVertex;            // +36
        unsigned short lastVertex;             // +38
        unsigned char unknown40[4];
        SSegmentExt* ext;                      // +44
    };

    struct SGroup {
        CMeshBuffer* meshBuffer;               // +0
        unsigned char unknown4[8];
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
    boost::intrusive_ptr<CMeshBuffer> getMeshBuffer(int group) const
    {
        return boost::intrusive_ptr<CMeshBuffer>(groups[group].meshBuffer);
    }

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
    boost::intrusive_ptr<CBatchMesh> m_segments;   // +0x12c
    unsigned char unknown130[0x15c - 0x130];
    core::dimension2d<unsigned int> gridSize;  // +0x15c
    unsigned char unknown164[0x180 - 0x164];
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

void* CustomAlloc(unsigned int size);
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
    _Bit_iter operator+(int count) const
    {
        _Bit_iter result = *this;
        result._M_advance(count);
        return result;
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
    int getPoolMaterialID();
};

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
// The active camera, through the application's scene manager.
class CameraNode {
public:
#define SLOTS8(n) virtual void c##n##0(); virtual void c##n##1(); virtual void c##n##2(); virtual void c##n##3(); \
    virtual void c##n##4(); virtual void c##n##5(); virtual void c##n##6(); virtual void c##n##7();
    SLOTS8(0) SLOTS8(1) SLOTS8(2) SLOTS8(3) SLOTS8(4)
    virtual const glitch::core::vector3d<float>& getPosition() const;   // slot 40
    virtual void slot41(); virtual void slot42(); virtual void slot43(); virtual void slot44();
    virtual void slot45(); virtual void slot46(); virtual void slot47();
    SLOTS8(6) SLOTS8(7)
    virtual void slot64(); virtual void slot65();
    virtual const glitch::core::vector3d<float>& getTarget() const;     // slot 66
    virtual void slot67(); virtual void slot68(); virtual void slot69(); virtual void slot70();
    virtual void slot71();
    virtual float getFarValue() const;                                  // slot 72
#undef SLOTS8
};

struct SceneManagerView {
    unsigned char unknown0[0xe4];
    CameraNode* activeCamera;                  // +0xe4
};

struct DeviceView {
    unsigned char unknown0[0x1c];
    SceneManagerView* sceneManager;            // +0x1c
};

class Application {
public:
    static Application* GetInstance();
    CameraNode* getActiveCamera() const { return device->sceneManager->activeCamera; }

private:
    unsigned char unknown0[0x179bc];
    DeviceView* device;                        // +0x179bc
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

// The vertices of one collision triangle or quad (0xFFFF for no fourth one), relative to
// the first vertex of its segment. The declared destructor makes the class non-POD, so
// copies move its 9 data bytes only.
struct SCollisionVertexIndex {
    SCollisionVertexIndex(unsigned short a, unsigned short b, unsigned short c, unsigned short d, bool up)
        : facesUp(up)
    {
        indices[0] = a;
        indices[1] = b;
        indices[2] = c;
        indices[3] = d;
    }
    ~SCollisionVertexIndex() {}
    unsigned short indices[4];                 // +0
    bool facesUp;                              // +8
};

typedef std::vector<SCollisionVertexIndex, GameAllocator<SCollisionVertexIndex> > CollisionVertexIndexVector;
typedef std::vector<int, GameAllocator<int> > TriangleVector;

// Stands in for the retail clone of CollisionVertexIndexVector::_M_insert_overflow_aux,
// GCC's IPA specialisation with one element at the end folded in.
void insertVertexIndexOverflow(CollisionVertexIndexVector* list, SCollisionVertexIndex* position,
                               const SCollisionVertexIndex& value);

namespace std {
template <>
inline void vector<SCollisionVertexIndex, GameAllocator<SCollisionVertexIndex> >::push_back(
    const SCollisionVertexIndex& value)
{
    if (_M_finish != _M_end_of_storage) {
        new (_M_finish) SCollisionVertexIndex(value);
        ++_M_finish;
    } else {
        insertVertexIndexOverflow(this, _M_finish, value);
    }
}

inline void* copyTrivial(const void* first, const void* last, void* result)
{
    const unsigned int bytes = (const char*)last - (const char*)first;
    return bytes ? (char*)memmove(result, first, bytes) + bytes : result;
}

// STLport's growth of a vector of trivial elements, by one element at the end.
template <>
inline void vector<int, GameAllocator<int> >::push_back(const int& value)
{
    if (_M_finish != _M_end_of_storage) {
        *_M_finish = value;
        ++_M_finish;
    } else {
        const unsigned int oldSize = size();
        const unsigned int length = oldSize + max(oldSize, 1u);
        int* newStart = static_cast<int*>(CustomAlloc(length * sizeof(int)));
        int* newFinish = static_cast<int*>(copyTrivial(_M_start, _M_finish, newStart));
        *newFinish = value;
        ++newFinish;
        CustomFree(_M_start, 0);
        _M_start = newStart;
        _M_finish = newFinish;
        _M_end_of_storage = newStart + length;
    }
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
    CollisionVertexIndexVector vertexIndices;  // +8
};

typedef std::vector<glitch::scene::CBatchMesh::SSegment*, GameAllocator<glitch::scene::CBatchMesh::SSegment*> >
    SegmentList;

// Stands in for the retail clone of SegmentList::resize(0, value), GCC's IPA
// specialisation with the size folded in; its body reproduces the clone's code
// (erase(begin(), end()) when not empty, otherwise an empty fill-insert at the end).
void resizeSegmentsToZero(SegmentList* list, glitch::scene::CBatchMesh::SSegment* const& value);

extern bool g_createCollisions;
extern std::queue<void*> gCollisionSegmentHandles;
extern std::queue<void*> g_removedCollisionSegmentHandles;

// Stands in for the retail clone of vector<bool>::push_back(bool) with the value folded
// to false.
void pushBackFalse(std::vector<bool>* bits);

void DestroyCollisionCallback(int unused, void* handle, void* user);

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
    static void CreateCollisionsList(const glitch::scene::SCompileInfo& info,
                                     glitch::scene::CBatchMesh::SSegment* segment, SSegmentExt* ext,
                                     const glitch::core::CMatrix4<float>& transform);
    static void CreateCollisions(const glitch::core::vector3d<float>& a, const glitch::core::vector3d<float>& b,
                                 const glitch::core::vector3d<float>& c, bool oneSided, void* data,
                                 BodyVector* bodies, const glitch::core::vector3d<float>& d, int triangle,
                                 bool sensor);

    SToProcess toProcess;                                           // +0x188
    SToDelete toDelete;                                             // +0x194
    std::vector<glitch::core::vector2d<int> > cellsToProcess;       // +0x1a0
    std::vector<glitch::core::vector2d<int> > cellsToDelete;        // +0x1ac
    glitch::core::vector3d<float> lastPosition;                     // +0x1b8
    std::vector<bool> visited;                                      // +0x1c4
    std::vector<SegmentList, GameAllocator<SegmentList> > cellSegments;   // +0x1d8
    std::vector<std::vector<std::pair<int, boost::intrusive_ptr<glitch::video::CMaterial> > > >
        materials;                                                  // +0x1e4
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

void insertVertexIndexOverflow(CollisionVertexIndexVector* list, SCollisionVertexIndex* position,
                               const SCollisionVertexIndex& value)
{
    const unsigned int oldSize = list->_M_finish - list->_M_start;
    const unsigned int length = oldSize + std::max(oldSize, 1u);
    SCollisionVertexIndex* newStart =
        static_cast<SCollisionVertexIndex*>(CustomAlloc(length * sizeof(SCollisionVertexIndex)));
    SCollisionVertexIndex* newFinish = newStart;
    const SCollisionVertexIndex* source = list->_M_start;
    for (int count = position - source; count > 0; --count) {
        new (newFinish) SCollisionVertexIndex(*source);
        ++source;
        ++newFinish;
    }
    new (newFinish) SCollisionVertexIndex(value);
    ++newFinish;
    for (SCollisionVertexIndex* p = list->_M_finish; p != list->_M_start;) {
        --p;
        p->~SCollisionVertexIndex();
    }
    CustomFree(list->_M_start, 0);
    list->_M_start = newStart;
    list->_M_finish = newFinish;
    list->_M_end_of_storage = newStart + length;
}

// Applies the two rows of a flat rotation and translation to a point.
inline void transformPoint(glitch::core::vector3d<float>& point, float xx, float xy, float moveX, float yx,
                           float yy, float moveY)
{
    const float x = point.X;
    const float y = point.Y;
    point.X = xx * x + xy * y + moveX;
    point.Y = yx * x + yy * y + moveY;
}

// Turns each billboard of the loaded cells about the vertical axis through its centre
// until it faces the camera direction. Billboards behind the camera or too far away, and
// those less than 0.01 rad off, stay as they are.
void CCustomBatchGridSceneNode::updateBillboards()
{
    typedef glitch::core::vector3d<float> vector3df;
    if (!Application::GetInstance()->getActiveCamera())
        return;
    if (cellSegments.size() == 0)
        return;

    boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh(m_segments);
    vector3df normal;
    float c;
    float s;
    const vector3df position = Application::GetInstance()->getActiveCamera()->getPosition();
    vector3df direction = Application::GetInstance()->getActiveCamera()->getTarget() - position;
    direction.Z = 0.0f;
    direction.normalize();
    const float farValue = Application::GetInstance()->getActiveCamera()->getFarValue();
    const float maxDistance = farValue * (farValue * 1.5f);

    for (unsigned int i = 0; i < cellSegments.size(); ++i) {
        for (unsigned int j = 0; j < cellSegments[i].size(); ++j) {
            glitch::scene::CBatchMesh::SSegment* segment = cellSegments[i][j];
            glitch::scene::CBatchMesh::SSegment* source =
                mesh->getSourceSegment(reinterpret_cast<void*>(segment->index));
            boost::intrusive_ptr<glitch::scene::CMeshBuffer> buffer =
                mesh->getMeshBuffer(source->reference->ranges[source->index].group);
            const vector3df center = segment->bounds->getCenter();
            const unsigned short first = segment->firstVertex;
            const unsigned short last = segment->lastVertex;

            const glitch::core::vector2d<float> offset(center.X - position.X, center.Y - position.Y);
            if (offset.getLengthSQ() >= maxDistance)
                continue;
            if (offset.X * direction.X + offset.Y * direction.Y < 0.0f)
                continue;

            glitch::video::SVertexStream::SMapPositions vertices(buffer->vertexStreams->getPositionStream());
            const vector3df a = vertices[first] - vertices[first + 1];
            const vector3df b = vertices[first + 2] - vertices[first + 1];
            normal = -b.crossProduct(a);
            normal.Z = 0.0f;
            normal.normalize();

            float angle = acosf(glitch::core::clamp(direction.dotProduct(normal), -1.0f, 1.0f));
            if (__builtin_fabsf(angle) < 0.01f)
                continue;
            if (-normal.Y * direction.X + normal.X * direction.Y + 0.0f * direction.Z < 0.0f)
                angle = -angle;

            c = cosf(angle);
            s = sinf(angle);
            const float minusS = -s;
            const float moveX = center.X - c * center.X + s * center.Y - 0.0f * center.Z;
            const float moveY = center.Y - s * center.X - c * center.Y - 0.0f * center.Z;
            for (int vertex = first; vertex < last; ++vertex)
                transformPoint(vertices[vertex], c, minusS, moveX, s, c, moveY);
        }
    }
}

// Keeps the index buffer of a primitive stream mapped for reading.
class MappedIndices {
public:
    explicit MappedIndices(const glitch::video::CPrimitiveStream& stream)
        : stream(stream),
          data(reinterpret_cast<const unsigned short*>(
              static_cast<const char*>(stream.indexBuffer->map(glitch::video::EBRMA_READ)) + stream.indexOffset))
    {
    }
    ~MappedIndices()
    {
        if (data)
            stream.indexBuffer->unmap();
    }
    const unsigned short& operator[](int index) const { return data[index]; }

private:
    const glitch::video::CPrimitiveStream& stream;
    const unsigned short* data;
};

// Keeps the position stream of a mesh mapped for reading.
class MappedPositions {
public:
    explicit MappedPositions(const glitch::video::CVertexStreams* streams)
        : streams(streams), stream(*streams->getPositionStream()),
          data(static_cast<const char*>(stream.buffer->map(glitch::video::EBRMA_READ)) + stream.offset)
    {
    }
    ~MappedPositions()
    {
        if (data)
            streams->getPositionStream()->buffer->unmap();
    }
    const glitch::core::vector3df& operator[](unsigned int index) const
    {
        return *reinterpret_cast<const glitch::core::vector3df*>(data + stream.stride * index);
    }

private:
    const glitch::video::CVertexStreams* streams;
    const glitch::video::SVertexStream& stream;
    const char* data;
};

// The angle in degrees between the sides a and b of a triangle, from its squared sides.
static inline __attribute__((always_inline)) float triangleAngle(float a, float b, float c)
{
    return acosf((a + b - c) / (2.0f * sqrtf(a) * sqrtf(b))) * (180.0f / 3.14159265f);
}

// Lists the collision triangles of a compiled segment. Small, thin and steep triangles are
// left out, and two coplanar triangles with a common side that form a convex quad become
// one quad.
void CCustomBatchGridSceneNode::CreateCollisionsList(const glitch::scene::SCompileInfo& info,
                                                     glitch::scene::CBatchMesh::SSegment* segment,
                                                     SSegmentExt* ext,
                                                     const glitch::core::CMatrix4<float>& transform)
{
    using glitch::core::vector3df;
    static int countcol = 0;

    const MappedIndices indices(*info.primitives);
    const MappedPositions positions(info.vertexStreams);
    const unsigned int firstVertex = info.primitives->firstVertex;
    const int count = segment->endIndex / 3 - segment->firstIndex / 3;

    vector3df normal;
    TriangleVector merged;
    for (int i = 0; i < count; ++i) {
        bool isMerged = false;
        for (unsigned int k = 0; k < merged.size(); ++k) {
            if (merged[k] == i) {
                isMerged = true;
                break;
            }
        }
        if (isMerged)
            continue;

        unsigned short ia = indices[i * 3];
        unsigned short ib = indices[i * 3 + 1];
        unsigned short ic = indices[i * 3 + 2];
        unsigned short id = 0xffff;
        vector3df a;
        vector3df b;
        vector3df c;
        vector3df d;
        transform.transformVect(a, positions[ia]);
        transform.transformVect(b, positions[ib]);
        transform.transformVect(c, positions[ic]);

        vector3df ab = b - a;
        vector3df ac = c - a;
        vector3df bc = c - b;
        normal = ab.crossProduct(ac);
        ab.Z = 0.0f;
        ac.Z = 0.0f;
        bc.Z = 0.0f;
        const float abSquare = ab.getLengthSQ();
        const float acSquare = ac.getLengthSQ();
        const float bcSquare = bc.getLengthSQ();
        if (abSquare < 2500.0f || acSquare < 2500.0f || bcSquare < 2500.0f)
            continue;
        if (!(normal.getLengthSQ() * 0.5f > 100000000.0f))
            continue;
        normal.normalize();

        if (i < count - 1) {
            const vector3df center((a.X + b.X + c.X) * (1.0f / 3.0f), (a.Y + b.Y + c.Y) * (1.0f / 3.0f),
                                   (a.Z + b.Z + c.Z) * (1.0f / 3.0f));
            for (int j = i + 1; id == 0xffff && j < count; ++j) {
                vector3df p;
                vector3df q;
                vector3df r;
                transform.transformVect(p, positions[indices[j * 3]]);
                transform.transformVect(q, positions[indices[j * 3 + 1]]);
                transform.transformVect(r, positions[indices[j * 3 + 2]]);

                // The corner of the other triangle that is not on the common side, when both
                // triangles are coplanar.
                unsigned short other = 0xffff;
                vector3df point;
                if ((c == r && a == p) || (c == p && a == r)) {
                    const float side = (q - center).normalize().dotProduct(normal);
                    if (side > -0.05f && side < 0.05f) {
                        other = indices[j * 3 + 1];
                        point = q;
                    }
                } else if ((a == p && b == q) || (a == q && b == p)) {
                    const float side = (r - center).normalize().dotProduct(normal);
                    if (side > -0.05f && side < 0.05f) {
                        other = indices[j * 3 + 2];
                        point = r;
                    }
                } else if ((b == q && c == r) || (b == r && c == q)) {
                    const float side = (p - center).normalize().dotProduct(normal);
                    if (side > -0.05f && side < 0.05f) {
                        other = indices[j * 3];
                        point = p;
                    }
                }
                if (other == 0xffff)
                    continue;

                // Barycentric coordinates of the corner: the quad is convex when exactly one
                // of them is negative.
                const float scale = 1.0f / (ab.X * ac.Y - ab.Y * ac.X);
                const float wa = ((point.X - b.X) * (b.Y - c.Y) - (b.X - c.X) * (point.Y - b.Y)) * scale;
                const float wb = ((point.X - c.X) * (c.Y - a.Y) - (c.X - a.X) * (point.Y - c.Y)) * scale;
                const float wc = ((point.X - a.X) * (a.Y - b.Y) - (a.X - b.X) * (point.Y - a.Y)) * scale;
                if (wa < -0.01f) {
                    if (wb < 0.01f || wc < 0.01f)
                        continue;
                    id = ic;
                    d = c;
                    ic = other;
                    c = point;
                } else if (wb < -0.01f) {
                    if (wa < 0.01f || wc < 0.01f)
                        continue;
                    id = other;
                    d = point;
                } else if (wc < -0.01f) {
                    if (wb < 0.01f || wa < 0.01f)
                        continue;
                    id = ic;
                    d = c;
                    ic = ib;
                    c = b;
                    ib = other;
                    b = point;
                }
                if (id != 0xffff)
                    merged.push_back(j);
            }
        }

        if (id != 0xffff) {
            vector3df sides[4];
            float lengths[4];
            sides[0] = b - a;
            sides[1] = c - b;
            sides[2] = d - c;
            sides[3] = a - d;
            lengths[0] = sides[0].getLength();
            lengths[1] = sides[1].getLength();
            lengths[2] = sides[2].getLength();
            lengths[3] = sides[3].getLength();
            bool isThin = false;
            for (int k = 0; k < 4; ++k) {
                const int next = (k + 1) % 4;
                const float angle =
                    acosf(sides[k].dotProduct(sides[next]) / (lengths[k] * lengths[next])) * (180.0f / 3.14159265f);
                if (angle <= 2.0f || angle >= 178.0f) {
                    isThin = true;
                    break;
                }
            }
            if (isThin)
                continue;
        } else {
            const float shortest = std::min(abSquare, std::min(acSquare, bcSquare));
            const float longest = std::max(abSquare, std::max(acSquare, bcSquare));
            float middle;
            if (abSquare > shortest && abSquare < longest)
                middle = abSquare;
            else if (bcSquare > shortest && bcSquare < longest)
                middle = bcSquare;
            else
                middle = acSquare;
            if (triangleAngle(middle, longest, shortest) <= 2.0f)
                continue;
            if (triangleAngle(shortest, middle, longest) >= 178.0f)
                continue;
        }

        ia -= firstVertex;
        ib -= firstVertex;
        ic -= firstVertex;
        if (id != 0xffff)
            id -= firstVertex;
        if (normal.Z <= -0.17364822f)
            ext->vertexIndices.push_back(SCollisionVertexIndex(ia, ib, ic, id, false));
        else if (normal.Z >= 0.17364822f)
            ext->vertexIndices.push_back(SCollisionVertexIndex(ia, ib, ic, id, true));
        else
            continue;
        ++countcol;
    }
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
