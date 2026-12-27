// Reconstructed from Miami retail assembly.
// CCustomSceneManager.cpp translation unit (retail
// sources/Game/GLitchExtensions/CCustomSceneManager.cpp), merged from the
// per-function research units. One class model serves the whole file:
// - glitch::scene::CSceneManager reaches io::IAttributeExchangingObject (a
//   nearly empty virtual primary base) and IReferenceCounted virtually. Its
//   virtual functions are declared in retail vtable order with their retail
//   signatures, because the weak CLowResCitySceneManager vtable is emitted
//   here and must equal retail slot for slot.
// - CCustomSceneManager adds the low-resolution city manager (+0x28c), the
//   ocean node (+0x294) and the ocean position (+0x298); IReferenceCounted
//   sits at +0x2a4. drawAll is its key function, so its vtable is emitted here.
// - CLowResCitySceneManager (704 bytes) has only the header-inline virtual
//   destructor, so its vtable, VTT and construction vtables are weak and
//   emitted with its constructor.
// - IReferenceCounted::onDelete is declared out of line here; its weak copy
//   and the IReferenceCounted vtable belong to another translation unit.
// Driver, camera and scene node slot names other than the consumed ones are placeholders.

extern "C" double sqrt(double value);

inline void* operator new(unsigned int, void* place) { return place; }

// Header statics shared by the game's translation units.
namespace glitch { namespace memory { enum E_MEMORY_HINT { EMH_DEFAULT }; } }
void* GlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint);
void GlitchFree(void* pointer);

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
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
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLength() const { return (T)sqrt((double)(X * X + Y * Y + Z * Z)); }
    T X;
    T Y;
    T Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// The vehicle state transition tables of gameloft::ai.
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

namespace boost {
template <bool Condition, class T> struct enable_if_c { typedef T type; };
template <class T> struct enable_if_c<false, T> {};
template <class Condition, class T> struct enable_if : public enable_if_c<Condition::value, T> {};
}

namespace glitch {
struct SEvent;

struct SReferenceCount {
    SReferenceCount() : referenceCount(1) {}
    int referenceCount;
};

class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
    void grab() { ++referenceCount; }
    bool drop() const;
};


namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
class IFileSystem;
class CAttributes {
public:
    void setAttribute(const char* name, int value);
    bool getBool(const char* name);
};
class IReadFile;
class IWriteFile;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes* out, SAttributeReadWriteOptions* options = 0) const {}
    virtual void deserializeAttributes(IAttributes* in, SAttributeReadWriteOptions* options = 0) {}
    virtual ~IAttributeExchangingObject() {}
};
}

namespace video {
struct SColorf {
    SColorf(float r, float g, float b, float a) : R(r), G(g), B(b), A(a) {}
    float R;
    float G;
    float B;
    float A;
};

class CGlobalMaterialParameterManager;

namespace detail {
namespace globalmaterialparametermanager { struct SEmptyBase; }

template <class T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <class Material, class Header>
class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T& value);
};
}

typedef detail::IMaterialParameters<CGlobalMaterialParameterManager,
                                    detail::globalmaterialparametermanager::SEmptyBase>
    GlobalMaterialParameters;

class IVideoDriver {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void setOption(unsigned int option, bool enabled);   // slot 32
    virtual void slot33(); virtual void slot34(); virtual void slot35(); virtual void slot36();
    virtual void slot37(); virtual void slot38(); virtual void slot39(); virtual void slot40();
    virtual void slot41(); virtual void slot42(); virtual void slot43(); virtual void slot44();
    virtual void slot45(); virtual void slot46(); virtual void slot47(); virtual void slot48();
    virtual void slot49(); virtual void slot50(); virtual void slot51(); virtual void slot52();
    virtual void slot53(); virtual void slot54(); virtual void slot55(); virtual void slot56();
    virtual void slot57(); virtual void slot58(); virtual void slot59(); virtual void slot60();
    virtual void slot61(); virtual void slot62();
    virtual void setDepthRange(float nearValue, float farValue); // slot 63
    bool getOption(unsigned int option) const { return (options & option) != 0; }
    void deleteAllDynamicLights();

    unsigned char unknown4[0x3c - 4];
    unsigned short maxLights;                                    // +0x3c
    unsigned char unknown3e[0x88 - 0x3e];
    unsigned int options;                                        // +0x88
    unsigned char unknown8c[0xe4 - 0x8c];
    GlobalMaterialParameters* globalParameters;                  // +0xe4
    unsigned char unknowne8[0x104 - 0xe8];
    int maxBatchSize;                                            // +0x104, name inferred
    unsigned char unknown108[0x12e - 0x108];
    unsigned short ambientLightId;                               // +0x12e
};
}
namespace gui { class ICursorControl; class IGUIEnvironment; }

namespace core {
template <class T>
inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template <class T>
inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }
template <class T>
inline const T clamp(const T& value, const T& low, const T& high) { return min_(max_(value, low), high); }

template <typename T>
struct dimension2d {
    dimension2d(T width, T height) : Width(width), Height(height) {}
    T Width;
    T Height;
};

template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {
public:
    T* allocate(unsigned int count) { return static_cast<T*>(GlitchAlloc(count * sizeof(T), Hint)); }
    void deallocate(T* pointer, unsigned int) { GlitchFree(pointer); }
};

template <class T> void heapsink(T* array, int element, int max)
{
    while ((element << 1) < max) {
        int j = element << 1;
        if (j + 1 < max && array[j] < array[j + 1])
            j = j + 1;
        if (array[element] < array[j]) {
            T t = array[j];
            array[j] = array[element];
            array[element] = t;
            element = j;
        } else {
            return;
        }
    }
}

template <class T> void heapsort(T* array, int size)
{
    T* virtualArray = array - 1;
    int virtualSize = size + 2;
    int i;
    for (i = (size - 1) / 2; i >= 0; --i)
        heapsink(virtualArray, i + 1, virtualSize - 1);
    for (i = size - 1; i >= 0; --i) {
        T t = array[0];
        array[0] = array[i];
        array[i] = t;
        heapsink(virtualArray, 1, i + 1);
    }
}
}
}

