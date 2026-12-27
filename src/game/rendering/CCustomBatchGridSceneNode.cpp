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
// too: the IViewCallback, SToProcess and SToDelete destructors, in and out through their weak
// vtables (declared COMDAT referrers). Their D2s are discarded.
//
// CreateCollisionsList is matched, but several of its helpers and statements are inferred or only steer
// the compiler. Each one has a comment; docs/matches/CreateCollisionsList-research.md lists them.
// The unit has one .bss with one section anchor, as in retail, so it needs -fno-data-sections.
//
// onRegisterSceneNode is the key function, so this file emits the class's vtable, VTT and
// construction vtables (uncredited; the linked vtable and VTT equal retail). They hold the weak
// destructors and the -12 thunks; nothing refers to the -24 thunks (kept_weak). The unit needs
// -finline-limit=200, or D0 takes in D1's body instead of calling it. CreateCollisionsList needs a limit
// of at least 186.
//
// removeCollisions depends on buildCollisions: GCC inlines the queue helpers as retail does
// only when a second function in the file uses them.
//
// The constructors call a local IPA clone of vector<bool>::push_back (value folded to
// false); pushBackFalse stands in for it in the same way (verified equal, uncredited).
//
// setReleased calls a local IPA clone of vector<SSegment*>::resize (size argument
// folded to 0); resizeSegmentsToZero stands in for it (a local extra whose linked
// bytes and relocations are verified equal to the clone's; uncredited). updateCells calls
// the clone for vector<vector2d<int> >, and resizeCellsToZero stands in for that one.
//
// Reconstructed from Miami retail assembly. Class view: offsets are those of the
// retail loads and stores; gaps are unobserved.

void operator delete(void*) throw();
void GlitchFree(void* pointer);
extern "C" float ceilf(float value);
extern "C" float floorf(float value);
extern "C" float cosf(float value);
extern "C" float sinf(float value);
extern "C" float acosf(float value);
extern "C" float sqrtf(float value);
extern "C" double sqrt(double value);
extern "C" void* memmove(void* target, const void* source, __SIZE_TYPE__ size);
extern "C" char* strstr(const char* text, const char* pattern);
extern "C" void* memset(void* destination, int value, __SIZE_TYPE__ size);
inline void* operator new(__SIZE_TYPE__, void* place) { return place; }
void* CustomAlloc(unsigned int size);
void* CustomAlloc(unsigned int size, const char* file, int line, int category);
inline void* operator new(__SIZE_TYPE__ size, const char* file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace std {
template <typename C> struct char_traits;
template <typename C, typename Traits, typename Allocator> class basic_string;
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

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

// Inferred: the root helper of the vector's length.
template <typename T>
inline T squareroot(T value) { return (T)sqrt((double)value); }
// Inferred: without a copy here, so that it is inlined late.
extern template float squareroot<float>(float);

template <typename T>
struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    bool operator==(const vector3d<T>& other) const { return X == other.X && Y == other.Y && Z == other.Z; }
    bool operator!=(const vector3d<T>& other) const { return X != other.X || Y != other.Y || Z != other.Z; }
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d<T> operator-() const { return vector3d<T>(-X, -Y, -Z); }
    vector3d<T> operator*(T scale) const { return vector3d<T>(X * scale, Y * scale, Z * scale); }
    bool operator<=(const vector3d<T>& other) const
    {
        return X <= other.X && Y <= other.Y && Z <= other.Z;
    }
    bool operator>=(const vector3d<T>& other) const
    {
        return X >= other.X && Y >= other.Y && Z >= other.Z;
    }
    T dotProduct(const vector3d<T>& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return squareroot(getLengthSQ()); }
    // The Miami fork's cross product operand order (see PhysicAttributes.cpp).
    vector3d<T> crossProduct(const vector3d<T>& other) const
    {
        return vector3d<T>(-other.Y * Z + other.Z * Y,
                           -other.Z * X + Z * other.X,
                           Y * -other.X + other.Y * X);
    }
    vector3d<T>& normalize();
    T X;
    T Y;
    T Z;
};

typedef vector3d<float> vector3df;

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
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
    void grab() { ++referenceCount; }
    bool drop() const;
};

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes*, SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(IAttributes*, SAttributeReadWriteOptions*);
    virtual ~IAttributeExchangingObject();
};

// Inline in the engine header. This file only inlines it and emits no copy of its own.
extern inline __attribute__((gnu_inline)) IAttributeExchangingObject::~IAttributeExchangingObject()
{
}
}

template <class T>
class ISharedMemoryBlockHeader {
public:
    int referenceCount;
};

namespace video {
class CMaterial;
class IVideoDriver;

enum E_BUFFER_READ_MAP_ACCESS { EBRMA_READ = 1 };
enum E_BUFFER_MAP_ACCESS { EBMA_READ_WRITE = 5 };

class IBuffer : public IReferenceCounted {
public:
    void* map(E_BUFFER_READ_MAP_ACCESS access) const;
    void* map(E_BUFFER_MAP_ACCESS access);
    void unmap() const
    {
        IBuffer* self = const_cast<IBuffer*>(this);
        const unsigned int count = self->mapState & 0x1F;
        if (count > 1) {
            self->mapState = (self->mapState & ~0x1F) | (count - 1);
        } else {
            if (self->flags & 0x20)
                self->unmapImpl();
            self->mapState = 0;
        }
    }

private:
    virtual void method12();
    virtual void method16();
    virtual void method20();
    virtual void method24();
    virtual void method28();
    virtual void method32();
    virtual void unmapImpl();                  // slot +36

    unsigned char unknown8[14];
    unsigned char flags;                       // +22
    unsigned char mapState;                    // +23, the map count in the low five bits
};

struct SVertexStream {
    IBuffer* buffer;                           // +0
    unsigned int offset;                       // +4
    unsigned char unknown8[6];
    unsigned short stride;                     // +14

    // The mapped vertices of a stream, for the lifetime of the object.
    struct SMapPositions {
        explicit SMapPositions(const SVertexStream& target)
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

        const SVertexStream* stream;
        char* data;
    };
};

// The stream records follow this header, the position stream first.
struct SVertexStreams {
    const SVertexStream* getPositionStream() const { return reinterpret_cast<const SVertexStream*>(this + 1); }
    unsigned char unknown0[20];
};

struct CPrimitiveStream {
    IBuffer* indexBuffer;                      // +0
    unsigned int indexOffset;                  // +4
    unsigned char unknown8[4];
    unsigned int firstVertex;                  // +12
};
}

namespace core {
template <typename T> class CMatrix4 {
public:
    void transformVect(vector3d<T>& out, const vector3d<T>& in) const
    {
        out.X = in.X * M[0] + in.Y * M[4] + in.Z * M[8] + M[12];
        out.Y = in.X * M[1] + in.Y * M[5] + in.Z * M[9] + M[13];
        out.Z = in.X * M[2] + in.Y * M[6] + in.Z * M[10] + M[14];
    }

private:
    T M[16];
    bool definitelyIdentityMatrix;
};
class quaternion;
template <typename T, memory::E_MEMORY_HINT Hint> class SAllocator;
typedef std::basic_string<char, std::char_traits<char>, SAllocator<char, memory::EMH_DEFAULT> > stringc;
}
}

