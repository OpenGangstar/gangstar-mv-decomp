// Reconstructed from Miami retail assembly.
// Translation unit Game/GLitchExtensions/CustomSkyBoxSceneNode.cpp
// (CustomSkyBoxSceneNode.cpp#5680), in retail address order.
//
// glitch::scene::ISceneNode derives virtually from
// IAttributeExchangingObject, which derives virtually from
// IReferenceCounted, so the destructors are VTT-driven. Only consumed
// members are declared; member names are inferred from use, virtual names
// come from retail's vtables. The undefined getID override is the class's key function here,
// so this file does not emit _ZTV21CustomSkyBoxSceneNode (retail emits it
// in this file). The retail-WEAK getType, which only the vtable
// references, is kept_weak (emitted with the used attribute). render calls
// MyBillboard's inline setPositionHack out of line in retail, hence its
// noinline attribute.

namespace std {
template <typename C> struct char_traits;
template <typename C, typename T, typename A> class basic_string;
}
namespace std { class __node_alloc { public: static void _M_deallocate(void* p, unsigned int n); }; }
void operator delete(void* pointer);
extern "C" float atan2f(float y, float x);
extern "C" double sin(double value);
extern "C" double cos(double value);
extern "C" void* memcpy(void* destination, const void* source, unsigned int size);
extern "C" void* memset(void* destination, int value, unsigned int size);
extern "C" void* memmove(void* destination, const void* source, unsigned int size);
extern "C" unsigned int strlen(const char* string) __attribute__((pure));
void* CustomAlloc(unsigned int size, const char* file, int line, int category);

inline void* operator new(unsigned int, void* place)
{
    return place;
}

inline void* operator new(unsigned int size, const char* file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

// Stand-in for the local clone GCC made of the STLport string block allocation for the
// default size (retail 0x2de8ec): the size check is folded away and nothing is left.
void allocateDefaultStringBlock(void* string);

template <typename T>
struct StlAllocator {
    static void deallocate(T* pointer, unsigned int count)
    {
        const unsigned int bytes = count * sizeof(T);
        if (bytes > 128)
            ::operator delete(pointer);
        else
            std::__node_alloc::_M_deallocate(pointer, bytes);
    }
    static void release(T* pointer, unsigned int count)
    {
        if (pointer != 0)
            deallocate(pointer, count);
    }
};

// STLport keeps the end-of-storage pointer in a proxy derived from the allocator.
struct CharAllocator {
    CharAllocator() {}
};

struct CharAllocatorProxy : public CharAllocator {
    explicit CharAllocatorProxy(char* pointer) : CharAllocator(), data(pointer) {}
    char* data;
};

struct ShortString {
    ShortString() : finish(staticBuffer), endOfStorage(staticBuffer + 16)
    {
        allocateDefaultStringBlock(this);
        *finish = 0;
    }
    ~ShortString()
    {
        if (endOfStorage.data != staticBuffer + 16 && start)
            StlAllocator<char>::deallocate(start, endOfStorage.data - start);
    }
    union {
        char* start;
        char staticBuffer[16];
    };
    char* finish;
    CharAllocatorProxy endOfStorage;
};

namespace std {
template <class T> class allocator;

template <>
class basic_string<char, char_traits<char>, allocator<char> > : public ShortString {
public:
    basic_string& operator=(const char* text)
    {
        _M_assign(text, text + strlen(text));
        return *this;
    }
    void _M_assign(const char* first, const char* last);
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

template <typename C, typename T, typename A>
bool operator==(const basic_string<C, T, A>& left, const C* right);
}

namespace glitch {
// onDelete is inline in the engine headers; retail keeps its WEAK copy
// (and the IReferenceCounted vtable and destructors) in another TU. It is
// declared out of line here so this file does not emit them.
struct SReferenceCount {
    SReferenceCount() : referenceCount(1) {}
    mutable int referenceCount;
};

class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
    void drop() const;
};

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    IAttributeExchangingObject() {}
    virtual void serializeAttributes(IAttributes*, SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(IAttributes*, SAttributeReadWriteOptions*);
    virtual ~IAttributeExchangingObject() {}
};
}

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <typename T, memory::E_MEMORY_HINT Hint>
class SAllocator;

template <typename T>
class CMatrix4 {
public:
    CMatrix4(const CMatrix4& other);
    T M[16];
    bool definitelyIdentity;
};

template <typename T>
struct vector2d {
    vector2d(const vector2d<T>& other) : X(other.X), Y(other.Y) {}
    T X;
    T Y;
};

template <typename T>
struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d<T>& set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
        return *this;
    }
    vector3d<T>& normalize();
    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    // Sets the rotation from Euler angles in radians.
    void set(float x, float y, float z)
    {
        double angle = x * 0.5;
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

        X = static_cast<float>(sr * cpcy - cr * spsy);
        Y = static_cast<float>(cr * spcy + sr * cpsy);
        Z = static_cast<float>(cr * cpsy - sr * spcy);
        W = static_cast<float>(cr * cpcy + sr * spsy);
        normalize();
    }
    quaternion& normalize();

    float X, Y, Z, W;
};

template <typename T>
struct dimension2d {
    dimension2d(T width, T height) : Width(width), Height(height) {}
    T Width;
    T Height;
};

template <typename T>
struct aabbox3d {
    aabbox3d() : MinEdge(-1, -1, -1), MaxEdge(1, 1, 1) {}
    void reset(T x, T y, T z)
    {
        MaxEdge.set(x, y, z);
        MinEdge = MaxEdge;
    }
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}

namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Header tables. Their initialisers and vHalf's make up the static initializer.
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
template <class T> class intrusive_ptr;

template <bool B, class T = void>
struct enable_if_c {
    typedef T type;
};
template <class T>
struct enable_if_c<false, T> {};
template <class Condition, class T = void>
struct enable_if : public enable_if_c<Condition::value, T> {};
}

namespace glitch {
template <class T> class ISharedMemoryBlockHeader;

namespace video {
struct SColor {
    SColor() {}
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char a)
        : c0(red), c1(green), c2(blue), alpha(a) {}
    unsigned char c0;
    unsigned char c1;
    unsigned char c2;
    unsigned char alpha;
};

enum E_SHADER_PARAMETER_TYPE {
    ESPT_TEXTURE = 2,
    ESPT_COLOR_5 = 5,
    ESPT_COLOR_6 = 6,
    ESPT_FLOAT_10 = 10
};

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index) const;
};

namespace detail {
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

class CMaterial
    : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    CMaterialRenderer* getMaterialRenderer() const { return renderer; }

    int referenceCount;               // +0
    CMaterialRenderer* renderer;      // +4
};

