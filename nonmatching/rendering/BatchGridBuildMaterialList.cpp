// Research candidate for CCustomBatchGridSceneNode::buildMaterialList (0x2d4414). See
// BatchGridBuildMaterialList.md. This is the whole source of unit tu-batch-grid with the
// candidate added, because it needs fuller mesh, material and container types.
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
extern "C" int strcmp(const char* a, const char* b);
inline void* operator new(__SIZE_TYPE__, void* place) { return place; }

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

template <class T>
class ISharedMemoryBlockHeader {
public:
    int referenceCount;
};
}

namespace boost {
template <class Condition, class T> struct enable_if { typedef T type; };

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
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
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* temp = px;
        px = other.px;
        other.px = temp;
    }
    T* operator->() const { return px; }
    T* get() const { return px; }
    typedef T* intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }

private:
    T* px;
};
}

namespace glitch {
inline void intrusive_ptr_add_ref(IReferenceCounted* object) { ++object->referenceCount; }
inline void intrusive_ptr_release(IReferenceCounted* object) { object->drop(); }

namespace video {
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index) const;
};

// A texture name: STLport's short string, whose end-of-storage pointer marks the static
// buffer. Its instantiation is external, as in STLport, so GCC inlines c_str() late.
template <class Char>
struct STextureName {
    const Char* c_str() const { return endOfStorage != buffer + 16 ? start : buffer; }
    union {
        Char* start;
        Char buffer[16];
    };
    Char* finish;
    Char* endOfStorage;
};
extern template struct STextureName<char>;

class ITexture : public IReferenceCounted {
public:
    unsigned char unknown8[4];
    STextureName<char> name;                         // +12
};

namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {};

template <class Material, class Header>
class IMaterialParameters : public Header {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    getParameter(unsigned short id, unsigned int index, T& value) const;
};
}

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    CMaterialRenderer* renderer;               // +4
};

inline void intrusive_ptr_add_ref(CMaterial* material) { ++material->referenceCount; }
void intrusive_ptr_release(CMaterial* material);
}
}

namespace boost {
// The material handle's destructor is the out-of-line retail copy.
template <> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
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

class IMesh : public IReferenceCounted {
public:
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);   // slot 6
};

class CBatchMesh : public IMesh {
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
        unsigned char unknown16[16];
        bool active;                           // +32
        unsigned char unknown33[11];
        SSegmentExt* ext;                      // +44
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

void CustomFree(void* pointer, int flags);

namespace std {
struct random_access_iterator_tag {};

template <typename T>
class allocator {
public:
    T* allocate(unsigned int count, const void* hint);
    T* allocate(unsigned int count, unsigned int& allocated);
};

template <class T>
inline const T& max(const T& a, const T& b)
{
    return a < b ? b : a;
}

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

    T* begin() const { return _M_start; }
    T* end() const { return _M_finish; }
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
    void _M_clear_after_move();
    T* _M_allocate(unsigned int count, unsigned int& allocated) { return this->allocate(count, allocated); }
    void _M_set(T* start, T* finish, T* end)
    {
        _M_start = start;
        _M_finish = finish;
        _M_end_of_storage = end;
    }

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

template <class T1, class T2>
struct pair {
    pair(const T1& a, const T2& b) : first(a), second(b) {}
    pair(const pair& other) : first(other.first), second(other.second) {}
    T1 first;
    T2 second;
};

template <class T> struct less {
    bool operator()(const T& a, const T& b) const { return a < b; }
};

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

namespace stlp_priv {
struct _Rb_tree_node_base {
    bool _M_color;
    _Rb_tree_node_base* _M_parent;
    _Rb_tree_node_base* _M_left;
    _Rb_tree_node_base* _M_right;
};

template <class Value>
struct _Rb_tree_node : public _Rb_tree_node_base {
    Value _M_value_field;
};

template <class Pair> struct _Select1st {};
template <class Value> struct _MapTraitsT {};

template <class Key, class Compare, class Value, class KeyOfValue, class Traits, class Alloc>
class _Rb_tree {
public:
    typedef _Rb_tree_node_base* _Base_ptr;
    _Rb_tree()
    {
        _M_header._M_parent = 0;
        _M_header._M_color = false;
        _M_header._M_left = &_M_header;
        _M_header._M_right = &_M_header;
        _M_node_count = 0;
    }
    ~_Rb_tree() { clear(); }
    void clear()
    {
        if (_M_node_count != 0) {
            _M_erase(_M_header._M_parent);
            _M_header._M_left = &_M_header;
            _M_header._M_parent = 0;
            _M_header._M_right = &_M_header;
            _M_node_count = 0;
        }
    }
    static const Key& _S_key(_Base_ptr node)
    {
        return static_cast<_Rb_tree_node<Value>*>(node)->_M_value_field.first;
    }
    _Base_ptr _M_find(const Key& key)
    {
        _Base_ptr result = &_M_header;
        _Base_ptr node = _M_header._M_parent;
        while (node != 0) {
            if (!_M_key_compare(_S_key(node), key)) {
                result = node;
                node = node->_M_left;
            } else {
                node = node->_M_right;
            }
        }
        if (result != &_M_header) {
            if (_M_key_compare(key, _S_key(result)))
                result = &_M_header;
        }
        return result;
    }
    void _M_erase(_Base_ptr node);