namespace glitch {
namespace scene {
class CMeshBuffer : public IReferenceCounted {
public:
    video::SVertexStreams* vertexStreams;      // +8
    video::IBuffer* indexBuffer;               // +12
    unsigned int indexOffset;                  // +16
};
}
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

namespace boost {
// The mesh buffer handle takes the engine's inline grab().
template <> class intrusive_ptr<glitch::scene::CMeshBuffer> {
public:
    intrusive_ptr(glitch::scene::CMeshBuffer* p) : px(p)
    {
        if (px)
            px->grab();
    }
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            px->drop();
    }
    glitch::scene::CMeshBuffer* operator->() const { return px; }

private:
    glitch::scene::CMeshBuffer* px;
};
}

struct SSegmentExt;

namespace glitch {
namespace scene {
class ISceneNodeAnimator;
class SViewFrustum;
class ITriangleSelector;
class IMesh;

// Virtual slots in the order of the retail construction vtables of CCustomBatchGridSceneNode
// (return types simplified where nothing here depends on them).
class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    ISceneNode();
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void*) = 0;
    virtual int getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const core::stringc&);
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
};

class IMeshSceneNode : public ISceneNode {
public:
    IMeshSceneNode();
    virtual ~IMeshSceneNode();
    virtual void setNodeHierarchyAsShadowCaster(bool);
    virtual void setMesh(const boost::intrusive_ptr<IMesh>&) = 0;
    virtual void* getMesh() const = 0;
};

// The source geometry of a compiled batch segment.
struct SCompileInfo {
    const video::SVertexStreams* vertexStreams;   // +0
    const video::CPrimitiveStream* primitives;    // +4
};

class IMesh : public IReferenceCounted {
public:
    virtual void slot3(); virtual void slot4(); virtual void slot5();                  // placeholders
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
        // The named offset makes GCC load the segment array last, as createCollisions does.
        const int offset = (groups[range.group].firstSegment + range.index) * segmentStride;
        return reinterpret_cast<SSegment*>(segments + offset);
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

// A second view of the same mesh. CreateCollisions reads the segment array through both views, so
// GCC keeps two loads until RTL and orders them as retail does. The name is ours.
class CCompiledBatchMesh : public CBatchMesh {
public:
    SSegment* getCompiledSegment(int index)
    {
        const int offset = index * segmentStride;
        return reinterpret_cast<SSegment*>(segments + offset);
    }
};

class CBatchSceneNode : public IMeshSceneNode {
public:
    CBatchSceneNode();
    virtual ~CBatchSceneNode();
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual void onRegisterSceneNode();
    virtual void render(void*);
    virtual const core::aabbox3d<float>& getBoundingBox() const;
    virtual const core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual void* getMaterial(unsigned int) const;
    virtual unsigned int getMaterialCount() const;
    virtual int getType() const;
    virtual void setMesh(const boost::intrusive_ptr<IMesh>&);
    virtual void* getMesh() const;
    virtual void setup(bool, video::IVideoDriver*);
    virtual void postCompile();
    virtual void preRegisterSceneNode();
    virtual bool isSegmentVisible(const CBatchMesh::SSegment&);
    virtual void updateIndices(unsigned int, const boost::intrusive_ptr<video::IBuffer>&,
                               const boost::intrusive_ptr<const video::IBuffer>&);