namespace std {
struct __true_type {};
struct __false_type {};
struct random_access_iterator_tag {};

template <class T>
class allocator {
public:
    T* allocate(unsigned int count, const void* hint);
    void deallocate(T* pointer, unsigned int count);
};

// Entries that own nothing are erased by moving the finish pointer.
template <class T> struct TrivialErase { typedef __true_type Type; };

template <class T> inline const T& max(const T& a, const T& b) { return a < b ? b : a; }
template <class T> inline void _Copy_Construct(T* p, const T& value) { new (p) T(value); }
template <class T> inline void __destroy_aux(T* p, const __false_type&) { p->~T(); }
template <class T> inline void _Destroy(T* p) { __destroy_aux(p, __false_type()); }
template <class T> inline void __destroy_range(T* first, T* last)
{
    for (; first != last; ++first)
        _Destroy(first);
}
template <class T> inline void _Destroy_Range(T* first, T* last) { __destroy_range(first, last); }
template <class T> inline void __destroy_backward(T* last, T* first)
{
    for (; last != first;)
        _Destroy(--last);
}
template <class T> inline void _Destroy_Backward(T* last, T* first) { __destroy_backward(last, first); }
template <class T> inline T* __copy(const T* first, const T* last, T* result)
{
    for (int n = last - first; n > 0; --n) {
        *result = *first;
        ++first;
        ++result;
    }
    return result;
}
template <class T> inline T* copy(const T* first, const T* last, T* result) { return __copy(first, last, result); }
template <class T> inline T* __copy_backward(const T* first, const T* last, T* result)
{
    for (int n = last - first; n > 0; --n)
        *--result = *--last;
    return result;
}
template <class T> inline T* copy_backward(const T* first, const T* last, T* result)
{
    return __copy_backward(first, last, result);
}
template <class T> inline T* __ucopy(const T* first, const T* last, T* result)
{
    for (int n = last - first; n > 0; --n) {
        _Copy_Construct(result, *first);
        ++first;
        ++result;
    }
    return result;
}
template <class T> inline T* __uninitialized_move(const T* first, const T* last, T* result)
{
    return __ucopy(first, last, result);
}
template <class T> inline void __ufill(T* first, T* last, const T& value)
{
    for (int n = last - first; n > 0; --n) {
        _Copy_Construct(first, value);
        ++first;
    }
}
template <class T, class Size> inline T* __uninitialized_fill_n(T* first, Size n, const T& value)
{
    T* last = first + n;
    __ufill(first, last, value);
    return last;
}
template <class T> inline void fill(T* first, T* last, const T& value)
{
    for (; first != last; ++first)
        *first = value;
}

template <class T, class Allocator = allocator<T> >
class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        _Destroy_Backward(finish, start);
        if (start)
            Allocator().deallocate(start, endOfStorage - start);
    }
    T* begin() { return start; }
    T* end() { return finish; }
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
    T& back() { return *(finish - 1); }
    void pop_back()
    {
        --finish;
        _Destroy(finish);
    }
    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            _Copy_Construct(finish, value);
            ++finish;
        } else {
            _M_insert_overflow(finish, value, __false_type(), 1, true);
        }
    }
    void clear() { erase(begin(), end()); }
    T* erase(T* first, T* last)
    {
        if (first == last)
            return first;
        return _M_erase(first, last, typename TrivialErase<T>::Type());
    }
    void resize(unsigned int count, const T& value)
    {
        if (count < size())
            erase(start + count, finish);
        else
            _M_fill_insert(finish, count - size(), value);
    }

private:
    T* _M_erase(T* first, T* last, const __true_type&)
    {
        finish = first;
        return first;
    }
    T* _M_erase(T* first, T* last, const __false_type&)
    {
        T* i = copy(last, finish, first);
        _Destroy_Range(i, finish);
        finish = i;
        return first;
    }
    void _M_clear_after_move()
    {
        _Destroy_Backward(finish, start);
        Allocator().deallocate(start, endOfStorage - start);
    }
    void _M_set(T* s, T* f, T* e)
    {
        start = s;
        finish = f;
        endOfStorage = e;
    }
    void _M_insert_overflow(T* position, const T& value, const __false_type& tag, unsigned int count, bool atEnd)
    {
        _M_insert_overflow_aux(position, value, tag, count, atEnd);
    }
    void _M_insert_overflow_aux(T* position, const T& value, const __false_type&, unsigned int count, bool atEnd)
    {
        const unsigned int oldSize = size();
        unsigned int length = oldSize + max(oldSize, count);
        T* newStart = Allocator().allocate(length);
        T* newFinish = newStart;
        newFinish = __uninitialized_move(start, position, newStart);
        if (count == 1) {
            _Copy_Construct(newFinish, value);
            ++newFinish;
        } else {
            newFinish = __uninitialized_fill_n(newFinish, count, value);
        }
        if (!atEnd)
            newFinish = __uninitialized_move(position, finish, newFinish);
        _M_clear_after_move();
        _M_set(newStart, newFinish, newStart + length);
    }
    bool _M_is_inside(const T& value) const { return &value >= start && &value < finish; }
    void _M_fill_insert_aux(T* position, unsigned int count, const T& value, const __false_type&)
    {
        if (_M_is_inside(value)) {
            T copy = value;
            _M_fill_insert_aux(position, count, copy, __false_type());
            return;
        }
        T* oldFinish = finish;
        const unsigned int after = oldFinish - position;
        if (after > count) {
            __uninitialized_move(oldFinish - count, oldFinish, oldFinish);
            finish += count;
            copy_backward(position, oldFinish - count, oldFinish);
            fill(position, position + count, value);
        } else {
            finish = __uninitialized_fill_n(finish, count - after, value);
            __uninitialized_move(position, oldFinish, finish);
            finish += after;
            fill(position, oldFinish, value);
        }
    }
    void _M_fill_insert(T* position, unsigned int count, const T& value)
    {
        if (count != 0) {
            if ((unsigned int)(endOfStorage - finish) >= count)
                _M_fill_insert_aux(position, count, value, __false_type());
            else
                _M_insert_overflow(position, value, __false_type(), count, false);
        }
    }

    T* start;
    T* finish;
    T* endOfStorage;
};
}

// STLport's bit iterators and vector<bool> storage.
namespace stlp_priv {
struct _Bit_reference {
    _Bit_reference(unsigned int* p, unsigned int mask) : _M_p(p), _M_mask(mask) {}
    operator bool() const { return (*_M_p & _M_mask) != 0; }
    _Bit_reference& operator=(bool value)
    {
        if (value)
            *_M_p |= _M_mask;
        else
            *_M_p &= ~_M_mask;
        return *this;
    }