enum E_TEXTURE_CLAMP { ETC_REPEAT = 0 };

class ITexture : public IReferenceCounted {
public:
    // Sets the three wrap modes; each change marks its own dirty bit. The third test reads the
    // second field, as in the engine's own copy of this function (retail 0x4cc0f0).
    // The updates in two steps and the mask on the value are inferred: they leave no code, but
    // retail's register choice in setTex needs a function that is too large to be inlined
    // before the branches are estimated.
    void setWrap(E_TEXTURE_CLAMP wrap)
    {
        if (((samplerState >> 18) & 7) != static_cast<unsigned int>(wrap)) {
            samplerState &= ~(7u << 18);
            samplerState |= (wrap & 7) << 18;
            dirty |= 0x10;
        }
        if (((samplerState >> 21) & 7) != static_cast<unsigned int>(wrap)) {
            samplerState &= ~(7u << 21);
            samplerState |= (wrap & 7) << 21;
            dirty |= 0x20;
        }
        if (((samplerState >> 21) & 7) != static_cast<unsigned int>(wrap)) {
            samplerState &= ~(7u << 24);
            samplerState |= (wrap & 7) << 24;
            dirty |= 0x40;
        }
    }

    unsigned char unknown8[0x3c - 8];
    unsigned int samplerState;        // +0x3c
    unsigned int unknown40;
    unsigned short dirty;             // +0x44
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char* name, const char* path);
};

enum E_MATERIAL_TYPE { EMT_TYPE_8 = 8 };
enum E_VERTEX_ATTRIBUTE { EVA_TEXCOORD0 = 0, EVA_POSITION = 1, EVA_COLOR0 = 18 };
enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 4, EBMA_WRITE_DISCARD = 5 };
enum E_BUFFER_USAGE { EBU_TYPE_4 = 4 };

class IBuffer : public IReferenceCounted {
public:
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void update(int mode);   // slot 6
    virtual void slot7(); virtual void slot8();
    virtual void commitMapped();   // slot 9

    void* map(E_BUFFER_MAP_ACCESS access);
    void reset(unsigned int size, void* data, bool own);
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

    bool isShadowed() const { return (flags22 & 2) != 0; }
    bool isDirty() const { return (flags22 & 8) != 0; }
    void refresh()
    {
        if ((!isDirty() || isShadowed()) && usage != EBU_TYPE_4)
            update(0);
    }

    unsigned char unknown8[0x15 - 8];
    unsigned char usage;              // +0x15
    unsigned char flags22;            // +0x16
    unsigned char mapState;           // +0x17: low 5 bits = map count
};

struct SVertexStream {
    IBuffer* buffer;                  // +0
    unsigned int offset;              // +4
    unsigned short attribute;         // +8
    unsigned short valueType;         // +0xa
    unsigned short componentCount;    // +0xc
    unsigned short stride;            // +0xe
};

// A CVertexStreams object together with the streams that follow it.
struct SVertexStreamArray {
    unsigned char header[0x14];
    SVertexStream streams[];          // +0x14
};

struct SVertexStreamData;
class CVertexStreams;
// Stands in for the retail clone of CVertexStreams::setStream (its bool folded to false).
void setStreamUnforced(CVertexStreams* streams, SVertexStream* stream, const SVertexStreamData& data);

class CVertexStreams {
public:
    ~CVertexStreams();
    void updateHomogeneityInternal(bool force);
    static boost::intrusive_ptr<CVertexStreams> allocate(unsigned int attributes);
    unsigned int getVertexCount() const { return vertexCount; }
    unsigned char getStreamCount() const { return streamCount; }
    const SVertexStreamArray* getLayout() const { return reinterpret_cast<const SVertexStreamArray*>(this); }
    SVertexStream* getStreams() { return reinterpret_cast<SVertexStream*>(this + 1); }
    void setStream(unsigned int index, const SVertexStreamData& data)
    {
        setStreamUnforced(this, getStreams() + index, data);
    }
    SVertexStream* getStream(E_VERTEX_ATTRIBUTE attribute, SVertexStream* begin,
                             SVertexStream* end);
    SVertexStream* findStream(E_VERTEX_ATTRIBUTE attribute) const
    {
        CVertexStreams* self = const_cast<CVertexStreams*>(this);
        return self->getStream(attribute, self->getStreams(), self->streamsEnd);
    }

    int referenceCount;               // +0
    unsigned int unknown4;
    unsigned int vertexCount;         // +8
    unsigned char unknownC;
    unsigned char streamCount;        // +0xd
    unsigned short unknownE;
    SVertexStream* streamsEnd;        // +0x10
    // The streams follow the object, from +0x14 on.
};

inline void intrusive_ptr_add_ref(CVertexStreams* streams)
{
    ++streams->referenceCount;
}

inline void intrusive_ptr_release(CVertexStreams* streams)
{
    if (--streams->referenceCount == 0)
        delete streams;
}

// Read-only holders destroy the streams without testing the pointer again.
inline void intrusive_ptr_add_ref(const CVertexStreams* streams)
{
    ++const_cast<CVertexStreams*>(streams)->referenceCount;
}

inline void intrusive_ptr_release(const CVertexStreams* streams)
{
    if (--const_cast<CVertexStreams*>(streams)->referenceCount == 0) {
        streams->~CVertexStreams();
        ::operator delete(const_cast<CVertexStreams*>(streams));
    }
}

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
    virtual void setDepthRange(float nearValue, float farValue);   // slot 63

    bool getOption(unsigned int option) const { return (options & option) != 0; }

    unsigned char unknown4[0x88 - 4];
    unsigned int options;             // +0x88
    unsigned char unknown8c[0xe0 - 0x8c];
    CTextureManager* textureManager;  // +0xe0
};
}

namespace scene {
class CSceneManager;
class IMeshBuffer;
class IMesh;
}

inline void intrusive_ptr_add_ref(const IReferenceCounted* object)
{
    ++object->referenceCount;
}

inline void intrusive_ptr_release(const IReferenceCounted* object)
{
    object->drop();
}
}

namespace boost {
inline void intrusive_ptr_add_ref(glitch::video::CMaterial* material)
{
    ++material->referenceCount;
}

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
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
    void reset(T* pointer)
    {
        if (pointer)
            intrusive_ptr_add_ref(pointer);
        T* old = px;
        px = pointer;
        if (old)
            intrusive_ptr_release(old);
    }
    void swap(intrusive_ptr& other)
    {
        T* temp = px;
        px = other.px;
        other.px = temp;
    }
    T* operator->() const { return px; }
    T* get() const { return px; }
private:
    T* px;
};

// The material handle's destructor is the out-of-line retail copy.
template <>
intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
}