    _Rb_tree_node_base _M_header;
    unsigned int _M_node_count;
    Compare _M_key_compare;
};
}

namespace std {
template <class Key, class T, class Compare = less<Key>, class Alloc = allocator<pair<const Key, T> > >
class map {
public:
    typedef pair<const Key, T> value_type;
    struct iterator {
        explicit iterator(stlp_priv::_Rb_tree_node_base* node) : _M_node(node) {}
        bool operator==(const iterator& other) const { return _M_node == other._M_node; }
        stlp_priv::_Rb_tree_node_base* _M_node;
    };
    iterator find(const Key& key) { return iterator(_M_t._M_find(key)); }
    iterator end() { return iterator(&_M_t._M_header); }
    template <class K> T& operator[](const K& key);

private:
    stlp_priv::_Rb_tree<Key, Compare, value_type, stlp_priv::_Select1st<value_type>,
                        stlp_priv::_MapTraitsT<value_type>, Alloc> _M_t;
};
}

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

class b2Body;
struct b2ShapeDef;

struct b2BodyDef {
    unsigned char unknown0[44];
};

typedef std::vector<b2Body*, GameAllocator<b2Body*> > BodyVector;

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
typedef boost::intrusive_ptr<glitch::video::CMaterial> MaterialPtr;
typedef std::pair<int, MaterialPtr> MaterialEntry;
typedef std::vector<MaterialEntry> MaterialList;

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
    void buildMaterialList();

    SToProcess toProcess;                                           // +0x188
    SToDelete toDelete;                                             // +0x194
    std::vector<glitch::core::vector2d<int> > cellsToProcess;       // +0x1a0
    std::vector<glitch::core::vector2d<int> > cellsToDelete;        // +0x1ac
    glitch::core::vector3d<float> lastPosition;                     // +0x1b8
    std::vector<bool> visited;                                      // +0x1c4
    std::vector<SegmentList, GameAllocator<SegmentList> > cellSegments;   // +0x1d8
    std::vector<MaterialList> materials;                            // +0x1e4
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
template <>
void vector<MaterialList>::push_back(const MaterialList& value);
template <>
vector<MaterialEntry>::~vector();
template <>
MaterialEntry* allocator<MaterialEntry>::allocate(unsigned int count, unsigned int& allocated);

// The reallocating append. Declaring the instantiation external keeps GCC from folding
// it into push_back early, as if it had other callers.
template <class T>
inline void insertOverflow(vector<T>& list, T* position, const T& value, unsigned int count)
{
    const unsigned int size = list.size();
    unsigned int length = size + max(size, count);
    T* start = static_cast<allocator<T>&>(
                   reinterpret_cast<stlp_priv::_STLP_alloc_proxy<T*, allocator<T> >&>(list._M_end_of_storage))
                   .allocate(length, length);
    T* finish = start;
    T* from = list._M_start;
    for (int left = position - from; left > 0; --left) {
        new (finish) T(*from);
        ++from;
        ++finish;
    }
    new (finish) T(value);
    ++finish;
    list._M_clear_after_move();
    list._M_set(start, finish, start + length);
}
extern template void insertOverflow(vector<MaterialEntry>& list, MaterialEntry* position,
                                    const MaterialEntry& value, unsigned int count);

template <>
inline void vector<MaterialEntry>::_M_insert_overflow_aux(MaterialEntry* position, const MaterialEntry& value,
                                                          const __false_type&, unsigned int count, bool atEnd)
{
    insertOverflow(*this, position, value, count);
}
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

// The begin and end of a cell's segment list.
struct SSegmentRange {
    explicit SSegmentRange(const SegmentList& list) : first(list.begin()), last(list.end()) {}
    glitch::scene::CBatchMesh::SSegment** first;
    glitch::scene::CBatchMesh::SSegment** last;
};

// Lists the materials of each cell by material index, once per cell; materials whose
// first texture is the atlas are left out.
void CCustomBatchGridSceneNode::buildMaterialList()
{
    boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh(m_segments);
    for (unsigned int y = 0; y < gridSize.Height; ++y) {
        for (unsigned int x = 0; x < gridSize.Width; ++x) {
            MaterialList list;
            materials.push_back(list);
            std::map<int, MaterialPtr> found;
            const SegmentList& cell = static_cast<SegmentList*>(gridCells)[x * gridSize.Height + y];
            const SSegmentRange range(cell);
            for (glitch::scene::CBatchMesh::SSegment** it = range.first; it != range.last; ++it) {
                glitch::scene::CBatchMesh::SSegment* segment =
                    mesh->getSourceSegment(reinterpret_cast<void*>((*it)->index));
                int index = segment->reference->ranges[segment->index].group;
                if (found.find(index) == found.end()) {
                    MaterialPtr material = mesh->getMaterial(index);
                    if (material.get()) {
                        if (material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0) != 0xffff) {
                            boost::intrusive_ptr<glitch::video::ITexture> texture;
                            material->getParameter(
                                material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0), 0, texture);
                            if (texture) {
                                if (strcmp(texture->name.c_str(), "atlas") != 0) {
                                    materials[materials.size() - 1].push_back(MaterialEntry(index, material));
                                    found[index] = material;
                                }
                            }
                        }
                    }
                }
            }
        }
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