    unsigned int* _M_p;
    unsigned int _M_mask;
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
    void _M_bump_down()
    {
        if (_M_offset-- == 0) {
            _M_offset = 31;
            --_M_p;
        }
    }
    void _M_advance(int count)
    {
        int offset = count + _M_offset;
        _M_p += offset / 32;
        offset = offset % 32;
        if (offset < 0) {
            _M_offset = (unsigned int)offset + 32;
            --_M_p;
        } else {
            _M_offset = (unsigned int)offset;
        }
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
    _Bit_iter& operator--()
    {
        _M_bump_down();
        return *this;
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

template <class BidirectionalIter>
inline BidirectionalIter copy_backward(BidirectionalIter first, BidirectionalIter last, BidirectionalIter result)
{
    for (int count = last - first; count > 0; --count)
        *--result = (bool)*--last;
    return result;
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
    void _M_deallocate()
    {
        if (_M_start._M_p)
            _M_end_of_storage.deallocate(_M_start._M_p, _M_end_of_storage._M_data - _M_start._M_p);
    }

    iterator _M_start;
    iterator _M_finish;
    _STLP_alloc_proxy<unsigned int*, std::allocator<unsigned int> > _M_end_of_storage;
};
}

namespace std {
template <class A>
class vector<bool, A> : public stlp_priv::_Bvector_base<A> {
public:
    typedef typename stlp_priv::_Bvector_base<A>::iterator iterator;
    vector() {}
    ~vector();
    iterator begin() { return this->_M_start; }
    iterator end() { return this->_M_finish; }
    unsigned int size() { return (unsigned int)(end() - begin()); }
    stlp_priv::_Bit_reference operator[](unsigned int index) { return *(begin() + (int)index); }

    void push_back(bool value)
    {
        if (this->_M_finish._M_p != this->_M_end_of_storage._M_data) {
            *this->_M_finish = value;
            ++this->_M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }
    iterator erase(iterator first, iterator last)
    {
        this->_M_finish = stlp_priv::copy(last, end(), first);
        return first;
    }
    // Only shrinking is used here. The growing arm leaves no code, but it decides the branch
    // estimate of the first test.
    void resize(unsigned int count, bool value = false)
    {
        if (count < size())
            erase(begin() + (int)count, end());
        else if (count > size())
            _M_fill_insert(end(), count - size(), value);
    }

private:
    void _M_fill_insert(iterator position, unsigned int count, bool value);
    void _M_insert_aux(iterator position, bool value)
    {
        if (this->_M_finish._M_p != this->_M_end_of_storage._M_data) {
            stlp_priv::copy_backward(position, this->_M_finish, this->_M_finish + 1);
            *position = value;
            ++this->_M_finish;
            return;
        }
        unsigned int length = size() ? 2 * size() : 32;
        unsigned int* storage = this->_M_bit_alloc(length);
        iterator it = stlp_priv::copy(begin(), position, iterator(storage, 0));
        *it++ = value;
        this->_M_finish = stlp_priv::copy(position, end(), it);
        this->_M_deallocate();
        this->_M_end_of_storage._M_data = storage + (length + 31) / 32;
        this->_M_start = iterator(storage, 0);
    }
};
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    template <class U>
    intrusive_ptr(const intrusive_ptr<U>& other) : px(other.get())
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
        if (px != 0)
            intrusive_ptr_release(px);
    }
    // Inferred: the order of the copy loop in retail's vector<SDefaultNodeEntry>::_M_erase.
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        T* added = other.px;
        if (added)
            intrusive_ptr_add_ref(added);
        T* old = px;
        px = added;
        if (old)
            intrusive_ptr_release(old);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* p = px;
        px = other.px;
        other.px = p;
    }
    T* operator->() const { return px; }
    T* get() const { return px; }
private:
    T* px;
};
}

namespace glitch {
template <class T> class ISharedMemoryBlockHeader {
public:
    mutable int referenceCount;  // +0
};
template <class T> inline void intrusive_ptr_add_ref(const ISharedMemoryBlockHeader<T>* block)
{
    ++block->referenceCount;
}
template <class T> inline void intrusive_ptr_release(const ISharedMemoryBlockHeader<T>* block)
{
    if (--block->referenceCount == 0) {
        T* object = const_cast<T*>(static_cast<const T*>(block));
        object->~T();
        ::operator delete(object);
    }
}

namespace video {
struct SRenderPass {
    int unknown0;
    unsigned int flags;          // +4
    unsigned char unknown8[40];
    bool dirty;                  // +48
};

struct STechnique {
    int unknown0;
    int unknown4;
    SRenderPass* passes;         // +8
};

struct CMaterialRenderer {
    unsigned char unknown0[24];
    STechnique* techniques;      // +24
};

class CMaterial : public ISharedMemoryBlockHeader<CMaterial> {
public:
    ~CMaterial();
    unsigned char getTechnique() const;
    unsigned int getHashCode() const;
    bool operator==(const CMaterial& other) const;
    bool operator<(const CMaterial& other) const;

    CMaterialRenderer* renderer; // +4
};

}

namespace scene {
class IMeshCache;
class CBatchSceneNode;
class ISegmentCompileCallback;
class ISplitSegmentChoiceCallback;
class ISceneUserDataSerializer;
class IMeshWriter;
enum E_SCENE_NODE_TYPE { ESNT_UNKNOWN };
enum E_SCENE_NODE_RENDER_PASS { ESNRP_NONE };
enum EMESH_WRITER_TYPE { EMWT_NONE };

struct SListHook {
    SListHook* next;
    SListHook* prev;
};
class ISceneNode;
struct SChildIterator {
    explicit SChildIterator(SListHook* hook) : node(hook) {}
    bool operator==(const SChildIterator& other) const { return node == other.node; }
    bool operator!=(const SChildIterator& other) const { return !(*this == other); }
    SChildIterator& operator++()
    {
        node = node->next;
        return *this;
    }
    ISceneNode* operator*() const;
    SListHook* node;
};
struct SChildList {
    SChildIterator begin() { return SChildIterator(header.next); }
    SChildIterator end() { return SChildIterator(&header); }
    int unknown0;
    SListHook header;                     // +4
};

// The child-list hook sits at +4, the node's own child list at +0xf0.
class ISceneNode : public virtual io::IAttributeExchangingObject, public SListHook {
public:
    virtual void slot4();  virtual void slot5(int value);  virtual void slot6();
    virtual void render(void* renderData);      // slot 7
    virtual int getBatchSize(void* renderData);  // slot 8, name inferred
     virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17();
    virtual void setVisible(bool visible);      // slot 18
    virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual void addChild(ISceneNode* child);   // slot 23
    virtual void slot24();
    virtual void removeAll();                   // slot 25
    virtual void refresh();                     // slot 26
    virtual void slot27(); virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual void slot31(); virtual void slot32();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);   // slot 33
    virtual void slot34(); virtual void slot35(); virtual void slot36(); virtual void slot37();
    virtual void slot38(); virtual void slot39(); virtual void slot40(); virtual void slot41();
    virtual void slot42(); virtual void slot43(); virtual void slot44(); virtual void slot45();
    virtual void slot46(); virtual void slot47(); virtual void slot48(); virtual void slot49();
    virtual void slot50(); virtual void slot51(); virtual void slot52();
    virtual void setSlot53(int value);          // slot 53

    ISceneNode* getSceneNodeFromUID(const char* uid);
    core::vector3d<float> getAbsolutePosition() const;
    bool isVisible() const { return (flags & 1) != 0; }