namespace glitch {
namespace video {
// Keeps a buffer mapped for the lifetime of the object.
template <E_BUFFER_MAP_ACCESS Access>
class SMapBuffer {
public:
    explicit SMapBuffer(const boost::intrusive_ptr<IBuffer>& buffer)
        : Buffer(buffer), Data(buffer->map(Access)) {}
    ~SMapBuffer()
    {
        if (Data)
            Buffer->unmap();
    }
    void* get() const { return Data; }

private:
    boost::intrusive_ptr<IBuffer> Buffer;
    void* Data;
};

struct SVertexStreamData {
    SVertexStreamData(const boost::intrusive_ptr<IBuffer>& buffer, unsigned int offset, unsigned int valueType,
                      unsigned short componentCount, unsigned short stride)
        : buffer(buffer), offset(offset), valueType(valueType), componentCount(componentCount), stride(stride)
    {
    }
    boost::intrusive_ptr<IBuffer> buffer; // +0
    unsigned int offset;                  // +4
    unsigned int valueType;               // +8
    unsigned short componentCount;        // +0xc
    unsigned short stride;                // +0xe
};
}
}

namespace std {
template <class T>
class allocator {
public:
    T* allocate(unsigned int count, unsigned int& allocated);
};

template <class T, class A = allocator<T> >
class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector();
    vector& operator=(const vector& other);
    unsigned int size() const { return finish - start; }
    const T& operator[](unsigned int index) const { return start[index]; }
    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            new (finish) T(value);
            ++finish;
        } else {
            insertOverflow(this, finish, value);
        }
    }

    // Installs a new block.
    void set(T* newStart, T* newFinish, T* newEndOfStorage)
    {
        start = newStart;
        finish = newFinish;
        endOfStorage = newEndOfStorage;
    }

    T* start;
    T* finish;
    T* endOfStorage;
};

typedef vector<unsigned int> IndexVector;

template <>
inline IndexVector::~vector()
{
    if (start)
        StlAllocator<unsigned int>::deallocate(start, endOfStorage - start);
}

typedef vector<glitch::core::vector2d<float> > HeightVector;

// Stand-ins for the local clones GCC made of the two vectors' growth paths for one
// element at the end (retail 0x2de0f0 and 0x2ddba4).
void insertOverflow(IndexVector* vector, unsigned int* position, const unsigned int& value);
void insertOverflow(HeightVector* vector, glitch::core::vector2d<float>* position,
                    const glitch::core::vector2d<float>& value);

template <class T1, class T2>
struct pair {
    T1 first;
    T2 second;
};
template <class T> struct less {};
}

// STLport's red-black tree, as far as the constructor uses it.
namespace stlp_priv {
struct _Rb_tree_node_base {
    static _Rb_tree_node_base* _S_minimum(_Rb_tree_node_base* node)
    {
        while (node->_M_left != 0)
            node = node->_M_left;
        return node;
    }

    bool _M_color;
    _Rb_tree_node_base* _M_parent;
    _Rb_tree_node_base* _M_left;
    _Rb_tree_node_base* _M_right;
};

template <class Value>
struct _Rb_tree_node : public _Rb_tree_node_base {
    Value _M_value_field;
};

inline _Rb_tree_node_base* incrementNode(_Rb_tree_node_base* node)
{
    if (node->_M_right != 0) {
        node = _Rb_tree_node_base::_S_minimum(node->_M_right);
    } else {
        _Rb_tree_node_base* parent = node->_M_parent;
        while (node == parent->_M_right) {
            node = parent;
            parent = parent->_M_parent;
        }
        if (node->_M_right != parent)
            node = parent;
    }
    return node;
}

template <class Pair> struct _Select1st {};
template <class Value> struct _MapTraitsT {};

template <class Key, class Compare, class Value, class KeyOfValue, class Traits, class Alloc>
class _Rb_tree {
public:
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
    void _M_erase(_Rb_tree_node_base* node);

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
        value_type* operator->() const
        {
            return &static_cast<stlp_priv::_Rb_tree_node<value_type>*>(_M_node)->_M_value_field;
        }
        iterator& operator++()
        {
            _M_node = stlp_priv::incrementNode(_M_node);
            return *this;
        }
        bool operator!=(const iterator& other) const { return _M_node != other._M_node; }
        stlp_priv::_Rb_tree_node_base* _M_node;
    };
    iterator begin() { return iterator(_M_t._M_header._M_left); }
    iterator end() { return iterator(&_M_t._M_header); }
    template <class K> T& operator[](const K& key);

private:
    stlp_priv::_Rb_tree<Key, Compare, value_type, stlp_priv::_Select1st<value_type>,
                        stlp_priv::_MapTraitsT<value_type>, Alloc> _M_t;
};
}

namespace glitch {
namespace scene {
class ISceneNode;

enum E_SCENE_NODE_RENDER_PASS { ESNRP_SKY_BOX = 3 };

class ISceneManager {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();
    virtual unsigned int registerNodeForRendering(ISceneNode* node,
                                                  const boost::intrusive_ptr<video::CMaterial>& material,
                                                  unsigned int technique, E_SCENE_NODE_RENDER_PASS pass,
                                                  unsigned int userData, int maxDistance);   // +0x24
};

enum E_CULLING_TYPE { EAC_OFF = 0 };

class ISceneNodeAnimator;
class ITriangleSelector;
typedef std::basic_string<char, std::char_traits<char>, core::SAllocator<char, memory::EMH_DEFAULT> >
    SceneNodeString;

class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    ISceneNode(int id, const core::vector3d<float>& position, const core::quaternion& rotation,
               const core::vector3d<float>& scale);
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode();
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void*) = 0;
    virtual int getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const SceneNodeString&);
    virtual const core::aabbox3d<float>& getBoundingBox() const = 0;
    virtual const core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool);
    virtual int getID() const;
    virtual void setID(int);
    virtual int getUID() const;
    virtual int getScopeID() const;
    virtual void addChild(ISceneNode*);
    virtual bool removeChild(ISceneNode*);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(ISceneNodeAnimator*);
    virtual void removeAnimator(ISceneNodeAnimator*);
    virtual void removeAnimators();
    virtual void addBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimators();
    virtual void* getMaterial(unsigned int) const;
    virtual unsigned int getMaterialCount() const;
    virtual void notifyMaterialChanged();
    virtual const core::vector3d<float>& getScale() const;
    virtual void setScale(const core::vector3d<float>&);
    virtual const core::quaternion& getRotation() const;
    virtual void setRotation(const core::quaternion&);
    virtual const core::vector3d<float>& getPosition() const;
    virtual void setPosition(const core::vector3d<float>&);
    virtual void* getUserProperty() const;
    virtual const char* getUserPropertyStr() const;
    virtual ITriangleSelector* getTriangleSelector() const;
    virtual void setTriangleSelector(ITriangleSelector*);
    virtual void updateAbsolutePosition(bool);
    virtual int getType() const;
    virtual ISceneNode* clone();
    virtual void setGameData(void*);
    virtual void* getGameData() const;
    virtual void setCameraOffset(float);
    virtual float getCameraOffset() const;
    virtual void setRenderingLayer(int);
    virtual int getRenderingLayer() const;
    virtual void onMaterialChanged();
    virtual void resetTransform(bool);
    virtual void setNodeHierarchyAsShadowCaster(bool);
    virtual void onDelete();
    virtual void notifyVisibilityChanged(bool);
    virtual void onChangedSceneManager();

    void cloneMembers(ISceneNode* toCopyFrom);
    ISceneNode* getSceneNodeFromUID(const char* uid);
    void setAutomaticCulling(E_CULLING_TYPE type);
    core::vector3d<float> getAbsolutePosition() const;

    unsigned char unknown4[0x110 - 4];
    ISceneManager* sceneManager;                 // +0x110
    unsigned char unknown114[0x11c - 0x114];
    unsigned int flags;                          // +0x11c: bit 0 = visible
    unsigned char unknown120[0x12c - 0x120];
};