    unsigned char unknown4[0x12c - 4];
    boost::intrusive_ptr<CBatchMesh> m_segments;   // +0x12c
    unsigned char unknown130[0x15c - 0x130];
    core::dimension2d<unsigned int> gridSize;  // +0x15c
    unsigned char unknown164[0x170 - 0x164];
    core::vector2d<float> gridOrigin;          // +0x170
    core::vector2d<float> gridExtent;          // +0x178
};

struct SGridCell {
    ~SGridCell()
    {
        if (data)
            GlitchFree(data);
    }
    void* data;
    int unknown4;
    int unknown8;
};

template <class Node, class Mesh> class CBatchGridSceneNodeTmpl : public Node {
public:
    CBatchGridSceneNodeTmpl(const core::dimension2d<unsigned int>& size, unsigned int first, int second);
    CBatchGridSceneNodeTmpl(const core::dimension2d<unsigned int>& size, unsigned int first, int second,
                            boost::intrusive_ptr<Mesh>& mesh);
    virtual ~CBatchGridSceneNodeTmpl()
    {
        delete[] gridCells;
        delete[] gridVisible;
    }
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual void onRegisterSceneNode();
    virtual int getType() const;
    virtual void postCompile();

    SGridCell* gridCells;                      // +0x180
    unsigned char* gridVisible;                // +0x184
};

// The engine's instantiation: its destructors are inlined here, but its own copies, vtable and
// construction vtables are not emitted by this file's model.
extern template class CBatchGridSceneNodeTmpl<CBatchSceneNode, CBatchMesh>;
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

class __node_alloc {
public:
    static void* _M_allocate(unsigned int& bytes);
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
    // The same step with a hint. Only SToProcess::in uses it: the hint gives its registers, and
    // updateTexturePool needs the step without one (see docs/matches/SToProcessIn-research.md).
    void _M_advance_hinted(int count)
    {
        int offset = count + _M_offset;
        _M_p += offset / 32;
        offset = offset % 32;
        if (__builtin_expect(offset < 0, 1)) {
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
    _Bit_iter advancedHinted(int count) const
    {
        _Bit_iter result = *this;
        result._M_advance_hinted(count);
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
    ~_Bvector_base()
    {
        if (_M_start._M_p) {
            const unsigned int bytes = (_M_end_of_storage._M_data - _M_start._M_p) * sizeof(unsigned int);
            if (bytes > 128)
                ::operator delete(_M_start._M_p);
            else
                std::__node_alloc::_M_deallocate(_M_start._M_p, bytes);
        }
    }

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
    T* begin() const { return _M_start; }
    T* end() const { return _M_finish; }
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
    void _M_clear_after_move();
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
    _Deque_iterator() : cur(0), first(0), last(0), node(0) {}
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

template <class T, class A = allocator<T> > class deque;

// Stands in for the retail clone of _Deque_base<void*>::_M_initialize_map, GCC's IPA
// specialisation with the element count 0 folded in.
void initializeEmptyDequeMap(deque<void*, allocator<void*> >* values);

template <class T, class A> class deque {
public:
    deque() : start(), finish(), map(0), mapSize(0) { initializeEmptyDequeMap(this); }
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

    iterator start;        // +0
    iterator finish;       // +16
    T** map;               // +32
    unsigned int mapSize;  // +36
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
    queue() : c() {}
    ~queue();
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
    bool isStreamed();
    int getPoolMaterialID();
    void resetStream(bool release);
};

typedef std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> > TextureVector;
typedef std::vector<glitch::core::position2d<int>, GameAllocator<glitch::core::position2d<int> > > SafeCellVector;
typedef std::vector<glitch::core::vector2d<int>, GameAllocator<glitch::core::vector2d<int> > > CellVector;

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
// instantiation as a weak copy here.
template <unsigned int N>
void buildTextureMatIdMap(std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >& textures,
                          CStreamTexture* (&map)[N])
{
    for (int i = 0; i < textures.size(); ++i)
        map[textures[i]->getPoolMaterialID()] = textures[i];
}

// Without the explicit instantiation GCC inlines it into updateTexturePool.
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

    unsigned char unknown0[144];
    void* m_userData;                          // +144
};

class b2World {
public:
    b2Body* CreateBody(const b2BodyDef* def);
    void DestroyBody(b2Body* body);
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
    ~Box2DUserInfo();
    static void Free(void* pointer);
    unsigned char unknown0[36];
};

typedef std::vector<b2Body*, GameAllocator<b2Body*> > BodyVector;

namespace std {
template <>
inline void vector<glitch::scene::CBatchMesh::SSegment*, GameAllocator<glitch::scene::CBatchMesh::SSegment*> >::push_back(
    glitch::scene::CBatchMesh::SSegment* const& value)
{
    if (_M_finish != _M_end_of_storage) {
        *_M_finish = value;
        ++_M_finish;
    } else {
        _M_insert_overflow(_M_finish, value, __true_type(), 1, true);
    }
}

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
    {
        indices[0] = a;
        indices[1] = b;
        indices[2] = c;
        indices[3] = d;
        facesUp = up;
    }
    ~SCollisionVertexIndex() {}
    unsigned short indices[4];                 // +0
    bool facesUp;                              // +8
};

typedef std::vector<SCollisionVertexIndex, GameAllocator<SCollisionVertexIndex> > CollisionVertexIndexVector;
typedef std::vector<unsigned int, GameAllocator<unsigned int> > TriangleVector;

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

// Steering: the estimate of the test decides the order of the blocks in CreateCollisionsList.
inline void* copyTrivial(const void* first, const void* last, void* result)
{
    const unsigned int bytes = (const char*)last - (const char*)first;
    return __builtin_expect(bytes != 0, 1) ? (char*)memmove(result, first, bytes) + bytes : result;
}

// STLport's growth of a vector of trivial elements. It is an ordinary member template, so that GCC inlines
// its only use after the early passes, as retail's register use needs.
template <class T, class A>
void vector<T, A>::_M_insert_overflow(T* position, const T& value, const __true_type&, unsigned int count,
                                      bool atEnd)
{
    const unsigned int oldSize = size();
    const unsigned int length = oldSize + max(count, oldSize);
    T* newStart = static_cast<T*>(CustomAlloc(length * sizeof(T)));
    T* newFinish = static_cast<T*>(copyTrivial(_M_start, position, newStart));
    for (; count > 0; --count)
        *newFinish++ = value;
    if (!atEnd)
        newFinish = static_cast<T*>(copyTrivial(position, _M_finish, newFinish));
    CustomFree(_M_start, 0);
    _M_start = newStart;
    _M_finish = newFinish;
    _M_end_of_storage = newStart + length;
}
// Steering: no copies here, so that the other functions of the file call these.
extern template void vector<b2Body*, GameAllocator<b2Body*> >::_M_insert_overflow(
    b2Body** position, b2Body* const& value, const __true_type&, unsigned int count, bool atEnd);
extern template void vector<glitch::scene::CBatchMesh::SSegment*, GameAllocator<glitch::scene::CBatchMesh::SSegment*> >::_M_insert_overflow(
    glitch::scene::CBatchMesh::SSegment** position, glitch::scene::CBatchMesh::SSegment* const& value, const __true_type&,
    unsigned int count, bool atEnd);
extern template void vector<CStreamTexture*, GameAllocator<CStreamTexture*> >::_M_insert_overflow(
    CStreamTexture** position, CStreamTexture* const& value, const __true_type&, unsigned int count, bool atEnd);

template <>
inline void vector<unsigned int, GameAllocator<unsigned int> >::push_back(const unsigned int& value)
{
    if (_M_finish != _M_end_of_storage) {
        *_M_finish = value;
        ++_M_finish;
    } else {
        _M_insert_overflow(_M_finish, value, __true_type(), 1, true);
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
    // The types that get a body. An own function, tested as one value by the caller, so that GCC does not
    // treat each comparison as an early return.
    bool isCollision() const
    {
        return type == 3 || type == 1 || type == 2 || type == 5 || type == 4 || type == 6 || type == 9 || type == 10;
    }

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

// The same clone for vector<vector2d<int> >::resize(0, value).
void resizeCellsToZero(std::vector<glitch::core::vector2d<int> >* list, const glitch::core::vector2d<int>& value);

// The same clone for vector<position2d<int> >::resize(0, value).
void resizePositionsToZero(std::vector<glitch::core::position2d<int> >* list,
                           const glitch::core::position2d<int>& value);

// How often a segment is held by loaded cells, and by cells loaded in this update.
struct SSegmentUse {
    unsigned char cells;
    unsigned char added;
};

// The begin and end of a cell's segment list.
struct SSegmentRange {
    explicit SSegmentRange(const SegmentList& list) : first(list.begin()), last(list.end()) {}
    glitch::scene::CBatchMesh::SSegment** first;
    glitch::scene::CBatchMesh::SSegment** last;
};

extern SegmentList segmentToProcess;
extern bool g_createCollisions;
// Name the section that -fdata-sections would use: the rest of this file's data shares one block.
bool g_forceStreamingSleep __attribute__((section(".data.g_forceStreamingSleep"))) = true;
extern std::queue<void*> gCollisionSegmentHandles;
extern std::queue<void*> g_criticalCollisions;
extern std::queue<void*> g_removedCollisionSegmentHandles;

namespace glf {
class Mutex {
public:
    Mutex();
    ~Mutex();
    void Lock();
    void Unlock();

private:
    unsigned char data[48];
};

class Thread {
public:
    static void Sleep(unsigned int milliseconds);
};
}

extern unsigned int g_collisionIterations;
extern glf::Mutex g_MutexRemovedCollision;
extern glf::Mutex gMutexCreateCollision;

// Stands in for the retail clone of vector<bool>::push_back(bool) with the value folded
// to false.
void pushBackFalse(std::vector<bool>* bits);

void DestroyCollisionCallback(int unused, void* handle, void* user);

// The materials of a cell, by pool material id.
typedef boost::intrusive_ptr<glitch::video::CMaterial> MaterialPtr;
typedef std::pair<int, MaterialPtr> MaterialRef;
typedef std::vector<MaterialRef> MaterialRefVector;

class CCustomBatchGridSceneNode;
void createCollisions(CCustomBatchGridSceneNode* node, glitch::core::vector3d<float>& position, float radius,
                      const glitch::core::aabbox3d<float>& box);
void removeCollisions(CCustomBatchGridSceneNode* node, glitch::core::vector3d<float>& position,
                      const glitch::core::aabbox3d<float>& bounds);

// Retail calls the destructors of these vectors out of line (weak copies elsewhere).
namespace std {
template <>
vector<glitch::core::vector2d<int> >::~vector();
template <>
vector<glitch::core::position2d<int> >::~vector();
template <>
vector<SegmentList, GameAllocator<SegmentList> >::~vector();
template <>
vector<MaterialRefVector>::~vector();
template <>
vector<MaterialRef>::~vector();
template <>
MaterialRef* allocator<MaterialRef>::allocate(unsigned int count, unsigned int& allocated);
}

// onRegisterSceneNode is the key function, so this file emits the vtable, the VTT and the
// construction vtables.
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

    // Queues each still-unvisited cell inside the grid and marks it visited.
    struct SToProcess : public IViewCallback {
        virtual __attribute__((used)) ~SToProcess() {}
        virtual __attribute__((used)) void in(int x, int y, int width, int height)
        {
            if (y < 0 || x < 0 || y >= height || x >= width)
                return;
            int index = width * y + x;
            if ((*visited)[index])
                return;
            *visited->begin().advancedHinted(index) = true;
            cells->push_back(glitch::core::vector2d<int>(x, y));
        }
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
        // Converts world coordinates to cells of the node.
        SViewRect(float x0, float y0, float x1, float y1, const CCustomBatchGridSceneNode& node)
            : X0(node.toCellX(x0)), Y0(node.toCellY(y0)), X1(node.toCellX(x1)), Y1(node.toCellY(y1)) {}
        SViewRect(float left, float top, float right, float bottom) : X0(left), Y0(top), X1(right), Y1(bottom) {}
        SViewRect(const SViewRect& other) : X0(other.X0), Y0(other.Y0), X1(other.X1), Y1(other.Y1) {}
        float X0;   // +0
        float Y0;   // +4
        float X1;   // +8
        float Y1;   // +0xc
    };

    // Visits the cells of view: out() for those also inside other, in() for the rest.
    // A header inline that retail keeps as a weak copy and updateCells calls out of line. GCC
    // inlines it there without `noinline`.
    __attribute__((used, noinline)) void SViewRectSub(const SViewRect& view, const SViewRect& other,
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
    // Implicit in retail: weak, with D0 and the four virtual-base thunks.
    virtual __attribute__((used)) ~CCustomBatchGridSceneNode() {}

    bool IsAllDoneLoading();
    virtual void onRegisterSceneNode();
    void updateBillboards();
    void buildMaterialList();
    void setLoaded(int x, int y);
    void setReleased(int x, int y);
    bool doStream(glitch::scene::CBatchMesh::SSegment* segment);
    bool doRelease(void* segment) const;
    void CreateCollisions(void* segment);
    static void CreateCollisionsList(const glitch::scene::SCompileInfo& info,
                                     glitch::scene::CBatchMesh::SSegment* segment, SSegmentExt* ext,
                                     const glitch::core::CMatrix4<float>& transform);
    static void CreateCollisions(const glitch::core::vector3d<float>& a, const glitch::core::vector3d<float>& b,
                                 const glitch::core::vector3d<float>& c, bool oneSided, void* data,
                                 BodyVector* bodies, const glitch::core::vector3d<float>& d, int triangle,
                                 bool sensor);
    void updateCells(glitch::core::vector3d<float>& position, float radius, float margin);
    void updateTexturePool(const glitch::scene::SViewFrustum* frustum, glitch::core::vector3d<float>& position,
                           float radius, float margin, float unused, TextureVector& textures,
                           TextureVector& streams);

    // The extra call level decides the order of the spill slots in updateCells.
    float scaleX(float x) const { return (x - gridOrigin.X) * gridSize.Width / gridExtent.X; }
    float scaleY(float y) const { return (y - gridOrigin.Y) * gridSize.Height / gridExtent.Y; }
    float toCellX(float x) const { return scaleX(x); }
    float toCellY(float y) const { return scaleY(y); }

    // Converts all four world coordinates before it builds the rectangle.
    SViewRect getCells(float x0, float y0, float x1, float y1) const
    {
        return SViewRect(toCellX(x0), toCellY(y0), toCellX(x1), toCellY(y1));
    }

    const SegmentList& getCell(int x, int y) const
    {
        return reinterpret_cast<const SegmentList*>(gridCells)[x * gridSize.Height + y];
    }
    // The extra call level decides the registers of the cell coordinates in updateTexturePool.
    unsigned int cellIndex(const glitch::core::position2d<int>& cell) const
    {
        return cell.Y * gridSize.Width + cell.X;
    }
    MaterialRefVector& getMaterials(const glitch::core::position2d<int>& cell)
    {
        return materials[cellIndex(cell)];
    }
    SSegmentUse& getUse(int segment) const { return reinterpret_cast<SSegmentUse*>(gridVisible)[segment]; }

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
template <>
void vector<MaterialRefVector>::push_back(const MaterialRefVector& value);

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
extern template void insertOverflow(vector<MaterialRef>& list, MaterialRef* position,
                                    const MaterialRef& value, unsigned int count);

template <>
inline void vector<MaterialRef>::_M_insert_overflow_aux(MaterialRef* position, const MaterialRef& value,
                                                          const __false_type&, unsigned int count, bool atEnd)
{
    insertOverflow(*this, position, value, count);
}
}

// The destructors of the file's vectors stay out of line: retail refers to weak copies of other files.
extern template std::vector<glitch::core::vector2d<int>, GameAllocator<glitch::core::vector2d<int> > >::~vector();
extern template std::vector<glitch::scene::CBatchMesh::SSegment*,
                            GameAllocator<glitch::scene::CBatchMesh::SSegment*> >::~vector();
extern template std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >::~vector();
extern template std::vector<glitch::core::position2d<int>, GameAllocator<glitch::core::position2d<int> > >::~vector();

namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

std::queue<void*> gCollisionSegmentHandles;
std::queue<void*> g_collisionsWaiting;
std::queue<void*> g_createdCollisions;
glf::Mutex gMutexCreateCollision;
std::queue<void*> g_removedCollisionSegmentHandles;
glf::Mutex g_MutexRemovedCollision;
CellVector cellToProcess;
CellVector cellToDelete;
SegmentList segmentToProcess;
TextureVector safeTextures;
SafeCellVector newSafeCells;
std::queue<void*> g_criticalCollisions;

// Uncredited stand-in (local_extras) for the growth clone of newSafeCells. The retail body is not
// reproduced.
void insertSafeCellOverflow(glitch::core::position2d<int>*, const glitch::core::position2d<int>&, unsigned int, bool)
{
}

// Whether a segment needs a collision body: it has a body definition, no body yet and a type that gets one.
bool isCollisionSegment(CCustomBatchGridSceneNode* node, void* segment)
{
    SSegmentExt* ext = node->m_segments->getSegment(reinterpret_cast<int>(segment))->ext;
    return g_createCollisions && ext && ext->body && ext->body->bodies.size() == 0 && ext->isCollision();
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

            glitch::video::SVertexStream::SMapPositions vertices(*buffer->vertexStreams->getPositionStream());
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

// The corners of a collision triangle, or of a quad when the index of the corner d is set. The
// order of the members is inferred from the operand order of the corner comparisons in retail.
struct SCollisionQuad {
    glitch::core::vector3df a;
    glitch::core::vector3df c;
    glitch::core::vector3df b;
    glitch::core::vector3df d;
};

// One index of a mapped index buffer. Inferred: no retail symbol shows this function. Retail
// scales every index on its own and keeps the address, which needs an index parameter and a
// result of reference type.
inline const unsigned short& indexAt(const unsigned char* indices, int index)
{
    return reinterpret_cast<const unsigned short*>(indices)[index];
}

// The vertex indices of the corners. Inferred: no retail symbol shows this type.
struct SCollisionIndices {
    // Inferred: the indices relative to the first vertex.
    void setRelative(unsigned int firstVertex)
    {
        const unsigned short base = firstVertex;
        relativeA = a - base;
        relativeB = b - base;
        relativeC = c - base;
        const unsigned short index = d;
        relativeD = index;
        if (index != 0xffff)
            relativeD = index - firstVertex;
    }
    unsigned short a;
    unsigned short b;
    unsigned short c;
    unsigned short d;
    unsigned short relativeA;
    unsigned short relativeB;
    unsigned short relativeC;
    unsigned short relativeD;
    // Steering: set and tested in the search loop. A direct test of d is threaded too early.
    bool isQuad;
};

// Steering: its inlined constructor leaves a label, which keeps the push_back in a block of its own.
struct EmptyScope {
    EmptyScope() {}
};

// Reads the indices of a triangle and transforms its corners. Inferred: no retail symbol shows this
// helper. A template whose copy belongs to another translation unit, so that it is inlined late. The
// index d is cleared first: the order of the first uses decides the order of GCC's scalar names.
template <class TIndices>
inline void readTriangle(SCollisionQuad& quad, TIndices& ids, const unsigned char* indices, int first,
                         const unsigned char* vertices, const glitch::video::SVertexStreams* streams,
                         const glitch::core::CMatrix4<float>& transform)
{
    using glitch::core::vector3df;
    ids.d = 0xffff;
    ids.a = indexAt(indices, first);
    ids.b = indexAt(indices, first + 1);
    ids.c = indexAt(indices, first + 2);
    transform.transformVect(quad.a, *reinterpret_cast<const vector3df*>(vertices + indexAt(indices, first) * streams->getPositionStream()->stride));
    transform.transformVect(quad.b, *reinterpret_cast<const vector3df*>(vertices + indexAt(indices, first + 1) * streams->getPositionStream()->stride));
    transform.transformVect(quad.c, *reinterpret_cast<const vector3df*>(vertices + indexAt(indices, first + 2) * streams->getPositionStream()->stride));
}

extern template void readTriangle<SCollisionIndices>(SCollisionQuad&, SCollisionIndices&, const unsigned char*, int,
                                                     const unsigned char*, const glitch::video::SVertexStreams*,
                                                     const glitch::core::CMatrix4<float>&);

// The angle in degrees between two sides whose lengths are known. Inferred: no retail symbol shows
// this helper. A template whose copy belongs to another translation unit, so that it is inlined late.
template <typename T>
inline T getAngleBetween(const glitch::core::vector3d<T>& a, const glitch::core::vector3d<T>& b, const T& lengthA,
                         const T& lengthB)
{
    return acosf(a.dotProduct(b) / (lengthA * lengthB)) * (180.0f / 3.14159265f);
}

extern template float getAngleBetween<float>(const glitch::core::vector3df&, const glitch::core::vector3df&,
                                             const float&, const float&);

// Whether one of the angles between neighbouring sides of a quad is closer than the tolerance to 0 or
// 180 degrees. Inferred: no retail symbol shows this helper.
// Steering: without the attribute the call moves the estimate of the test in front of it.
__attribute__((pure))
static inline bool isThinQuad(const glitch::core::vector3df& sideAB, const glitch::core::vector3df& sideBC,
                              const glitch::core::vector3df& sideCD, const glitch::core::vector3df& sideDA,
                              float tolerance)
{
    glitch::core::vector3df sides[4];
    float lengths[4];
    sides[0] = sideAB;
    sides[1] = sideBC;
    sides[2] = sideCD;
    sides[3] = sideDA;
    lengths[0] = sides[0].getLength();
    lengths[1] = sides[1].getLength();
    lengths[2] = sides[2].getLength();
    lengths[3] = sides[3].getLength();
    int k = 0;
    do {
        int next = (k + 1) % 4;
        const float angle = getAngleBetween(sides[k], sides[next], lengths[k], lengths[next]);
        if (angle <= tolerance || angle >= 180.0f - tolerance)
            return true;
    } while (++k < 4);
    return false;
}

// The sine of the angle between the plane of a triangle and the line from its center to a corner.
// Inferred: no retail symbol shows this helper.
static inline float getPlaneOffset(const glitch::core::vector3df& corner, const glitch::core::vector3df& center,
                                   const glitch::core::vector3df& normal)
{
    return (corner - center).normalize().dotProduct(normal);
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

    const glitch::video::CPrimitiveStream* primitives = info.primitives;
    const unsigned char* indices =
        static_cast<const unsigned char*>(primitives->indexBuffer->map(glitch::video::EBRMA_READ)) +
        primitives->indexOffset;
    const glitch::video::SVertexStreams* streams = info.vertexStreams;
    const unsigned char* vertices = static_cast<const unsigned char*>(
        streams->getPositionStream()->buffer->map(glitch::video::EBRMA_READ)) + streams->getPositionStream()->offset;
    const unsigned int firstVertex = info.primitives->firstVertex;
    const int count = segment->endIndex / 3 - segment->firstIndex / 3;

    vector3df normal;
    // Inferred: declared in front of merged. That gives retail's operand order in the push_back.
    SCollisionIndices ids;
    {
        TriangleVector merged;
        for (int i = 0; i < count; ++i) {
            bool isMerged = false;
            for (unsigned int k = 0; k < merged.size(); ++k) {
                if (static_cast<int>(merged[k]) == i) {
                    isMerged = true;
                    break;
                }
            }
            if (isMerged)
                continue;

            SCollisionQuad quad;
            readTriangle(quad, ids, indices, i * 3, vertices, streams, transform);

            vector3df ab = quad.b - quad.a;
            vector3df ac = quad.c - quad.a;
            vector3df bc = quad.c - quad.b;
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

            int j;
            bool found = false;
            if (i < count - 1) {
                vector3df center;
                center = (quad.a + quad.b + quad.c) * (1.0f / 3.0f);
                for (j = i + 1; j < count; ++j) {
                    vector3df p;
                    vector3df q;
                    vector3df r;
                    transform.transformVect(p, *reinterpret_cast<const vector3df*>(vertices + indexAt(indices, j * 3) * streams->getPositionStream()->stride));
                    transform.transformVect(q, *reinterpret_cast<const vector3df*>(vertices + indexAt(indices, j * 3 + 1) * streams->getPositionStream()->stride));
                    transform.transformVect(r, *reinterpret_cast<const vector3df*>(vertices + indexAt(indices, j * 3 + 2) * streams->getPositionStream()->stride));

                    // Inferred from the stack slots: d first takes the corner of the other triangle that is not on the common side,
                    // when both triangles are coplanar.
                    if ((quad.c == r && quad.a == p) || (quad.c == p && quad.a == r)) {
                        const float side = getPlaneOffset(q, center, normal);
                        if (side > -0.05f && side < 0.05f) {
                            ids.d = indexAt(indices, j * 3 + 1);
                            quad.d = q;
                        }
                    } else if ((quad.a == p && quad.b == q) || (quad.a == q && quad.b == p)) {
                        const float side = getPlaneOffset(r, center, normal);
                        if (side > -0.05f && side < 0.05f) {
                            ids.d = indexAt(indices, j * 3 + 2);
                            quad.d = r;
                        }
                    } else if ((quad.b == q && quad.c == r) || (quad.b == r && quad.c == q)) {
                        const float side = getPlaneOffset(p, center, normal);
                        if (side > -0.05f && side < 0.05f) {
                            ids.d = indexAt(indices, j * 3);
                            quad.d = p;
                        }
                    }
                    if (ids.d != 0xffff) {
                        const vector3df other = quad.d;
                        const unsigned short index = ids.d;
                        ids.d = 0xffff;
                        // Barycentric coordinates of the corner: the quad is convex when exactly one
                        // of them is negative.
                        const float scale = 1.0f / (ab.X * ac.Y - ab.Y * ac.X);
                        const float wa = ((other.X - quad.b.X) * (quad.b.Y - quad.c.Y) - (quad.b.X - quad.c.X) * (other.Y - quad.b.Y)) * scale;
                        const float wb = ((other.X - quad.c.X) * (quad.c.Y - quad.a.Y) - (quad.c.X - quad.a.X) * (other.Y - quad.c.Y)) * scale;
                        const float wc = ((other.X - quad.a.X) * (quad.a.Y - quad.b.Y) - (quad.a.X - quad.b.X) * (other.Y - quad.a.Y)) * scale;
                        if (wa < -0.01f) {
                            if (!(wb < 0.01f || wc < 0.01f)) {
                                quad.d = quad.c;
                                ids.d = ids.c;
                                quad.c = other;
                                ids.c = index;
                            }
                        } else if (wb < -0.01f) {
                            if (!(wa < 0.01f || wc < 0.01f)) {
                                ids.d = index;
                            }
                        } else if (wc < -0.01f) {
                            if (!(wb < 0.01f || wa < 0.01f)) {
                                quad.d = quad.c;
                                ids.d = ids.c;
                                quad.c = quad.b;
                                ids.c = ids.b;
                                quad.b = other;
                                ids.b = index;
                            }
                        }
                    }
                    // Steering: the test through a member.
                    ids.isQuad = ids.d != 0xffff;
                    if (ids.isQuad) {
                        found = true;
                        break;
                    }
                }
            } else {
                j = 0;
            }

            // The four sides stand before the test of ids.d. This is inferred from the retail listing:
            // it keeps the join from being threaded until after the tree sink pass. The two tests of
            // ids.d are inferred too; retail has one copy of the code for each outcome.
            const vector3df sideAB = quad.b - quad.a;
            const vector3df sideBC = quad.c - quad.b;
            const vector3df sideCD = quad.d - quad.c;
            const vector3df sideDA = quad.a - quad.d;
            if (ids.d != 0xffff) {
                EmptyScope scope;
                merged.push_back(j);
            }
            if (ids.d != 0xffff) {
                if (isThinQuad(sideAB, sideBC, sideCD, sideDA, 2.0f))
                    continue;
            } else {
                // Steering: never true, and leaves no code. It keeps the head of the triangle arm in a
                // block of its own until the late jump threading.
                if (__builtin_expect(found, false))
                    continue;
                const float shortest = std::min(abSquare, std::min(acSquare, bcSquare));
                const float longest = std::max(abSquare, std::max(acSquare, bcSquare));
                float middle;
                const float ab = abSquare;
                const float bc = bcSquare;
                if (ab > shortest && ab < longest)
                    middle = abSquare;
                else if (bc > shortest && bc < longest)
                    middle = bcSquare;
                else
                    middle = acSquare;
                // Written out: retail adds the operands in source order, which a helper does not keep.
                if (acosf((middle + longest - shortest) / (2.0f * sqrtf(middle) * sqrtf(longest))) * (180.0f / 3.14159265f) <= 2.0f)
                    continue;
                if (acosf((shortest + middle - longest) / (2.0f * sqrtf(shortest) * sqrtf(middle))) * (180.0f / 3.14159265f) >= 178.0f)
                    continue;
            }

            ids.setRelative(firstVertex);
            CollisionVertexIndexVector& vertexIndices = ext->vertexIndices;
            // The count stands in both arms. Inferred from the reload registers and the two separate
            // push_back tails of the retail listing (0x2d2640 to 0x2d2872).
            if (normal.Z <= -0.17364822f) {
                vertexIndices.push_back(SCollisionVertexIndex(ids.relativeA, ids.relativeB, ids.relativeC, ids.relativeD, false));
                ++countcol;
            } else if (normal.Z >= 0.17364822f) {
                vertexIndices.push_back(SCollisionVertexIndex(ids.relativeA, ids.relativeB, ids.relativeC, ids.relativeD, true));
                ++countcol;
            }
        }
    }

    if (vertices)
        streams->getPositionStream()->buffer->unmap();
    if (indices)
        primitives->indexBuffer->unmap();
}

// Builds one body per collision triangle, or quad, of a segment from the vertex positions of
// its mesh buffer.
void CCustomBatchGridSceneNode::CreateCollisions(void* segment)
{
    typedef glitch::core::vector3d<float> vector3df;
    glitch::scene::CBatchMesh* mesh = m_segments.get();
    SSegmentExt* collision = static_cast<glitch::scene::CCompiledBatchMesh*>(mesh)
                                 ->getCompiledSegment(reinterpret_cast<int>(segment))->ext;
    glitch::scene::CBatchMesh::SSegment* source = mesh->getSourceSegment(segment);
    const glitch::scene::CBatchMesh::SRange& range = source->reference->ranges[source->index];
    boost::intrusive_ptr<glitch::scene::CMeshBuffer> meshBuffer(mesh->groups[range.group].meshBuffer);

    glitch::video::SVertexStreams* streams = meshBuffer->vertexStreams;
    const glitch::video::SVertexStream* positions = streams->getPositionStream();
    const unsigned char* indices = static_cast<const unsigned char*>(
        meshBuffer->indexBuffer->map(glitch::video::EBRMA_READ)) + meshBuffer->indexOffset;
    const unsigned char* vertices = static_cast<const unsigned char*>(
        positions->buffer->map(glitch::video::EBRMA_READ)) + positions->offset;
    const int firstVertex = source->firstVertex;

    // The explicit test halves the frequency of the loop, which decides the registers.
    if (collision->vertexIndices.size() > 0) {
        for (int i = 0; static_cast<unsigned int>(i) < collision->vertexIndices.size(); ++i) {
            const SCollisionVertexIndex& triangle = collision->vertexIndices[i];
            vector3df a = *reinterpret_cast<const vector3df*>(
                vertices + (triangle.indices[0] + firstVertex) * positions->stride);
            vector3df b = *reinterpret_cast<const vector3df*>(
                vertices + (triangle.indices[1] + firstVertex) * positions->stride);
            vector3df c = *reinterpret_cast<const vector3df*>(
                vertices + (triangle.indices[2] + firstVertex) * positions->stride);
            vector3df d(0.0f, 0.0f, 0.0f);
            if (triangle.indices[3] != 0xffff)
                d = *reinterpret_cast<const vector3df*>(
                    vertices + (triangle.indices[3] + firstVertex) * positions->stride);
            CreateCollisions(a, b, c, triangle.facesUp, segment, &collision->body->bodies, d, i,
                             collision->getType() == 9 || collision->getType() == 10);
        }
    }

    if (vertices)
        streams->getPositionStream()->buffer->unmap();
    if (indices)
        meshBuffer->indexBuffer->unmap();
}

// Billboards are refreshed only while collision creation is enabled.
void CCustomBatchGridSceneNode::onRegisterSceneNode()
{
    if (g_createCollisions)
        updateBillboards();
    glitch::scene::CBatchGridSceneNodeTmpl<glitch::scene::CBatchSceneNode,
                                           glitch::scene::CBatchMesh>::onRegisterSceneNode();
}

// The game's view of the segment pool: a strided array whose entries end in the
// extension pointer.
struct SSegmentPool {
    unsigned char unknown0[8];
    char* entries;                             // +8
    unsigned char unknown12[100];
    int stride;                                // +112
};

inline SSegmentExt* getSegmentExt(glitch::scene::CBatchMesh* mesh, void* handle)
{
    SSegmentPool* pool = reinterpret_cast<SSegmentPool*>(mesh);
    return reinterpret_cast<glitch::scene::CBatchMesh::SSegment*>(
               pool->entries + reinterpret_cast<int>(handle) * pool->stride)->ext;
}

// Destroys the bodies of queued released segments that no longer touch bounds.
void removeCollisions(CCustomBatchGridSceneNode* node, glitch::core::vector3d<float>& position,
                      const glitch::core::aabbox3d<float>& bounds)
{
    g_MutexRemovedCollision.Lock();
    const glitch::core::aabbox3d<float> box = bounds;
    const unsigned int count = g_removedCollisionSegmentHandles.size();
    for (int i = 0; static_cast<unsigned int>(i) < std::min(g_collisionIterations, count); ++i) {
        void* handle = g_removedCollisionSegmentHandles.front();
        g_removedCollisionSegmentHandles.pop();
        glitch::scene::CBatchMesh* mesh = node->m_segments.get();
        if (mesh->getSourceSegment(handle)->bounds->intersectsWithBox(box))
            continue;
        SSegmentExt* ext = getSegmentExt(mesh, handle);
        if (ext && ext->body && ext->body->bodies.size()) {
            b2World* world = PhysicAttributes::s_world;
            for (int j = 0; static_cast<unsigned int>(j) < ext->body->bodies.size(); ++j) {
                b2Body* body = ext->body->bodies[j];
                Box2DUserInfo* info = static_cast<Box2DUserInfo*>(body->m_userData);
                if (info) {
                    info->~Box2DUserInfo();
                    Box2DUserInfo::Free(info);
                }
                body->m_userData = 0;
                world->DestroyBody(body);
            }
            ext->body->bodies.resize(0, 0);
        }
    }
    g_MutexRemovedCollision.Unlock();
}

void resizeCellsToZero(std::vector<glitch::core::vector2d<int> >* list, const glitch::core::vector2d<int>& value)
{
    glitch::core::vector2d<int>* start = list->_M_start;
    glitch::core::vector2d<int>* finish = list->_M_finish;
    unsigned int size = finish - start;
    if (0 < size) {
        if (finish != start)
            list->_M_finish = start;
    } else {
        list->_M_fill_insert(finish, 0, value);
    }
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

// Stands in for the retail clone of std::allocator<void*>::allocate with one node's size
// folded in.
__attribute__((noinline)) void** allocateDequeNode(unsigned int* allocator)
{
    unsigned int bytes = 128;
    return static_cast<void**>(std::__node_alloc::_M_allocate(bytes));
}

namespace std {
void initializeEmptyDequeMap(deque<void*, allocator<void*> >* values)
{
    values->mapSize = 8;
    values->map = reinterpret_cast<allocator<void**>*>(&values->map)->allocate(values->mapSize, 0);
    void*** const node = values->map + (values->mapSize - 1) / 2;
    *node = allocateDequeNode(&values->mapSize);
    values->start.setNode(node);
    values->finish.setNode(node);
    values->start.cur = values->start.first;
    values->finish.cur = values->finish.first;
}
}

// A named array, because retail keeps this string apart from the file's other literal.
static const char kAtlasName[] = "atlas";

// Lists the materials of each cell by material index, once per cell. Only materials whose
// first texture has "atlas" in its name are listed.
void CCustomBatchGridSceneNode::buildMaterialList()
{
    boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh(m_segments);
    for (unsigned int y = 0; y < gridSize.Height; ++y) {
        for (unsigned int x = 0; x < gridSize.Width; ++x) {
            MaterialRefVector list;
            materials.push_back(list);
            std::map<int, MaterialPtr> found;
            const SegmentList& cell = reinterpret_cast<SegmentList*>(gridCells)[x * gridSize.Height + y];
            const SSegmentRange range(cell);
            for (glitch::scene::CBatchMesh::SSegment** it = range.first; it != range.last; ++it) {
                glitch::scene::CBatchMesh::SSegment* segment =
                    mesh->getSourceSegment(reinterpret_cast<void*>((*it)->index));
                int index = segment->reference->ranges[segment->index].group;
                if (found.find(index) == found.end()) {
                    MaterialPtr material = mesh->getMaterial(index);
                    if (material) {
                        if (material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0) != 0xffff) {
                            boost::intrusive_ptr<glitch::video::ITexture> texture;
                            material->getParameter(
                                material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0), 0, texture);
                            if (texture && strstr(texture->name.c_str(), kAtlasName)) {
                                materials[materials.size() - 1].push_back(MaterialRef(index, material));
                                found[index] = material;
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

// Builds the body of a loaded segment that has none yet.
static void createSegmentBody(CCustomBatchGridSceneNode* node, glitch::scene::CBatchMesh::SSegment* segment,
                              void* handle)
{
    SSegmentExt* ext = node->m_segments->getSegment(reinterpret_cast<int>(handle))->ext;
    if (ext && ext->body && ext->body->bodies.size() == 0
        && (ext->getType() == 1 || ext->getType() == 3 || ext->getType() == 2 || ext->getType() == 5
            || ext->getType() == 4 || ext->getType() == 6 || ext->getType() == 9 || ext->getType() == 10)) {
        if (ext->getType() == 6 || ext->getType() == 9 || ext->getType() == 10) {
            node->CreateCollisions(reinterpret_cast<void*>(segment->index));
        } else if (ext->body) {
            b2Body* body = PhysicAttributes::s_world->CreateBody(&ext->body->bodyDef);
            body->CreateShape(ext->body->shape);
            ext->body->bodies.push_back(body);
            if (ext->getType() == 3 || ext->getType() == 2 || ext->getType() == 5) {
                ext->Restore();
                segment->active = true;
            }
        }
    }
}

// Builds the bodies of the queued segments that lie inside box. Segments that are not
// loaded yet go back to the end of the queue; limited caps the segments per call.
void buildCollisions(CCustomBatchGridSceneNode* node, std::queue<void*>& segments,
                     const glitch::core::aabbox3d<float>& box, bool limited)
{
    unsigned int count = segments.size();
    if (limited && count > g_collisionIterations)
        count = std::min(count, g_collisionIterations);

    for (int i = 0; static_cast<unsigned int>(i) < count; ++i) {
        void* handle = segments.front();
        segments.pop();
        glitch::scene::CBatchMesh::SSegment* segment = node->m_segments->getSourceSegment(handle);
        if (!segment->bounds->intersectsWithBox(box))
            continue;
        if (isCollisionSegment(node, handle)) {
            if (!isSegmentLoaded(node, handle) || !segment->bounds->intersectsWithBox(box))
                segments.push(handle);
            else
                createSegmentBody(node, segment, handle);
        }
    }
}

// Builds collisions around position: queued segments within half of radius are moved to
// the critical queue, which is processed without a limit.
void createCollisions(CCustomBatchGridSceneNode* node, glitch::core::vector3d<float>& position, float radius,
                      const glitch::core::aabbox3d<float>& box)
{
    if (g_createCollisions) {
        gMutexCreateCollision.Lock();
        const float half = radius * 0.5f;
        const glitch::core::vector3d<float> minEdge(position.X - half, position.Y - half, position.Z - half);
        const glitch::core::vector3d<float> maxEdge(position.X + half, position.Y + half, position.Z + half);
        const glitch::core::aabbox3d<float> area(minEdge, maxEdge);
        const unsigned int count = gCollisionSegmentHandles.size();
        for (int i = 0; static_cast<unsigned int>(i) < count; ++i) {
            void* handle = gCollisionSegmentHandles.front();
            gCollisionSegmentHandles.pop();
            glitch::scene::CBatchMesh::SSegment* segment = node->m_segments->getSourceSegment(handle);
            if (isCollisionSegment(node, handle) && isSegmentLoaded(node, handle)
                && segment->bounds->intersectsWithBox(area))
                g_criticalCollisions.push(handle);
            else
                gCollisionSegmentHandles.push(handle);
        }
        buildCollisions(node, g_criticalCollisions, area, false);
        buildCollisions(node, gCollisionSegmentHandles, box, true);
        gMutexCreateCollision.Unlock();
    }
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

// Queues a segment for collision creation and, while streaming is forced to sleep, sleeps for 5 ms on
// every third call. It is defined before CreateCollisionCallback, unlike in retail's address order. GCC
// inlines the queue's push into the newer of the two callbacks last, and only the other one is expanded
// after the static initializer, which gives this counter its place in .bss.
void CreateCollisionCallbackWithSleep(int unused, void* handle, void* user)
{
    static int count;
    if (__builtin_expect(g_createCollisions, 0))
        gCollisionSegmentHandles.push(handle);
    if (++count > 2 && __builtin_expect(g_forceStreamingSleep, 0)) {
        count = 0;
        glf::Thread::Sleep(5);
    }
}

// Segment handles are queued only while collision creation is enabled.
void CreateCollisionCallback(int unused, void* handle, void* user)
{
    if (__builtin_expect(g_createCollisions, 0))
        gCollisionSegmentHandles.push(handle);
}

// Queues a segment for collision creation when its collision type needs it. A segment of type
// 2 also joins the segments of the last loaded cell. The null test is repeated in each condition;
// that decides the predicted frequencies and with them the registers.
bool CCustomBatchGridSceneNode::doStream(glitch::scene::CBatchMesh::SSegment* segment)
{
    SSegmentExt* collision = m_segments->getSegment(segment->index)->ext;
    if (collision && collision->getType() == 2) {
        const int width = gridSize.Width;
        const int x = lastLoadedX;
        const int y = lastLoadedY;
        if (x != 0xffff && y != 0xffff) {
            CreateCollisionCallback(0, reinterpret_cast<void*>(segment->index), 0);
            cellSegments[y * width + x].push_back(segment);
        }
    }
    if (collision
        && (collision->getType() == 8 || collision->getType() == 7 || collision->getType() == 6
            || collision->getType() == 9 || collision->getType() == 10 || collision->getType() == 3
            || collision->getType() == 5 || collision->getType() == 4)) {
        CreateCollisionCallback(0, reinterpret_cast<void*>(segment->index), 0);
        return true;
    }
    if (collision && collision->body && collision->body->bodies.size() == 0 && collision->getType() == 1)
        CreateCollisionCallback(0, reinterpret_cast<void*>(segment->index), 0);
    return segment->active;
}

// Loads the cells that came into view since the last position and releases those that
// are now further away than radius plus margin.
// A header inline that retail keeps as a weak copy.
inline void CCustomBatchGridSceneNode::updateCells(
    glitch::core::vector3d<float>& position, float radius, float margin)
{
    typedef glitch::core::vector2d<int> Cell;
    resizeCellsToZero(&cellsToProcess, Cell(0, 0));
    resizeCellsToZero(&cellsToDelete, Cell(0, 0));

    const SViewRect view(position.X - radius, position.Y - radius, position.X + radius,
                         position.Y + radius, *this);
    const SViewRect last(getCells(lastPosition.X - radius, lastPosition.Y - radius, lastPosition.X + radius,
                                  lastPosition.Y + radius));
    const SViewRect inner(view);
    SViewRectSub(inner, last, toProcess, gridSize.Width, gridSize.Height);

    radius += margin;
    const SViewRect outerView(position.X - radius, position.Y - radius, position.X + radius,
                              position.Y + radius, *this);
    const SViewRect outerLast(getCells(lastPosition.X - radius, lastPosition.Y - radius,
                                       lastPosition.X + radius, lastPosition.Y + radius));
    const SViewRect outer(outerView);
    SViewRectSub(outerLast, outer, toDelete, gridSize.Width, gridSize.Height);

    if (cellsToProcess.size() == 0 && cellsToDelete.size() == 0)
        return;

    for (unsigned int i = 0; i < cellsToProcess.size(); ++i) {
        const Cell cell = cellsToProcess[i];
        setLoaded(cell.X, cell.Y);
        const SSegmentRange range(getCell(cell.X, cell.Y));
        for (glitch::scene::CBatchMesh::SSegment** it = range.first; it != range.last; ++it) {
            if (doStream(*it)) {
                const int index = (*it)->index;
                ++getUse(index).cells;
                ++getUse(index).added;
            }
        }
    }

    for (unsigned int i = 0; i < cellsToDelete.size(); ++i) {
        const Cell cell = cellsToDelete[i];
        setReleased(cell.X, cell.Y);
        const SSegmentRange range(getCell(cell.X, cell.Y));
        for (glitch::scene::CBatchMesh::SSegment** it = range.first; it != range.last; ++it) {
            const int index = (*it)->index;
            if (doRelease(reinterpret_cast<void*>(index)) && getUse(index).cells == 1 && getUse(index).added == 0)
                getUse(index).cells = 0;
            else if (getUse(index).cells != 0)
                --getUse(index).cells;
        }
    }

    for (unsigned int i = 0; i < cellsToProcess.size(); ++i) {
        const Cell& cell = cellsToProcess[i];
        const SSegmentRange range(getCell(cell.X, cell.Y));
        for (glitch::scene::CBatchMesh::SSegment** it = range.first; it != range.last; ++it)
            --getUse((*it)->index).added;
    }

    lastPosition = position;
}

// Builds and removes collisions around position, updates the visible cells and lists the
// textures: new ones of the loaded cells to stream, the ones still in use as safe. Streamed
// textures that are neither are reset.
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
                    if (texture && !texture->isStreamed()) {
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

        const glitch::core::dimension2d<unsigned int> size = gridSize;
        if (newSafeCells.size() != 0)
            newSafeCells.clear();
        for (unsigned int y = 0; y < size.Height; ++y) {
            const unsigned int row = y * size.Width;
            for (unsigned int x = 0; x < size.Width; ++x) {
                if (*(visited.begin() + (row + x)))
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