    unsigned char unknownc[0xf0 - 0xc];
    SChildList children;                        // +0xf0
    unsigned char unknownfc[0x11c - 0xfc];
    unsigned int flags;                         // +0x11c
};

inline ISceneNode* SChildIterator::operator*() const { return static_cast<ISceneNode*>(node); }

class CBatchSceneNode : public ISceneNode {
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual void slot54(); virtual void slot55(); virtual void slot56(); virtual void slot57();
    virtual void slot58(); virtual void slot59(); virtual void slot60(); virtual void slot61();
    virtual void slot62(); virtual void slot63(); virtual void slot64(); virtual void slot65();
    virtual void slot66(); virtual void slot67(); virtual void slot68(); virtual void slot69();
    virtual void slot70();
    virtual float getNearValue() const;         // slot 71
    virtual float getFarValue() const;          // slot 72
    virtual void slot73(); virtual void slot74(); virtual void slot75();
    virtual void setNearValue(float value);     // slot 76
    virtual void setFarValue(float value);      // slot 77
};

inline void intrusive_ptr_add_ref(ICameraSceneNode* node) { ++node->referenceCount; }
inline void intrusive_ptr_release(ICameraSceneNode* node) { node->drop(); }

class CBatchMesh : public IReferenceCounted {
public:
    CBatchMesh();
    virtual ~CBatchMesh();
    unsigned char unknown8[124 - 8];
};

typedef char CBatchMeshSize[sizeof(CBatchMesh) == 124 ? 1 : -1];

inline void intrusive_ptr_add_ref(CBatchMesh* mesh) { ++mesh->referenceCount; }
inline void intrusive_ptr_release(CBatchMesh* mesh) { mesh->drop(); }

class CSceneManager : public virtual io::IAttributeExchangingObject {
public:
    struct SUnsortedNodeEntry {
        SUnsortedNodeEntry() : node(0), renderData(0) {}
        ISceneNode* node;
        void* renderData;
    };
    struct SRenderDataSortNodeEntry {
        SRenderDataSortNodeEntry() : node(0), renderData(0) {}
        ISceneNode* node;
        void* renderData;
    };
    struct SDistanceNodeEntry {
        SDistanceNodeEntry() : node(0), renderData(0), distance(0) {}
        ISceneNode* node;
        void* renderData;
        double distance;
        bool operator<(const SDistanceNodeEntry& other) const { return distance < other.distance; }
    };
    struct SDefaultNodeEntry {
        SDefaultNodeEntry() : node(0), renderData(0), material(0), layer(0) {}
        ISceneNode* node;
        void* renderData;
        boost::intrusive_ptr<video::CMaterial> material;
        int layer;
        bool operator<(const SDefaultNodeEntry& other) const;
    };
    struct STransparentNodeEntry {
        STransparentNodeEntry() : node(0), renderData(0), material(0), layer(0), distance(0) {}
        ISceneNode* node;
        void* renderData;
        boost::intrusive_ptr<video::CMaterial> material;
        int layer;
        float distance;
        bool operator<(const STransparentNodeEntry& other) const;
    };
    // The entry being drawn and the one before it.
    struct SCurrentNode {
        SCurrentNode& operator=(const SCurrentNode& other)
        {
            node = other.node;
            renderData = other.renderData;
            unknown8 = other.unknown8;
            return *this;
        }
        ISceneNode* node;
        void* renderData;
        int unknown8;
    };
    typedef std::vector<SUnsortedNodeEntry, core::SAllocator<SUnsortedNodeEntry, memory::EMH_DEFAULT> >
        UnsortedNodeArray;
    typedef std::vector<SDistanceNodeEntry, core::SAllocator<SDistanceNodeEntry, memory::EMH_DEFAULT> >
        DistanceNodeArray;
    typedef std::vector<SRenderDataSortNodeEntry,
                        core::SAllocator<SRenderDataSortNodeEntry, memory::EMH_DEFAULT> >
        RenderDataSortNodeArray;
    typedef std::vector<STransparentNodeEntry, core::SAllocator<STransparentNodeEntry, memory::EMH_DEFAULT> >
        TransparentNodeArray;
    typedef std::vector<SDefaultNodeEntry, core::SAllocator<SDefaultNodeEntry, memory::EMH_DEFAULT> >
        DefaultNodeArray;
    typedef std::vector<ISceneNode*, core::SAllocator<ISceneNode*, memory::EMH_DEFAULT> > SceneNodeArray;

    CSceneManager(video::IVideoDriver* driver, const boost::intrusive_ptr<io::IFileSystem>& fileSystem,
                  gui::ICursorControl* cursorControl, IMeshCache* meshCache, gui::IGUIEnvironment* gui);
    virtual void serializeAttributes(io::IAttributes* out, io::SAttributeReadWriteOptions* options = 0) const;
    virtual void deserializeAttributes(io::IAttributes* in, io::SAttributeReadWriteOptions* options = 0);
    virtual ~CSceneManager();
    virtual ISceneNode* getSceneNodeFromId(int id, ISceneNode* start = 0);
    virtual ISceneNode* getSceneNodeFromUID(const char* uid, ISceneNode* start = 0);
    virtual ISceneNode* getSceneNodeFromName(const char* name, ISceneNode* start = 0);
    virtual ISceneNode* getSceneNodeFromType(E_SCENE_NODE_TYPE type, ISceneNode* start = 0);
    virtual void getSceneNodesFromType(E_SCENE_NODE_TYPE type, SceneNodeArray& outNodes, ISceneNode* start = 0);
    virtual unsigned int registerNodeForRendering(ISceneNode* node,
                                                  const boost::intrusive_ptr<video::CMaterial>& material,
                                                  void* renderData, E_SCENE_NODE_RENDER_PASS pass,
                                                  const core::vector3d<float>* position, int layer);
    virtual void registerSceneNodes(ISceneNode* root);
    virtual void registerSceneNodes(const SceneNodeArray& nodes);
    virtual void registerSceneNodesCompile(ISceneNode* root);
    virtual void registerSceneNodesCompile(const SceneNodeArray& nodes);
    virtual void drawAll(const SceneNodeArray& nodes);
    virtual void drawAll(ISceneNode* root);
    virtual void drawInit(video::IVideoDriver* driver);
    virtual void setupCamera();
    virtual void renderLists(video::IVideoDriver* driver);
    virtual void drawShadowReceivers();
    virtual void compile(const SceneNodeArray& nodes, CBatchSceneNode* batch, bool keep,
                         ISegmentCompileCallback* segmentCallback, ISplitSegmentChoiceCallback* splitCallback,
                         core::vector3d<float> segmentSize);
    virtual void compile(const SceneNodeArray& nodes, CBatchSceneNode* batch, bool keep,
                         ISegmentCompileCallback* segmentCallback, ISplitSegmentChoiceCallback* splitCallback,
                         unsigned int segmentCount);
    virtual void compile(ISceneNode* root, CBatchSceneNode* batch, bool keep,
                         ISegmentCompileCallback* segmentCallback, ISplitSegmentChoiceCallback* splitCallback,
                         core::vector3d<float> segmentSize);
    virtual void compile(ISceneNode* root, CBatchSceneNode* batch, bool keep,
                         ISegmentCompileCallback* segmentCallback, ISplitSegmentChoiceCallback* splitCallback,
                         unsigned int segmentCount);
    virtual void update(float time, bool force);
    virtual bool postEventFromUser(const SEvent& event);
    virtual void clear();
    virtual ISceneNode* addSceneNode(const char* type, ISceneNode* parent = 0);
    virtual CSceneManager* createNewSceneManager(bool cloneContent = false);
    virtual bool saveScene(const char* filename, ISceneUserDataSerializer* userDataSerializer = 0);
    virtual bool saveScene(io::IWriteFile* file, ISceneUserDataSerializer* userDataSerializer = 0);
    virtual bool loadScene(const char* filename, ISceneUserDataSerializer* userDataSerializer = 0);
    virtual bool loadScene(io::IReadFile* file, ISceneUserDataSerializer* userDataSerializer = 0);
    virtual IMeshWriter* createMeshWriter(EMESH_WRITER_TYPE type);

    void setActiveCamera(ICameraSceneNode* camera);
    void clearDeletionList();
    bool isCulled(const ISceneNode* node) const;

    void setNextNode(ISceneNode* node, void* renderData, int layer = 0)
    {
        previousNode = currentNode;
        currentNode.node = node;
        currentNode.renderData = renderData;
        currentNode.unknown8 = layer;
    }