// The billboard classes, with the slot order of retail's vtables. The
// destructors are inline.
class IBillboard {
public:
    virtual ~IBillboard() {}
    virtual void setSize(const core::dimension2d<float>& size) = 0;
    virtual const core::dimension2d<float> getSize() const = 0;
    virtual void setColor(const video::SColor& color) = 0;
    virtual void setColor(const video::SColor& topColor, const video::SColor& bottomColor) = 0;
    virtual void getColor(video::SColor& topColor, video::SColor& bottomColor) const = 0;
};

class IBillboardSceneNode : public IBillboard, public ISceneNode {
};

class CBillboardSceneNode : public IBillboardSceneNode {
public:
    CBillboardSceneNode(video::IVideoDriver* driver, int id, const core::vector3d<float>& position,
                        const core::dimension2d<float>& size, video::SColor topColor,
                        video::SColor bottomColor);
    virtual ~CBillboardSceneNode() {}
    virtual void setSize(const core::dimension2d<float>& size);
    virtual const core::dimension2d<float> getSize() const;
    virtual void setColor(const video::SColor& color);
    virtual void setColor(const video::SColor& topColor, const video::SColor& bottomColor);
    virtual void getColor(video::SColor& topColor, video::SColor& bottomColor) const;
    virtual bool onRegisterSceneNode();
    virtual void render(void* userData);
    virtual const core::aabbox3d<float>& getBoundingBox() const;
    virtual boost::intrusive_ptr<video::CMaterial>& getMaterial(unsigned int index);
    virtual unsigned int getMaterialCount() const;
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual int getType() const;
    virtual ISceneNode* clone();

    void setMaterial(const boost::intrusive_ptr<video::CMaterial>& material);

    unsigned char unknown130[0x150 - 0x130];
    boost::intrusive_ptr<video::CMaterial> billboardMaterial;                  // +0x150
    unsigned char unknown154[0x1e4 - 0x154];
    boost::intrusive_ptr<const video::CVertexStreams> billboardVertexStreams;  // +0x1e4
};

class ISceneNodeView {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25();
    virtual void remove();   // slot 26
};

// The slots used here of the active camera.
class ICameraSceneNodeView {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6();
    virtual void render(void* userData);                      // slot 7
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual const core::vector3d<float>& getPosition() const;   // slot 40
    virtual void slot41(); virtual void slot42(); virtual void slot43(); virtual void slot44();
    virtual void slot45(); virtual void slot46(); virtual void slot47(); virtual void slot48();
    virtual void slot49(); virtual void slot50(); virtual void slot51(); virtual void slot52();
    virtual void slot53(); virtual void slot54(); virtual void slot55(); virtual void slot56();
    virtual void slot57(); virtual void slot58(); virtual void slot59(); virtual void slot60();
    virtual void slot61(); virtual void slot62(); virtual void slot63(); virtual void slot64();
    virtual void slot65();
    virtual const core::vector3d<float>& getTarget() const;     // slot 66
    virtual void slot67(); virtual void slot68(); virtual void slot69(); virtual void slot70();
    virtual void slot71(); virtual void slot72();
    virtual float getAspectRatio() const;                      // slot 73
    virtual void slot74(); virtual void slot75(); virtual void slot76();
    virtual void setFarValue(float value);                     // slot 77
};

class SkyBillboardPrimary {
public:
    virtual void primarySlot0(); virtual void primarySlot1(); virtual void primarySlot2();
    virtual void primarySlot3(); virtual void primarySlot4(); virtual void primarySlot5();
    virtual void primarySlot6(); virtual void primarySlot7();
    virtual void render(void* userData);   // slot 8
};

class SkyBillboardNode : public SkyBillboardPrimary, public ISceneNodeView,
                         public virtual io::IAttributeExchangingObject {
};

class IMeshBuffer : public IReferenceCounted {
public:
    boost::intrusive_ptr<const video::CVertexStreams> getConstVertexStreams() const { return vertexStreams; }
    const video::CVertexStreams* getVertexStreamsPointer() const { return vertexStreams.get(); }
    boost::intrusive_ptr<video::CVertexStreams> getVertexStreams() const { return vertexStreams; }
private:
    boost::intrusive_ptr<video::CVertexStreams> vertexStreams;   // +8
    unsigned char unknownC[0x28 - 0xc];

public:
    bool flag28;                                                 // +0x28
};

class IMesh : public IReferenceCounted {
public:
    virtual void slot3(); virtual void slot4();
    virtual boost::intrusive_ptr<IMeshBuffer> getMeshBuffer(unsigned int index) const;   // slot 5
};

class IMeshSceneNodeView {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void render(void* userData);
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); 
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);   // slot 33
    virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40(); virtual void slot41(); virtual void slot42(); virtual void slot43();
    virtual void slot44(); virtual void slot45(); virtual void slot46(); virtual void slot47();
    virtual void slot48(); virtual void slot49(); virtual void slot50(); virtual void slot51();
    virtual void slot52(); virtual void slot53(); virtual void slot54(); virtual void slot55();
    virtual void slot56(); virtual void slot57(); virtual void slot58(); virtual void slot59();
    virtual void slot60(); virtual void slot61();
    virtual boost::intrusive_ptr<IMesh> getMesh();   // slot 62
};
}
}

namespace glitch {
namespace collada {
class CMeshSceneNode;
class CColladaFactory;

class CColladaDatabase {
public:
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* filename,
                                             CColladaFactory* factory = &DefaultFactory);
    static CColladaFactory DefaultFactory;
};
}
}