    // Draws a list one entry late, so that each node sees its neighbours; an
    // empty entry closes the list and is removed again.
    template <class Entry>
    inline void renderList(int pass, std::vector<Entry, core::SAllocator<Entry, memory::EMH_DEFAULT> >& nodes,
                           bool clear, bool cull)
    {
        currentPass = pass;
        const unsigned int count = nodes.size();
        nodes.push_back(Entry());
        setNextNode(nodes[0].node, nodes[0].renderData);
        for (unsigned int i = 0; i < count;) {
            ++i;
            setNextNode(nodes[i].node, nodes[i].renderData);
            if (!cull || !previousNode.node || !isCulled(previousNode.node))
                previousNode.node->render(previousNode.renderData);
        }
        setNextNode(nodes.back().node, nodes.back().renderData);
        if (clear)
            nodes.resize(0, Entry());
        else
            nodes.pop_back();
    }

    // As renderList, but switches driver option 0x100 on for runs of nodes with the same material.
    // Not matched: GCC's clones for the two entry types are 760 bytes, retail's are 762 and 764.
    template <class Entry>
    void renderListAutoBatching(E_SCENE_NODE_RENDER_PASS pass,
                                std::vector<Entry, core::SAllocator<Entry, memory::EMH_DEFAULT> >& nodes,
                                bool clear, bool cull)
    {
        const unsigned int count = nodes.size();
        if (count == 0)
            return;
        currentPass = pass;
        nodes.push_back(Entry());
        setNextNode(nodes[0].node, nodes[0].renderData, nodes[0].layer);
        bool started = false;
        for (unsigned int i = 0; i < count;) {
            const bool batching = driver->getOption(0x100);
            ISceneNode* node = nodes[i].node;
            void* renderData = nodes[i].renderData;
            boost::intrusive_ptr<video::CMaterial> material = nodes[i].material;
            ++i;
            void* nextData = nodes[i].renderData;
            const bool last = i >= nodes.size();
            ISceneNode* nextNode = last ? 0 : nodes[i].node;
            boost::intrusive_ptr<video::CMaterial> nextMaterial(last ? 0 : nodes[i].material.get());
            bool same = false;
            bool single = false;
            if (node->getBatchSize(renderData) > driver->maxBatchSize)
                single = true;
            else if (nextNode && nextNode->getBatchSize(nextData) <= driver->maxBatchSize && material.get()
                     && nextMaterial.get()
                     && (material.get() == nextMaterial.get()
                         || material->getHashCode() == nextMaterial->getHashCode()))
                same = true;
            if (!batching && same)
                driver->setOption(0x100, true);
            else if (batching && (single || (!started && !same)))
                driver->setOption(0x100, false);
            started = same;
            setNextNode(nodes[i].node, nodes[i].renderData, nodes[i].layer);
            previousNode.node->render(previousNode.renderData);
        }
        setNextNode(nodes.back().node, nodes.back().renderData, nodes.back().layer);
        if (clear)
            nodes.resize(0, Entry());
        else
            nodes.pop_back();
    }

    ISceneNode* root;                                    // +4
    unsigned char unknown8[0x14 - 8];
    video::IVideoDriver* driver;                         // +0x14
    unsigned char unknown18[0x20 - 0x18];
    boost::intrusive_ptr<io::IFileSystem> fileSystem;    // +0x20
    gui::IGUIEnvironment* gui;                           // +0x24
    gui::ICursorControl* cursorControl;                  // +0x28
    unsigned char unknown2c[0x3c - 0x2c];
    UnsortedNodeArray unsortedNodes;                     // +0x3c
    DistanceNodeArray lightNodes;                        // +0x48
    unsigned char unknown54[0x60 - 0x54];
    RenderDataSortNodeArray sortedNodes;                 // +0x60
    unsigned char unknown6c[0x78 - 0x6c];
    DefaultNodeArray defaultNodes;                       // +0x78
    TransparentNodeArray transparentNodes;               // +0x84
    unsigned char unknown90[0x9c - 0x90];
    SCurrentNode previousNode;                           // +0x9c
    SCurrentNode currentNode;                            // +0xa8
    unsigned char unknownb4[0xe4 - 0xb4];
    ICameraSceneNode* activeCamera;                      // +0xe4
    core::vector3d<float> cameraPosition;                // +0xe8
    unsigned char unknownf4[0x104 - 0xf4];
    video::SColorf ambientLight;                         // +0x104
    union {
        unsigned char attributeStorage[0x170 - 0x114];   // +0x114, an io::CAttributes
        int attributeAlignment;
    };
    IMeshCache* meshCache;                               // +0x170
    int currentPass;                                     // +0x174
    unsigned char unknown178[0x250 - 0x178];
    bool registeringCity;                                // +0x250
    float time;                                          // +0x254
    unsigned char unknown258[0x289 - 0x258];
    bool unknown289;                                     // +0x289
    unsigned char unknown28a[2];
};
}
}

namespace glitch {
namespace core {
// Retail's bodies of these two are not reproduced. They are declared only and bind to retail's weak copies.
template <> void heapsort(scene::CSceneManager::SDefaultNodeEntry* array, int size);
template <> void heapsort(scene::CSceneManager::STransparentNodeEntry* array, int size);
}
}

namespace std {
// These entries are erased by retail's out-of-line _M_erase.
template <> struct TrivialErase<glitch::scene::CSceneManager::SDefaultNodeEntry> { typedef __false_type Type; };
template <> struct TrivialErase<glitch::scene::CSceneManager::STransparentNodeEntry> { typedef __false_type Type; };

// Retail's bodies of these five are not reproduced. They are declared only and bind to retail's weak copies.
template <> void vector<glitch::scene::CSceneManager::SDefaultNodeEntry,
                        glitch::core::SAllocator<glitch::scene::CSceneManager::SDefaultNodeEntry,
                                                 glitch::memory::EMH_DEFAULT> >::
    _M_insert_overflow_aux(glitch::scene::CSceneManager::SDefaultNodeEntry* position,
                           const glitch::scene::CSceneManager::SDefaultNodeEntry& value, const __false_type&,
                           unsigned int count, bool atEnd);
template <> void vector<glitch::scene::CSceneManager::SDefaultNodeEntry,
                        glitch::core::SAllocator<glitch::scene::CSceneManager::SDefaultNodeEntry,
                                                 glitch::memory::EMH_DEFAULT> >::
    _M_fill_insert_aux(glitch::scene::CSceneManager::SDefaultNodeEntry* position, unsigned int count,
                       const glitch::scene::CSceneManager::SDefaultNodeEntry& value, const __false_type&);
template <> void vector<glitch::scene::CSceneManager::STransparentNodeEntry,
                        glitch::core::SAllocator<glitch::scene::CSceneManager::STransparentNodeEntry,
                                                 glitch::memory::EMH_DEFAULT> >::
    _M_insert_overflow_aux(glitch::scene::CSceneManager::STransparentNodeEntry* position,
                           const glitch::scene::CSceneManager::STransparentNodeEntry& value, const __false_type&,
                           unsigned int count, bool atEnd);
template <> void vector<glitch::scene::CSceneManager::STransparentNodeEntry,
                        glitch::core::SAllocator<glitch::scene::CSceneManager::STransparentNodeEntry,
                                                 glitch::memory::EMH_DEFAULT> >::
    _M_fill_insert_aux(glitch::scene::CSceneManager::STransparentNodeEntry* position, unsigned int count,
                       const glitch::scene::CSceneManager::STransparentNodeEntry& value, const __false_type&);
template <> glitch::scene::CSceneManager::STransparentNodeEntry*
vector<glitch::scene::CSceneManager::STransparentNodeEntry,
       glitch::core::SAllocator<glitch::scene::CSceneManager::STransparentNodeEntry, glitch::memory::EMH_DEFAULT> >::
    _M_erase(glitch::scene::CSceneManager::STransparentNodeEntry* first, glitch::scene::CSceneManager::STransparentNodeEntry* last, const __false_type&);
// Declared only as well: retail calls its weak copy from ~CLowResCitySceneManager.
template <> vector<glitch::scene::CSceneManager::STransparentNodeEntry,
                   glitch::core::SAllocator<glitch::scene::CSceneManager::STransparentNodeEntry,
                                            glitch::memory::EMH_DEFAULT> >::~vector();
}

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

void* operator new(unsigned int size, int hint, int flags, const char* file, int line);

// This unit is built without per-object data sections, as in retail, so the default section name of
// each array is given here.
static const char customSceneManagerSource[] __attribute__((section(".rodata._ZL24customSceneManagerSource"))) =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CCustomSceneManager.cpp";
static const char drawnAttribute[] __attribute__((section(".rodata._ZL14drawnAttribute"))) = "drawn";
static const char zWriteAttribute[] __attribute__((section(".rodata._ZL15zWriteAttribute"))) =
    "Allow_ZWrite_On_Transparent";

class CCustomBatchGridSceneNode : public glitch::scene::CBatchSceneNode {
public:
    CCustomBatchGridSceneNode(const glitch::core::dimension2d<unsigned int>& cells, unsigned int levels,
                              int id, boost::intrusive_ptr<glitch::scene::CBatchMesh>& mesh);

    unsigned char storage[536 - 0x120 - 8];   // between ISceneNode and IReferenceCounted
};

typedef char CCustomBatchGridSceneNodeSize[sizeof(CCustomBatchGridSceneNode) == 536 ? 1 : -1];

extern bool gUseBatching;
extern bool gDrawWaterFar;
extern bool gDrawWaterNear;
extern bool gDisplayLowRes;
extern bool g_useLightings;

// Name the section that -fdata-sections would use: the rest of this file's data shares one block.
#define DATA_SECTION(symbol) __attribute__((section(".data." #symbol)))

// Frames between two registrations of the nodes while the camera does not move. Only the debug variable
// list in Application.cpp uses the second one; its role is inferred from the name.
int gRegisterSceneNodeResetDelay DATA_SECTION(gRegisterSceneNodeResetDelay) = 4;
int gRegisterLowResSceneNodeResetDelay DATA_SECTION(gRegisterLowResSceneNodeResetDelay) = 7;

// Depth range limits of the current frame, set from the camera's near, middle and far planes.
float g_nearZVal;
float g_midZVal;
float g_farZVal;

extern glitch::scene::ISceneNode* gOceanScene;

class CustomSkyBoxSceneNode : public glitch::scene::ISceneNode {
};

class GS3DStuff {
public:
    static CustomSkyBoxSceneNode* getSkyBox();
    static glitch::scene::ISceneNode* usedLightNode;
};

class CameraManager {
public:
    static CameraManager* getInstance();

    glitch::scene::ICameraSceneNode* camera;   // +0
};

class CLowResCitySceneManager;

class CCustomSceneManager : public glitch::scene::CSceneManager {
public:
    CCustomSceneManager(glitch::video::IVideoDriver* driver,
                        const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                        glitch::gui::ICursorControl* cursorControl, glitch::scene::IMeshCache* meshCache,
                        glitch::gui::IGUIEnvironment* gui);
    virtual void drawAll(glitch::scene::ISceneNode* root);
    // Header-inline: retail keeps update as a WEAK copy.
    virtual void update(float time, bool force) { glitch::scene::CSceneManager::update(time, force); }
    virtual ~CCustomSceneManager();

    CLowResCitySceneManager* getLowResCitySceneManager();
    void setLowResCity(glitch::scene::ISceneNode* city);
    void setOcean(glitch::scene::ISceneNode* scene);

    CLowResCitySceneManager* lowResCity;              // +0x28c
    bool needsRegistration;                           // +0x290
    int registrationDelay;                            // +0x294
    glitch::core::vector3d<float> lastCameraPosition; // +0x298
};

class CLowResCitySceneManager : public CCustomSceneManager {
public:
    CLowResCitySceneManager(glitch::video::IVideoDriver* driver,
                            const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                            glitch::gui::ICursorControl* cursorControl, glitch::scene::IMeshCache* meshCache,
                            glitch::gui::IGUIEnvironment* gui);
    // noinline: retail's deleting destructor calls the complete one.
    __attribute__((noinline)) virtual ~CLowResCitySceneManager() {}

    float getNearPlane();
    void setNearPlane(float nearPlane);
    void drawAllLowRes(glitch::scene::CSceneManager* source);
    void drawAllWater(glitch::scene::CSceneManager* source, int unused);

    int unknown2a4;                                   // +0x2a4
    TransparentNodeArray waterNodes;                  // +0x2a8
    float nearPlane;                                  // +0x2b4
};

typedef char CLowResCitySceneManagerSize[sizeof(CLowResCitySceneManager) == 0x2c0 ? 1 : -1];

// GetLowResFarPlane returns the far plane for the low-resolution city. It
// starts from the phone performance setting (+16). Below 60000 it rises
// linearly with the camera target's height: +0 at 1000 units, with the
// full gap to 60000 covered per 4000 units. The result never drops below
// the setting and is capped at 60000. The height comes from the player's
// vehicle (vtable slot 17) when there is one, otherwise from the player's
// entity base (+4). The retail tail duplication depends on core::clamp.
class PlayerBase {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16();
    virtual class Entity* getVehicle();
};

class Entity {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual glitch::core::vector3d<float> getPosition();
};

class Player : public PlayerBase, public Entity {
public:
    static Player* s_player;
};

struct PhonePerformance {
    unsigned char unknown0;
    bool keepOceanVisible;  // +1
    unsigned char unknown2[12 - 2];
    int cityFarPlane;       // +12
    int lowResFarPlane;   // +16
};

extern PhonePerformance gPhonePerf;

float GetLowResFarPlane()
{
    float farPlane = gPhonePerf.lowResFarPlane;
    if (farPlane < 60000.0f) {
        float height = 0.0f;
        Player* player = Player::s_player;
        if (player) {
            Entity* vehicle = player->getVehicle();
            Entity* entity = vehicle ? vehicle : player;
            glitch::core::vector3d<float> position = entity->getPosition();
            height = position.Z;
        }
        float scaled = farPlane + ((height - 1000.0f) / 4000.0f) * (60000.0f - farPlane);
        farPlane = glitch::core::clamp(scaled, farPlane, 60000.0f);
    }
    return farPlane;
}

float CLowResCitySceneManager::getNearPlane()
{
    return nearPlane;
}

void CLowResCitySceneManager::setNearPlane(float value)
{
    nearPlane = value;
}