class GS3DStuff {
public:
    static boost::intrusive_ptr<glitch::video::CMaterial> CreateMaterial(
        const char* name, glitch::video::E_MATERIAL_TYPE type);
    static void ChangeMaterialType(glitch::collada::CMeshSceneNode* node, int type, unsigned int index);
};

extern bool g_drawSkyBoxTexture;

// MyBillboard::setPositionHack: refresh the followed node's absolute
// transform, place the billboard at that absolute position plus the stored
// offset, then refresh the billboard itself. Both virtual calls go through
// the scene-node subobject at +4: slot 41 (+0xa4) takes the new position,
// slot 46 (+0xb8) a bool (passed true); slot names are inferred from use.
// Retail WEAK.
struct BillboardFollowTarget {
    unsigned char unknown0[0xe4];
    glitch::scene::ISceneNode* node;   // +0xe4
};

class MyBillboard : public glitch::scene::CBillboardSceneNode {
public:
    MyBillboard(glitch::video::IVideoDriver* driver, int id, const glitch::core::vector3d<float>& position,
                const glitch::core::dimension2d<float>& size)
        : glitch::scene::CBillboardSceneNode(driver, id, position, size,
                                             glitch::video::SColor(255, 255, 255, 255),
                                             glitch::video::SColor(255, 255, 255, 255)),
          billboardSize(size), offset(0, 0, 0)
    {
    }
    virtual ~MyBillboard() {}

    BillboardFollowTarget* getFollowTarget() const
    {
        return reinterpret_cast<BillboardFollowTarget*>(sceneManager);
    }

    __attribute__((noinline)) void setPositionHack()
    {
        getFollowTarget()->node->updateAbsolutePosition(true);
        const glitch::core::vector3d<float> absolute = getFollowTarget()->node->getAbsolutePosition();
        const glitch::core::vector3d<float> position = absolute + offset;
        setPosition(position);
        updateAbsolutePosition(true);
    }

    glitch::core::dimension2d<float> billboardSize;   // +0x1e8
    glitch::core::vector3d<float> offset;             // +0x1f0
};

glitch::video::IVideoDriver* GetVideoDriver();

struct SceneManagerRootView {
    unsigned char unknown0[4];
    glitch::scene::ISceneNode* root;            // +4
};

struct DeviceView {
    unsigned char unknown0[16];
    glitch::video::IVideoDriver* videoDriver;   // +16
    unsigned char unknown20[0x1c - 20];
    SceneManagerRootView* sceneManager;         // +0x1c
};

class Application {
public:
    static Application* GetInstance();
    glitch::video::IVideoDriver* getVideoDriver() const { return device->videoDriver; }
    SceneManagerRootView* getSceneManager() const { return device->sceneManager; }

private:
    unsigned char unknown0[0x179bc];
    DeviceView* device;                         // +0x179bc
};

class CameraManager {
public:
    static CameraManager* getInstance();
    glitch::scene::ICameraSceneNodeView* getActiveCamera() const { return camera; }

private:
    glitch::scene::ICameraSceneNodeView* camera;
};

struct PhonePerformance {
    unsigned char unknown0[12];
    int farPlane;                               // +12
};

extern PhonePerformance gPhonePerf;
extern bool gDrawSkybox;
extern float g_midZVal;

class CustomSkyBoxSceneNode : public glitch::scene::ISceneNode {
public:
    virtual int getID() const;   // key function placeholder, not defined here
    CustomSkyBoxSceneNode(const char* textureFile, int id);
    ~CustomSkyBoxSceneNode();
    // ISceneNode overrides. Their slots are among the s0..s56 placeholders,
    // at positions not established yet, so they are declared non-virtual.
    // Retail WEAK; only the vtable references it, so it is kept_weak.
    __attribute__((used)) int getType() const
    {
        return 's' | ('k' << 8) | ('y' << 16) | ('_' << 24);
    }
    const glitch::core::aabbox3d<float>& getBoundingBox() const;
    boost::intrusive_ptr<glitch::video::CMaterial>& getMaterial(unsigned int index);
    unsigned int getMaterialCount() const;
    void setSunColor(glitch::video::SColor color);
    void setCityColor(glitch::video::SColor color);
    void setTex(const char* textureFile);
    glitch::scene::ISceneNode* clone(glitch::scene::ISceneNode* newParent,
                                             glitch::scene::CSceneManager* newManager);
    bool onRegisterSceneNode();
    virtual void render(void* userData);
    virtual void setSkyColor(glitch::video::SColor first, glitch::video::SColor second,
                             glitch::video::SColor third, glitch::video::SColor fourth,
                             glitch::video::SColor boost);
    virtual void setNightState(bool night);

    MyBillboard* getSun() const { return reinterpret_cast<MyBillboard*>(sunNode); }
    MyBillboard* getMoon() const { return reinterpret_cast<MyBillboard*>(moonNode); }

    glitch::scene::SkyBillboardNode* sunNode;    // +0x12c
    glitch::scene::SkyBillboardNode* moonNode;   // +0x130
    std::vector<unsigned int>* cells[256];            // +0x134
    std::vector<glitch::core::vector2d<float> > cityVertexHeights;   // +0x534
    glitch::core::aabbox3d<float> box;                              // +0x540
    boost::intrusive_ptr<glitch::video::CMaterial> nightMaterial;   // +0x558
    boost::intrusive_ptr<glitch::video::CMaterial> material;        // +0x55c
    glitch::scene::ISceneNode* skyNode;                             // +0x560
    glitch::scene::IMeshSceneNodeView* cityNode;                    // +0x564
    float unknown568;                                               // +0x568
    float unknown56c;                                               // +0x56c
    bool nightState;                                                // +0x570
    std::string textureName;                                        // +0x574
};

const glitch::core::aabbox3d<float>& CustomSkyBoxSceneNode::getBoundingBox() const
{
    return box;
}

// Index 0 selects the main material (+0x55c); any other index selects
// the night material (+0x558).
boost::intrusive_ptr<glitch::video::CMaterial>& CustomSkyBoxSceneNode::getMaterial(unsigned int index)
{
    if (index == 0)
        return material;
    return nightMaterial;
}

unsigned int CustomSkyBoxSceneNode::getMaterialCount() const
{
    return 2;
}

void CustomSkyBoxSceneNode::setSunColor(glitch::video::SColor)
{
}