// The destructor releases the low-resolution city manager: it clears the
// manager's root, then drops it through its virtual IReferenceCounted base.
CCustomSceneManager::~CCustomSceneManager()
{
    if (lowResCity) {
        lowResCity->root->removeAll();
        lowResCity->drop();
        lowResCity = 0;
    }
}

CCustomSceneManager::CCustomSceneManager(glitch::video::IVideoDriver* driver,
                                         const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                                         glitch::gui::ICursorControl* cursorControl,
                                         glitch::scene::IMeshCache* meshCache, glitch::gui::IGUIEnvironment* gui)
    : glitch::scene::CSceneManager(driver, fileSystem, cursorControl, meshCache, gui)
{
    lowResCity = 0;
    registrationDelay = 0;
}

CLowResCitySceneManager::CLowResCitySceneManager(glitch::video::IVideoDriver* driver,
                                                 const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                                                 glitch::gui::ICursorControl* cursorControl,
                                                 glitch::scene::IMeshCache* meshCache,
                                                 glitch::gui::IGUIEnvironment* gui)
    : CCustomSceneManager(driver, fileSystem, cursorControl, meshCache, gui), nearPlane(20000.0f)
{
}

// Lazily creates the 704-byte low-resolution city scene manager, sharing this
// manager's driver, file system, cursor control, mesh cache and GUI environment.
CLowResCitySceneManager* CCustomSceneManager::getLowResCitySceneManager()
{
    if (!lowResCity)
        lowResCity = new (customSceneManagerSource, 337, 1)
            CLowResCitySceneManager(driver, fileSystem, cursorControl, meshCache, gui);
    return lowResCity;
}

// setLowResCity creates the low-resolution city scene manager on first use and
// places the given city node in it. With gUseBatching set it builds a 48x48
// CCustomBatchGridSceneNode over a fresh CBatchMesh, adds the grid and the city
// node to the low-resolution root and compiles the city into the grid while
// registeringCity is cleared, then refreshes the city node.
void CCustomSceneManager::setLowResCity(glitch::scene::ISceneNode* city)
{
    if (lowResCity != 0)
        return;
    lowResCity = new (customSceneManagerSource, 306, 1)
        CLowResCitySceneManager(driver, fileSystem, cursorControl, meshCache, gui);
    if (gUseBatching) {
        boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh(
            new (0, 0, customSceneManagerSource, 310) glitch::scene::CBatchMesh());
        CCustomBatchGridSceneNode* grid = new (0, 0, customSceneManagerSource, 314)
            CCustomBatchGridSceneNode(glitch::core::dimension2d<unsigned int>(48, 48), 2, -1, mesh);
        lowResCity->root->addChild(grid);
        grid->drop();
        registeringCity = false;
        lowResCity->root->addChild(city);
        city->drop();
        lowResCity->compile(city, grid, false, 0, 0, glitch::core::vector3d<float>(0, 0, 0));
        registeringCity = true;
        city->refresh();
    } else {
        lowResCity->root->addChild(city);
    }
}

// setOcean adds the scene to the low-resolution root, then looks up the
// "ocean_lo-mesh" node in it (looked up twice, as in retail). On that node it
// clears pass flag 0x01000000 in the current technique of material 0, marking
// the pass dirty when the flag was set, calls node slot 53 with 140 and clears
// gDrawWaterFar. The __builtin_expect hint reproduces the retail block layout:
// the store of the dirty flag is inline.
void CCustomSceneManager::setOcean(glitch::scene::ISceneNode* scene)
{
    if (lowResCity == 0)
        return;
    lowResCity->root->addChild(scene);
    if (scene->getSceneNodeFromUID("ocean_lo-mesh") == 0)
        return;
    glitch::scene::ISceneNode* oceanNode = scene->getSceneNodeFromUID("ocean_lo-mesh");
    boost::intrusive_ptr<glitch::video::CMaterial> material = oceanNode->getMaterial(0);
    unsigned char technique = material->getTechnique();
    glitch::video::SRenderPass* pass = material->renderer->techniques[technique].passes;
    unsigned int flags = pass->flags;
    pass->flags = flags & ~0x01000000u;
    if (__builtin_expect((flags & 0x01000000u) != 0, 1))
        pass->dirty = true;
    oceanNode->setSlot53(140);
    gDrawWaterFar = false;
}

// drawAllLowRes draws the low-resolution city with the source manager's active
// camera. The camera is moved to this manager, its near plane becomes the old
// far plane and its far plane the low-resolution one; the default node list is
// sorted and drawn, then the camera's planes and owner are restored. Driver
// option 0x100 is switched off for the duration when it was on. The names of
// the camera slots, the option and the two flags are inferred from their use.
void CLowResCitySceneManager::drawAllLowRes(glitch::scene::CSceneManager* source)
{
    needsRegistration = true;
    registrationDelay = 0;
    unknown289 = false;
    if (!gDisplayLowRes)
        return;
    setNearPlane(GetLowResFarPlane());
    bool option = driver->getOption(0x100);
    if (option)
        driver->setOption(0x100, false);
    glitch::scene::ICameraSceneNode* camera = source->activeCamera;
    if (camera) {
        camera->grab();
        source->setActiveCamera(0);
        float nearValue = camera->getNearValue();
        float farValue = camera->getFarValue();
        camera->setNearValue(farValue);
        camera->setFarValue(nearPlane);
        camera->slot4();
        camera->render(0);
        setActiveCamera(camera);
        if (needsRegistration)
            registerSceneNodes(static_cast<glitch::scene::ISceneNode*>(0));
        if (defaultNodes.size() > 1)
            glitch::core::heapsort(&defaultNodes[0], defaultNodes.size());
        renderListAutoBatching(static_cast<glitch::scene::E_SCENE_NODE_RENDER_PASS>(4), defaultNodes, true, false);
        camera->setNearValue(nearValue);
        camera->setFarValue(farValue);
        camera->slot4();
        camera->render(0);
        source->setActiveCamera(camera);
        camera->drop();
    }
    if (option)
        driver->setOption(0x100, true);
}

// drawAllWater draws the ocean with the source manager's camera. It hides every
// child of this manager's root, remembering which were visible, shows the ocean,
// draws the default nodes and then one transparent entry per node, and restores
// the visibility. The third parameter is not used.
void CLowResCitySceneManager::drawAllWater(glitch::scene::CSceneManager* source, int)
{
    static std::vector<bool> visibility;
    visibility.resize(0);
    setNearPlane(GetLowResFarPlane());
    if (!gOceanScene)
        return;
    glitch::scene::ICameraSceneNode* camera = source->activeCamera;
    if (camera) {
        camera->getNearValue();
        camera->getFarValue();
        for (glitch::scene::SChildIterator it = root->children.begin(); it != root->children.end(); ++it) {
            visibility.push_back((*it)->isVisible());
            (*it)->setVisible(false);
        }
        gOceanScene->setVisible(true);
        if (needsRegistration)
            registerSceneNodes(static_cast<glitch::scene::ISceneNode*>(0));
        if (defaultNodes.size() > 1)
            glitch::core::heapsort(&defaultNodes[0], defaultNodes.size());
        renderListAutoBatching(static_cast<glitch::scene::E_SCENE_NODE_RENDER_PASS>(4), defaultNodes, true, false);
        if (transparentNodes.size() > 1)
            glitch::core::heapsort(&transparentNodes[0], transparentNodes.size());
        waterNodes.resize(0, STransparentNodeEntry());
        glitch::scene::ISceneNode* last = 0;
        for (unsigned int i = 0; i < transparentNodes.size(); ++i) {
            if (last != transparentNodes[i].node)
                waterNodes.push_back(transparentNodes[i]);
            last = transparentNodes[i].node;
        }
        renderListAutoBatching(static_cast<glitch::scene::E_SCENE_NODE_RENDER_PASS>(8), waterNodes, true, false);
        transparentNodes.resize(0, STransparentNodeEntry());
        unsigned int index = 0;
        for (glitch::scene::SChildIterator it = root->children.begin(); it != root->children.end(); ++it)
            (*it)->setVisible(visibility[index++]);
        if (!gPhonePerf.keepOceanVisible)
            gOceanScene->setVisible(false);
    }
    clearDeletionList();
}

// Sorts a draw list that holds more than the given number of entries. Inferred: retail's block order in
// drawAll needs the estimate of a helper that is inlined after the branches have been predicted.
template <class Entry>
inline void sortNodes(std::vector<Entry, glitch::core::SAllocator<Entry, glitch::memory::EMH_DEFAULT> >& nodes,
                      unsigned int sortedCount)
{
    if (nodes.size() > sortedCount)
        glitch::core::heapsort(&nodes[0], nodes.size());
}
extern template void sortNodes(glitch::scene::CSceneManager::DistanceNodeArray& nodes, unsigned int sortedCount);

// drawAll draws the frame: it re-registers the nodes when the camera has moved
// more than ten units, when the registration delay has run out or when a flag
// asks for it, then draws the unsorted nodes, lights, sky box, solid nodes, the
// low-resolution city with its water, the sorted nodes, the near water and the
// transparent nodes. The depth range is split between city and distance.
void CCustomSceneManager::drawAll(glitch::scene::ISceneNode* root)
{
    glitch::video::IVideoDriver* driver = this->driver;
    if (!driver)
        return;

    glitch::core::vector3d<float> position = activeCamera->getAbsolutePosition();
    bool moved = false;
    if ((position - lastCameraPosition).getLength() > 10.0f)
        moved = true;
    lastCameraPosition = position;
    needsRegistration = false;
    if (moved || registrationDelay++ >= gRegisterSceneNodeResetDelay || unknown289) {
        registrationDelay = 0;
        needsRegistration = true;
        unsortedNodes.clear();
        lightNodes.clear();
        defaultNodes.clear();
        transparentNodes.clear();
        sortedNodes.clear();
        unknown289 = false;
    }

    float nearPlane = CameraManager::getInstance()->camera->getNearValue();
    float middlePlane = gPhonePerf.cityFarPlane;
    float farPlane = GetLowResFarPlane();
    g_nearZVal = 0.0f;
    g_farZVal = 1.0f;
    g_midZVal = (middlePlane - nearPlane) / (farPlane - nearPlane);
    activeCamera->setFarValue(gPhonePerf.cityFarPlane);
    if (lowResCity && gOceanScene)
        gOceanScene->slot5(static_cast<int>(time));

    driver->setDepthRange(0.0f, 0.8f);
    glitch::io::CAttributes* attributes = reinterpret_cast<glitch::io::CAttributes*>(attributeStorage);
    attributes->setAttribute(drawnAttribute, 0);
    driver->setOption(0x80, attributes->getBool(zWriteAttribute));
    cameraPosition = glitch::core::vector3d<float>(0.0f, 0.0f, 0.0f);
    if (activeCamera) {
        activeCamera->slot4();
        cameraPosition = activeCamera->getAbsolutePosition();
    }
    if (needsRegistration)
        registerSceneNodes(root);

    renderList(0, unsortedNodes, false, false);
    driver->deleteAllDynamicLights();
    driver->globalParameters->setParameter(driver->ambientLightId, 0, ambientLight);

    lightNodes.clear();
    if (g_useLightings && GS3DStuff::usedLightNode) {
        registerNodeForRendering(GS3DStuff::usedLightNode, boost::intrusive_ptr<glitch::video::CMaterial>(0), 0,
                                 static_cast<glitch::scene::E_SCENE_NODE_RENDER_PASS>(1), 0, 0);
        sortNodes(lightNodes, 1);
        lightNodes.resize(glitch::core::min_(static_cast<unsigned int>(driver->maxLights), lightNodes.size()),
                          SDistanceNodeEntry());
        renderList(1, lightNodes, false, false);
    } else {
        const glitch::video::SColorf white(1.0f, 1.0f, 1.0f, 1.0f);
        driver->globalParameters->setParameter(driver->ambientLightId, 0, white);
    }

    if (GS3DStuff::getSkyBox())
        GS3DStuff::getSkyBox()->render(0);

    if (needsRegistration && defaultNodes.size() > 1)
        glitch::core::heapsort(&defaultNodes[0], defaultNodes.size());
    renderListAutoBatching(static_cast<glitch::scene::E_SCENE_NODE_RENDER_PASS>(4), defaultNodes, false, false);

    if (lowResCity) {
        bool saved = unknown289;
        CameraManager::getInstance()->camera->setNearValue(middlePlane);
        CameraManager::getInstance()->camera->setFarValue(farPlane);
        driver->setDepthRange(g_midZVal, 1.0f);
        CameraManager::getInstance()->camera->slot4();
        CameraManager::getInstance()->camera->render(0);
        setActiveCamera(CameraManager::getInstance()->camera);
        if (gDrawWaterFar)
            lowResCity->drawAllWater(this, 0);
        CameraManager::getInstance()->camera->setNearValue(nearPlane);
        CameraManager::getInstance()->camera->setFarValue(middlePlane);
        CameraManager::getInstance()->camera->slot4();
        CameraManager::getInstance()->camera->render(0);
        driver->setDepthRange(g_midZVal, 1.0f);
        lowResCity->drawAllLowRes(this);
        unknown289 = saved;
        activeCamera->slot4();
    }
    driver->setDepthRange(0.0f, g_midZVal);

    renderList(6, sortedNodes, false, false);

    if (lowResCity) {
        CameraManager::getInstance()->camera->setNearValue(nearPlane);
        CameraManager::getInstance()->camera->setFarValue(middlePlane);
        driver->setDepthRange(0.0f, g_midZVal);
        CameraManager::getInstance()->camera->slot4();
        CameraManager::getInstance()->camera->render(0);
        if (gDrawWaterNear)
            lowResCity->drawAllWater(this, 0);
    }

    if (needsRegistration && transparentNodes.size() > 1)
        glitch::core::heapsort(&transparentNodes[0], transparentNodes.size());
    renderListAutoBatching(static_cast<glitch::scene::E_SCENE_NODE_RENDER_PASS>(8), transparentNodes, false, false);
    CameraManager::getInstance()->camera->setNearValue(nearPlane);
    CameraManager::getInstance()->camera->setFarValue(middlePlane);
    driver->setDepthRange(0.0f, g_midZVal);
    CameraManager::getInstance()->camera->slot4();
    CameraManager::getInstance()->camera->render(0);
    clearDeletionList();
    currentPass = 9;
    driver->setDepthRange(0.0f, g_midZVal);
}