// Retail never allocates the clone: the new node pointer is a constant
// null, so cloneMembers, both material copies and the final drop() all
// address null-based storage, and the function returns null. That shape
// is reproduced literally here.
glitch::scene::ISceneNode* CustomSkyBoxSceneNode::clone(glitch::scene::ISceneNode*,
                                                        glitch::scene::CSceneManager*)
{
    CustomSkyBoxSceneNode* node = 0;
    node->cloneMembers(this);
    node->material = material;
    node->nightMaterial = nightMaterial;
    node->drop();
    return node;
}

// Registers the node for the sky-box pass, without a material.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/CustomSkyBoxSceneNode.cpp. See src/game/world/WCH-LICENSE.txt.
bool CustomSkyBoxSceneNode::onRegisterSceneNode()
{
    sceneManager->registerNodeForRendering(this, boost::intrusive_ptr<glitch::video::CMaterial>(), 0,
                                           glitch::scene::ESNRP_SKY_BOX, 0, 0x7fffffff);
    return true;
}

// Gives the city silhouette another texture: keeps the name, takes the material of the city
// mesh and sets its two colours, the texture and a factor of one half. Nothing happens when
// there is no city mesh or the name is unchanged.
void CustomSkyBoxSceneNode::setTex(const char* name)
{
    using namespace glitch;
    if (!cityNode)
        return;
    if (textureName == name)
        return;

    textureName = name;
    boost::intrusive_ptr<video::ITexture> texture =
        Application::GetInstance()->getVideoDriver()->textureManager->getTexture(name, 0);
    nightMaterial = cityNode->getMaterial(0);

    nightMaterial->setParameter(
        nightMaterial->getMaterialRenderer()->getParameterID(video::ESPT_COLOR_6, 0), 0,
        video::SColor(255, 255, 255, 255));
    nightMaterial->setParameter(
        nightMaterial->getMaterialRenderer()->getParameterID(video::ESPT_COLOR_5, 0), 0,
        video::SColor(128, 128, 128, 255));

    unsigned short textureId = nightMaterial->getMaterialRenderer()->getParameterID(video::ESPT_TEXTURE, 0);
    unsigned short floatId = nightMaterial->getMaterialRenderer()->getParameterID(video::ESPT_FLOAT_10, 0);
    nightMaterial->setParameter(textureId, 0, texture);
    nightMaterial->setParameter(floatId, 0, 0.5f);

    texture->setWrap(video::ETC_REPEAT);
}

// Creates the billboard of the sun or the moon, hidden, in rendering layer 100. It comes first
// in the file and uses the source path, so GCC puts that string before those of the constructors,
// as retail does. Its inline MyBillboard constructor makes this file emit MyBillboard's vtable and
// destructors. The size is built in a word array: GCC then cannot tell its stores from those of
// the position, which gives retail's store order.
MyBillboard* SunMoonBillboardSetup(glitch::video::IVideoDriver* driver, CustomSkyBoxSceneNode* skyBox,
                                   const char* texture)
{
    SceneManagerRootView* sceneManager = Application::GetInstance()->getSceneManager();
    unsigned int sizeStorage[sizeof(glitch::core::dimension2d<float>) / sizeof(unsigned int)];
    MyBillboard* billboard = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CustomSkyBoxSceneNode.cpp", 48, 1) MyBillboard(
        driver, 0, glitch::core::vector3d<float>(0, 0, 0),
        *new (sizeStorage) glitch::core::dimension2d<float>(1024.0f, 1024.0f));
    boost::intrusive_ptr<glitch::video::CMaterial> material =
        GS3DStuff::CreateMaterial(texture, glitch::video::EMT_TYPE_8);
    billboard->setMaterial(material);
    billboard->setVisible(false);
    billboard->setRenderingLayer(100);
    sceneManager->root->addChild(billboard);
    return billboard;
}

// Draws the sky, the city silhouette, the sun and the moon around the camera with a far
// plane of their own and the far half of the depth range, then restores both. Without
// gDrawSkybox only the camera and the depth range are set.
void CustomSkyBoxSceneNode::render(void*)
{
    using namespace glitch;
    video::IVideoDriver* driver = Application::GetInstance()->getVideoDriver();
    scene::ICameraSceneNodeView* camera = CameraManager::getInstance()->getActiveCamera();
    driver->setOption(256, false);
    if (!camera)
        return;

    if (!gDrawSkybox) {
        camera->setFarValue(gPhonePerf.farPlane);
        camera->render(0);
        // Always true, and the compiler removes the test. It is inferred from the block
        // order of retail, which needs a conditional in this branch.
        if (driver)
            driver->setDepthRange(0.0f, g_midZVal);
    } else {
        driver->setDepthRange(g_midZVal, 1.0f);
        setVisible(true);
        camera->setFarValue(153000.0f);
        camera->render(0);

        core::vector3d<float> position = camera->getPosition();
        position.Z = 0.0f;
        core::vector3d<float> target = camera->getTarget();
        target.Z = 0.0f;
        const core::vector3d<float> direction = (target - position).normalize();
        skyNode->setRotation(core::quaternion(0.0f, 0.0f, -atan2f(direction.Y, direction.X)));
        setPosition(position);
        const float aspect = camera->getAspectRatio();
        setScale(core::vector3d<float>(60000.0f, 60000.0f, 60000.0f * aspect));

        if (sunNode) {
            getSun()->setVisible(getSun()->offset.Z > -50.0f);
            getSun()->setPositionHack();
        }
        if (moonNode) {
            getMoon()->setPositionHack();
            getMoon()->setVisible(getMoon()->offset.Z > -50.0f);
        }
        updateAbsolutePosition(true);

        void* const visiblePass = reinterpret_cast<void*>(1);
        skyNode->render(visiblePass);
        if (cityNode)
            cityNode->render(visiblePass);
        if (sunNode && (getSun()->flags & 1))
            getSun()->render(visiblePass);
        if (moonNode && (getMoon()->flags & 1))
            getMoon()->render(visiblePass);

        camera->setFarValue(gPhonePerf.farPlane);
        camera->render(0);
        driver->setDepthRange(0.0f, g_midZVal);
        setVisible(false);
        if (sunNode)
            getSun()->setVisible(false);
        if (moonNode)
            getMoon()->setVisible(false);

        // Maps the city vertices and unmaps them again without a change.
        if (cityNode) {
            boost::intrusive_ptr<const scene::IMesh> mesh = cityNode->getMesh();
            boost::intrusive_ptr<const scene::IMeshBuffer> buffer = mesh->getMeshBuffer(0);
            boost::intrusive_ptr<video::CVertexStreams> streams = buffer->getVertexStreams();
            video::SVertexStream* stream =
                streams->getStream(video::EVA_POSITION, streams->getStreams(), streams->streamsEnd);
            unsigned char* data =
                static_cast<unsigned char*>(stream->buffer->map(video::EBMA_WRITE_DISCARD)) + stream->offset;
            if (data)
                stream->buffer->unmap();
        }
    }
}

void allocateDefaultStringBlock(void*)
{
}

namespace std {
void insertOverflow(IndexVector* vector, unsigned int* position, const unsigned int& value)
{
    const unsigned int size = vector->size();
    unsigned int length = size + (size != 0 ? size : 1);
    unsigned int* const start =
        reinterpret_cast<allocator<unsigned int>*>(&vector->endOfStorage)->allocate(length, length);
    unsigned int* finish = start;
    const unsigned int bytes =
        reinterpret_cast<char*>(position) - reinterpret_cast<char*>(vector->start);
    if (bytes != 0)
        finish = reinterpret_cast<unsigned int*>(static_cast<char*>(memmove(start, vector->start, bytes)) + bytes);
    *finish++ = value;
    StlAllocator<unsigned int>::release(vector->start, vector->endOfStorage - vector->start);
    vector->set(start, finish, start + length);
}

void insertOverflow(HeightVector* vector, glitch::core::vector2d<float>* position,
                    const glitch::core::vector2d<float>& value)
{
    typedef glitch::core::vector2d<float> Height;
    const unsigned int size = vector->size();
    unsigned int length = size + (size != 0 ? size : 1);
    Height* const start =
        reinterpret_cast<allocator<Height>*>(&vector->endOfStorage)->allocate(length, length);
    Height* finish = start;
    const Height* first = vector->start;
    for (int count = position - first; count > 0; --count) {
        new (finish) Height(*first);
        ++first;
        ++finish;
    }
    new (finish) Height(value);
    ++finish;
    // The heights have no destructor, so the backward walk over the old range does nothing.
    Height* last = vector->finish;
    Height* const end = vector->start;
    for (; last != end; --last) {
    }
    StlAllocator<Height>::release(vector->start, vector->endOfStorage - vector->start);
    vector->set(start, finish, start + length);
}
}

static inline void brighten(glitch::video::SColor& color, unsigned char boost)
{
    const unsigned int value = color.c2 + boost;
    if (value > 255)
        color.c2 = 255;
    else
        color.c2 = value;
}

// One vertex of the sky and city meshes.
struct vertex {
    float position[3];
    float normal[3];
    unsigned char color[4];
    float texcoord[2];
};

// Allocates the vertex streams for the given attributes, points each one at its field of the vertex, and fills the
// buffer with a copy of the vertices. The second parameter is not used.
boost::intrusive_ptr<glitch::video::CVertexStreams> createVertexStreams(
    unsigned int attributes, unsigned int, unsigned int vertexCount, vertex* vertices,
    boost::intrusive_ptr<glitch::video::IBuffer>& buffer)
{
    using namespace glitch::video;
    boost::intrusive_ptr<CVertexStreams> streams = CVertexStreams::allocate(attributes);
    const SVertexStreamArray* layout = streams->getLayout();
    for (unsigned int i = 0; i < streams->getStreamCount(); ++i) {
        const unsigned int attribute = layout->streams[i].attribute;
        switch (static_cast<int>(attribute)) {
        case 0:
            streams->setStream(i, SVertexStreamData(buffer, 0, 6, 3, sizeof(vertex)));
            break;
        case 1:
            streams->setStream(i, SVertexStreamData(buffer, 28, 6, 2, sizeof(vertex)));
            break;
        case 17:
            streams->setStream(i, SVertexStreamData(buffer, 12, 6, 3, sizeof(vertex)));
            break;
        case 18:
            streams->setStream(i, SVertexStreamData(buffer, 24, 1, 4, sizeof(vertex)));
            break;
        }
    }
    streams->vertexCount = vertexCount;
    const unsigned int size = vertexCount * sizeof(vertex);
    void* data = CustomAlloc(size, "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CustomSkyBoxSceneNode.cpp", 131, 2);
    buffer->reset(size, data, true);
    {
        SMapBuffer<EBMA_WRITE> mapping(buffer);
        memcpy(mapping.get(), vertices, size);
    }
    buffer->refresh();
    return streams;
}

void glitch::video::setStreamUnforced(CVertexStreams* streams, SVertexStream* stream, const SVertexStreamData& data)
{
    reinterpret_cast<boost::intrusive_ptr<IBuffer>&>(stream->buffer) = data.buffer;
    stream->offset = data.offset;
    stream->valueType = data.valueType;
    stream->componentCount = data.componentCount;
    stream->stride = data.stride;
    streams->updateHomogeneityInternal(false);
}

void CustomSkyBoxSceneNode::setSkyColor(glitch::video::SColor first, glitch::video::SColor second,
                                        glitch::video::SColor third, glitch::video::SColor fourth,
                                        glitch::video::SColor boost)
{
    using namespace glitch;
    boost::intrusive_ptr<scene::IMesh> mesh = reinterpret_cast<scene::IMeshSceneNodeView*>(skyNode)->getMesh();
    boost::intrusive_ptr<scene::IMeshBuffer> buffer = mesh->getMeshBuffer(0);
    boost::intrusive_ptr<const video::CVertexStreams> streams = buffer->getConstVertexStreams();
    video::SVertexStream* stream = streams->findStream(video::EVA_COLOR0);
    unsigned char* data =
        static_cast<unsigned char*>(stream->buffer->map(video::EBMA_WRITE_DISCARD)) + stream->offset;
    for (int row = 0; row < 256; ++row) {
        video::SColor color;
        color.c0 = 255;
        color.c1 = 255;
        color.c2 = 255;
        color.alpha = 255;
        switch (row) {
        case 3: color = fourth; break;
        case 4: color = third; break;
        case 5: color = second; break;
        case 6: color = first; break;
        case 2: color = third; brighten(color, boost.c2); break;
        case 1: color = second; brighten(color, boost.c2); break;
        case 0: color = first; brighten(color, boost.c2); break;
        }
        if (cells[row]) {
            for (unsigned int i = 0; i < cells[row]->size(); ++i)
                *reinterpret_cast<video::SColor*>(data + (*cells[row])[i] * stream->stride) = color;
        }
    }
    if (data)
        stream->buffer->unmap();
}

// Writes the colour into every vertex of the city mesh's first mesh buffer.
// The read-only stream holder releases without a second null test, as in retail.
void CustomSkyBoxSceneNode::setCityColor(glitch::video::SColor color)
{
    using namespace glitch;
    if (!cityNode)
        return;
    boost::intrusive_ptr<scene::IMesh> mesh = cityNode->getMesh();
    boost::intrusive_ptr<scene::IMeshBuffer> buffer = mesh->getMeshBuffer(0);
    boost::intrusive_ptr<const video::CVertexStreams> streams = buffer->getConstVertexStreams();
    video::SVertexStream* stream = streams->findStream(video::EVA_COLOR0);
    unsigned char* data =
        static_cast<unsigned char*>(stream->buffer->map(video::EBMA_WRITE_DISCARD)) + stream->offset;
    for (unsigned int i = 0; i < buffer->getConstVertexStreams()->getVertexCount(); ++i)
        *reinterpret_cast<video::SColor*>(data + i * stream->stride) = color;
    if (data)
        stream->buffer->unmap();
}

// Loads the sky dome scene, groups the dome's vertices by the third component of their
// attribute 0 (scaled to 0..255) into the cell lists, and saves the city mesh's vertex heights for
// setNightState.
CustomSkyBoxSceneNode::CustomSkyBoxSceneNode(const char* textureFile, int id)
    : glitch::scene::ISceneNode(id, glitch::core::vector3d<float>(0, 0, 0), glitch::core::quaternion(),
                                glitch::core::vector3d<float>(1, 1, 1)),
      sunNode(0), moonNode(0), skyNode(0), cityNode(0)
{
    using namespace glitch;
    video::IVideoDriver* driver = Application::GetInstance()->getVideoDriver();
    nightState = false;
    scene::ISceneNode* skyScene = collada::CColladaDatabase::constructScene(driver, "./skybox.bdae");
    addChild(skyScene);
    if (g_drawSkyBoxTexture)
        cityNode = reinterpret_cast<scene::IMeshSceneNodeView*>(skyScene->getSceneNodeFromUID("farcity-mesh"));
    skyNode = skyScene->getSceneNodeFromUID("sky-mesh");
    GS3DStuff::ChangeMaterialType(reinterpret_cast<collada::CMeshSceneNode*>(skyNode), 0, 0);
    moonNode = 0;
    reinterpret_cast<scene::IMeshSceneNodeView*>(skyNode)->getMesh()->getMeshBuffer(0)->flag28 = true;
    setAutomaticCulling(scene::EAC_OFF);
    box.reset(0.0f, 0.0f, 0.0f);
    unknown568 = unknown56c = 0.0f;
    sunNode = 0;
    if (textureFile && cityNode)
        setTex(textureFile);
    memset(cells, 0, sizeof(cells));

    boost::intrusive_ptr<scene::IMesh> mesh = reinterpret_cast<scene::IMeshSceneNodeView*>(skyNode)->getMesh();
    boost::intrusive_ptr<scene::IMeshBuffer> buffer = mesh->getMeshBuffer(0);
    boost::intrusive_ptr<const video::CVertexStreams> streams = buffer->getConstVertexStreams();
    streams->findStream(video::EVA_COLOR0);

    std::map<unsigned int, std::vector<unsigned int> > groups;
    video::SVertexStream* texStream = streams->findStream(video::EVA_TEXCOORD0);
    unsigned char* texData =
        static_cast<unsigned char*>(texStream->buffer->map(video::EBMA_WRITE_DISCARD)) + texStream->offset;
    for (unsigned int i = 0; i < streams->getVertexCount(); ++i) {
        const core::vector3d<float>* coordinates =
            reinterpret_cast<core::vector3d<float>*>(texData + i * texStream->stride);
        const unsigned int cell = static_cast<unsigned int>(coordinates->Z * 255.0f);
        groups[cell].push_back(i);
    }

    int index = 0;
    for (std::map<unsigned int, std::vector<unsigned int> >::iterator it = groups.begin();
         it != groups.end(); ++it, ++index) {
        cells[index] =
            new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CustomSkyBoxSceneNode.cpp",
                 272, 1) std::vector<unsigned int>;
        *cells[index] = it->second;
    }

    if (cityNode) {
        mesh = cityNode->getMesh();
        buffer = mesh->getMeshBuffer(0);
        streams.reset(buffer->getVertexStreamsPointer());
        video::SVertexStream* stream = streams->findStream(video::EVA_POSITION);
        unsigned char* data =
            static_cast<unsigned char*>(stream->buffer->map(video::EBMA_WRITE_DISCARD)) + stream->offset;
        for (unsigned int i = 0; i < buffer->getConstVertexStreams()->getVertexCount(); ++i) {
            cityVertexHeights.push_back(
                *reinterpret_cast<core::vector2d<float>*>(data + i * stream->stride));
        }
        if (data)
            stream->buffer->unmap();
    }
    if (texData)
        texStream->buffer->unmap();
}

// Frees the 256 cell vectors at +0x134, then detaches and drops the two
// sky billboard nodes (ISceneNode subobject at +4, remove() is slot 26).
// The members and the ISceneNode base are destroyed afterwards.
CustomSkyBoxSceneNode::~CustomSkyBoxSceneNode()
{
    for (int i = 0; i < 256; ++i) {
        delete cells[i];
        cells[i] = 0;
    }
    if (sunNode) {
        sunNode->remove();
        sunNode->drop();
        sunNode = 0;
    }
    if (moonNode) {
        moonNode->remove();
        moonNode->drop();
        moonNode = 0;
    }
}

// When the city mesh exists and the state changes, rewrite every vertex Y
// of the city mesh's first mesh buffer (mapped position stream) as the
// saved original Y plus -0.25 at night or 0 by day. Driver option 16 is
// cleared for the update and restored afterwards. The vertex count is
// re-read through getVertexStreams() on every iteration.
void CustomSkyBoxSceneNode::setNightState(bool night)
{
    if (!cityNode || nightState == night)
        return;

    nightState = night;
    glitch::video::IVideoDriver* driver = GetVideoDriver();
    float offset = night ? -0.25f : 0.0f;
    bool savedOption = driver->getOption(16);
    driver->setOption(16, false);

    boost::intrusive_ptr<glitch::scene::IMesh> mesh = cityNode->getMesh();
    boost::intrusive_ptr<glitch::scene::IMeshBuffer> buffer = mesh->getMeshBuffer(0);
    boost::intrusive_ptr<glitch::video::CVertexStreams> streams = buffer->getVertexStreams();
    glitch::video::SVertexStream* stream =
        streams->getStream(glitch::video::EVA_POSITION, streams->getStreams(), streams->streamsEnd);
    unsigned char* data = static_cast<unsigned char*>(
        stream->buffer->map(glitch::video::EBMA_WRITE_DISCARD)) + stream->offset;

    for (unsigned int i = 0; i < buffer->getVertexStreams()->getVertexCount(); ++i) {
        reinterpret_cast<glitch::core::vector3d<float>*>(data + i * stream->stride)->Y =
            offset + cityVertexHeights[i].Y;
    }

    driver->setOption(16, savedOption);

    if (data)
        stream->buffer->unmap();
}
