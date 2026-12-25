// BulletTraceManager.cpp: one source for the retail translation unit
// BulletTraceManager.cpp (STT_FILE #11620), verified in got-tools-v3.7 per-TU mode
// (miami_tu_v1). It merges the former units BulletTraceManagerImpacts.cpp,
// BulletTraceRegister.cpp, BulletTraceManagerBoundingBox.cpp and
// BulletTraceManagerDestructors.cpp on one class view. Functions appear in retail
// address order.
//
// Reconstructed from Miami retail assembly; getImpacts adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/combat/BulletTraceManager.cpp:31
// (see src/game/world/WCH-LICENSE.txt).
//
// Hierarchy recovered from the Miami VTT/construction vtables:
// _ZTT18BulletTraceManager (8 entries), _ZTC18BulletTraceManager0_N6glitch5scene10ISceneNodeE,
// _ZTC18BulletTraceManager0_N6glitch2io26IAttributeExchangingObjectE (vbase IReferenceCounted
// at +0x300). Partial private declarations only.
//
// onAnimate is declared first in BulletTraceManager, so it is the key function and this file
// emits the vtable, VTT and construction vtables. The TU also carries glitch::ps::vHalf from the particle headers, whose static
// initializer precedes the getBoundingBox guard in the TU's .bss.

extern "C" void* memset(void* destination, int value, __SIZE_TYPE__ size);
extern "C" double sqrt(double);
extern "C" long lrand48();

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new[](unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

#define BULLET_TRACE_MANAGER_CPP \
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\BulletTraceManager.cpp"

namespace std {
template <typename CharT>
struct char_traits;
template <typename CharT, typename Traits, typename Allocator>
class basic_string;
}  // namespace std

namespace glitch {

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}  // namespace memory

namespace core {
template <typename T, memory::E_MEMORY_HINT Hint>
class SAllocator;
template <typename T>
class CMatrix4 {
public:
    CMatrix4()
    {
        memset(M, 0, 16 * sizeof(T));
        M[15] = M[10] = M[5] = M[0] = (T)1;
        definitelyIdentityMatrix = true;
    }

    T M[16];
    bool definitelyIdentityMatrix;
};

template <typename T>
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
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    vector3d operator+(const vector3d& other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d& operator*=(T scale)
    {
        X *= scale;
        Y *= scale;
        Z *= scale;
        return *this;
    }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
    T getLength() const { return (T)sqrt((double)(X * X + Y * Y + Z * Z)); }
    vector3d& normalize();

    T X;
    T Y;
    T Z;
};

template <typename T>
class aabbox3d {
public:
    aabbox3d(T minX, T minY, T minZ, T maxX, T maxY, T maxZ)
        : MinEdge(minX, minY, minZ), MaxEdge(maxX, maxY, maxZ) {}

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

template <typename T>
inline vector3d<T> lerp(const vector3d<T>& from, const vector3d<T>& to, T t)
{
    const vector3d<T> delta = to - from;
    return vector3d<T>(from.X + t * delta.X, from.Y + t * delta.Y, from.Z + t * delta.Z);
}

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion& rotationFromTo(const vector3d<float>& from, const vector3d<float>& to);

    float X, Y, Z, W;
};
}  // namespace core

// Base of IReferenceCounted, so the count is set before the vtable pointer.
struct SReferenceCount {
    SReferenceCount() : referenceCounter(1) {}
    mutable int referenceCounter;
};

class IReferenceCounted : public SReferenceCount {
public:
    // Retail slot order: D1, D0, onDelete. onDelete is the first non-inline virtual,
    // so IReferenceCounted's vtable is not emitted here.
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
    void grab() const { ++referenceCounter; }
    bool drop() const;

private:
    const char* debugName;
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

// Inline in the engine header. Its retail copies are attributed to
// CCustomBatchGridSceneNode.cpp, so this file only inlines it and emits no copy.
extern inline __attribute__((gnu_inline)) IAttributeExchangingObject::~IAttributeExchangingObject()
{
}
}  // namespace io

// Reference count at the start of a block that is allocated in one piece. Retail has a copy of its
// release for CVertexStreams (0x505ecd).
template <class T>
class ISharedMemoryBlockHeader {
public:
    mutable int referenceCounter;
};
template <class T>
inline void intrusive_ptr_add_ref(const ISharedMemoryBlockHeader<T>* header)
{
    ++header->referenceCounter;
}
template <class T>
inline void intrusive_ptr_release(const ISharedMemoryBlockHeader<T>* header)
{
    if (--header->referenceCounter == 0) {
        static_cast<const T*>(header)->~T();
        ::operator delete(const_cast<ISharedMemoryBlockHeader<T>*>(header));
    }
}

inline void intrusive_ptr_add_ref(const IReferenceCounted* object)
{
    object->grab();
}
inline void intrusive_ptr_release(const IReferenceCounted* object)
{
    object->drop();
}

namespace video {
class CMaterial {
public:
    unsigned char getTechnique() const;

    mutable int referenceCounter;           // +0x00
};
inline void intrusive_ptr_add_ref(const CMaterial* material)
{
    ++material->referenceCounter;
}

enum E_MATERIAL_TYPE { EMT_BULLET_TRACE = 2 };   // name inferred from this use

// Four bytes; the member names follow the engine's RGBA order.
struct SColor {
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
        : r(red), g(green), b(blue), a(alpha) {}

    unsigned char r, g, b, a;
};
class CVertexAttributeMap;
class CDriverBinding : public IReferenceCounted {
public:
    virtual ~CDriverBinding();
};

enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 4, EBMA_WRITE_DISCARD = 5 };

class IBuffer : public IReferenceCounted {
public:
    virtual ~IBuffer();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void update(int mode);          // +0x18
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void commitMapped();            // +0x24

    void reset(unsigned int size, void* data, bool own);

    void* map(E_BUFFER_MAP_ACCESS access);
    void unmap()
    {
        unsigned int count = mapState & 0x1f;
        if (count > 1) {
            mapState = (mapState & ~0x1f) | (count - 1);
            return;
        }
        if (flags & 0x20)
            commitMapped();
        mapState = 0;
    }

    // Sends a changed buffer to the driver; the bit names are inferred.
    void refresh()
    {
        if ((!isClean() || isForced()) && usage != 4)
            update(0);
    }
    bool isClean() const { return flags & 8; }
    bool isForced() const { return flags & 2; }

    unsigned char unknown0c[0x15 - 0x0c];
    unsigned char usage;                    // +0x15
    unsigned char flags;                    // +0x16
    unsigned char mapState;                 // +0x17: low 5 bits = map count
};

class CVertexStreams;
}  // namespace video
}  // namespace glitch

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    template <class U>
    intrusive_ptr(const intrusive_ptr<U>& other) : px(other.get())
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* temporary = px;
        px = other.px;
        other.px = temporary;
    }
    T* get() const { return px; }
    T* operator->() const { return px; }
    operator bool() const { return px != 0; }

private:
    T* px;
};

// Instantiated (weak) elsewhere in the retail image.
template <>
intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
}  // namespace boost

namespace glitch {
namespace video {
class CMaterialRendererManager {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type);
};

struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer;   // +0x00
    unsigned int offset;                    // +0x04
    unsigned short attribute;               // +0x08
    unsigned short valueType;               // +0x0a
    unsigned short componentCount;          // +0x0c
    unsigned short stride;                  // +0x0e
};

struct SVertexStreamData {
    SVertexStreamData(const boost::intrusive_ptr<IBuffer>& buffer, unsigned int offset,
                      unsigned int valueType, unsigned short componentCount, unsigned short stride)
        : buffer(buffer), offset(offset), valueType(valueType), componentCount(componentCount),
          stride(stride) {}

    boost::intrusive_ptr<IBuffer> buffer;   // +0x00
    unsigned int offset;                    // +0x04
    unsigned int valueType;                 // +0x08: 1 = unsigned byte, 6 = float
    unsigned short componentCount;          // +0x0c
    unsigned short stride;                  // +0x0e
};

class CVertexStreams;
static void setVertexStream(CVertexStreams* streams, SVertexStream* stream,
                            const SVertexStreamData& data) __attribute__((noinline));

class CVertexStreams : public ISharedMemoryBlockHeader<CVertexStreams> {
public:
    ~CVertexStreams();
    static boost::intrusive_ptr<CVertexStreams> allocate(unsigned char streamCount,
                                                         unsigned int attributes);
    void setStream(unsigned int index, const SVertexStreamData& data)
    {
        setVertexStream(this, streams + index, data);
    }

    unsigned char unknown04[0x08 - 4];
    unsigned int vertexCount;               // +0x08
    unsigned char unknown0c[0x14 - 0x0c];
    SVertexStream streams[2];               // +0x14: position and color here

    void updateHomogeneityInternal(bool);
};

// Body of CVertexStreams::setStream(SVertexStream*, const SVertexStreamData&, bool) as GCC specialised
// it in retail (0x30b0c0): every caller passes the same flag, so the parameter is gone. Written as a
// file static without the flag, because GCC would inline the three-argument form here.
static void setVertexStream(CVertexStreams* streams, SVertexStream* stream,
                            const SVertexStreamData& data)
{
    stream->buffer = data.buffer;
    stream->offset = data.offset;
    stream->valueType = data.valueType;
    stream->componentCount = data.componentCount;
    stream->stride = data.stride;
    streams->updateHomogeneityInternal(false);
}

namespace detail {
// Keeps a buffer mapped for the lifetime of the object.
template <class AccessType, AccessType Access>
class SMapBufferBase {
public:
    explicit SMapBufferBase(const boost::intrusive_ptr<IBuffer>& buffer)
        : Buffer(buffer), Data(buffer->map(Access)) {}
    ~SMapBufferBase()
    {
        if (Data)
            Buffer->unmap();
    }
    void* get() const { return Data; }

    void reset(const boost::intrusive_ptr<IBuffer>& buffer = boost::intrusive_ptr<IBuffer>(),
               AccessType access = Access);

private:
    boost::intrusive_ptr<IBuffer> Buffer;
    void* Data;
};

// Every call passes the default access, so GCC specialises it into a local copy, as in retail
// (0x30b0fc, 118 bytes). This body is an uncredited stand-in and not byte-equal: retail tests the new
// buffer once, before the assignment, and has a copy of the assignment for each result.
template <class AccessType, AccessType Access>
void SMapBufferBase<AccessType, Access>::reset(const boost::intrusive_ptr<IBuffer>& buffer,
                                               AccessType access)
{
    if (Buffer.get() != buffer.get()) {
        if (Data)
            Buffer->unmap();
        Buffer = buffer;
        Data = buffer ? buffer->map(access) : 0;
    }
}
}  // namespace detail

template <E_BUFFER_MAP_ACCESS Access>
class SMapBuffer : public detail::SMapBufferBase<E_BUFFER_MAP_ACCESS, Access> {
public:
    explicit SMapBuffer(const boost::intrusive_ptr<IBuffer>& buffer)
        : detail::SMapBufferBase<E_BUFFER_MAP_ACCESS, Access>(buffer) {}
};

class CPrimitiveStream {
public:
    CPrimitiveStream(const boost::intrusive_ptr<IBuffer>& indexBuffer, unsigned int indexOffset,
                     unsigned int indexCount, unsigned int vertexStart, unsigned int vertexEnd,
                     unsigned short indexType, unsigned short primitiveType)
        : IndexBuffer(indexBuffer), IndexOffset(indexOffset), IndexCount(indexCount),
          VertexStart(vertexStart), VertexEnd(vertexEnd), IndexType(indexType),
          PrimitiveType(primitiveType) {}

    boost::intrusive_ptr<IBuffer> IndexBuffer;   // +0x00
    unsigned int IndexOffset;                    // +0x04
    unsigned int IndexCount;                     // +0x08
    unsigned int VertexStart;                    // +0x0c
    unsigned int VertexEnd;                      // +0x10
    unsigned short IndexType;                    // +0x14, 0xff = none
    unsigned short PrimitiveType;                // +0x16, 6 = triangles
};

enum E_TRANSFORMATION_STATE { ETS_VIEW, ETS_WORLD };

class IVideoDriver {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void drawPrimitives(const boost::intrusive_ptr<const CVertexStreams>& streams,
                                const CPrimitiveStream& primitives, unsigned int flags,
                                const boost::intrusive_ptr<CDriverBinding>& binding);  // +0x38
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual void unknownSlot17();
    virtual void unknownSlot18();
    virtual void setTransform(E_TRANSFORMATION_STATE state,
                              const core::CMatrix4<float>& matrix);                    // +0x4c
    virtual void unknownSlot20();
    virtual void unknownSlot21();
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int type, int usage, unsigned int size,
                                                       void* data, bool own);          // +0x58

    void draw(const boost::intrusive_ptr<const CVertexStreams>& streams,
              const CPrimitiveStream& primitives)
    {
        drawPrimitives(streams, primitives, 0, boost::intrusive_ptr<CDriverBinding>());
    }
    void setMaterial(const boost::intrusive_ptr<CMaterial>& material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap>* attributeMap);
    void setMaterial(const boost::intrusive_ptr<CMaterial>& material)
    {
        setMaterial(material, material ? material->getTechnique() : 0xff, 0);
    }

    unsigned char unknown04[0xdc - 4];
    CMaterialRendererManager* materialRendererManager;                                 // +0xdc
};
}  // namespace video

namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}

namespace scene {
class ITriangleSelector;
typedef std::basic_string<char, std::char_traits<char>, core::SAllocator<char, memory::EMH_DEFAULT> >
    SceneNodeString;
typedef core::CMatrix4<float> Matrix4;
typedef core::quaternion Quaternion;
typedef core::vector3d<float> Vector3;
typedef core::aabbox3d<float> BoundingBox;

class ITimelineController {
public:
    typedef void (*Callback)(ITimelineController*, void*);

    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void jumpTo(int time);          // +0x0c
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void setLoop(bool loop);        // +0x40

    void setCallback(Callback function, void* data)
    {
        callback = function;
        callbackData = data;
    }

    int unknown4;
    Callback callback;                      // +0x08
    void* callbackData;                     // +0x0c
    int startTime;                          // +0x10
};

class ISceneNodeAnimator {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual ITimelineController* getTimelineCtrl();  // +0x44
};

// Circular list: the head links to the first node, whose value follows its two links.
struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* previous;
    ISceneNodeAnimator* value;
};

struct AnimatorList {
    AnimatorListNode* begin() const { return head.next; }

    AnimatorListNode head;
};

enum E_CULLING_TYPE { EAC_OFF = 0, EAC_FORCE_32BIT = 0x7fffffff };

class ISceneNode;

class ISceneManager {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void registerNodeForRendering(void* node, void* data, int pass, int type,
                                          int layer, int order);  // +36

    ISceneNode* rootNode;                   // +0x04
    unsigned char unknown08[0x14 - 8];
    video::IVideoDriver* videoDriver;       // +0x14
    unsigned char unknown18[0xe4 - 0x18];
    ISceneNode* activeCamera;               // +0xe4
};

// Virtual slots in the order of the retail _ZTV18BulletTraceManager primary vtable
// (parameter lists simplified where the destructors do not depend on them).
class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    ISceneNode(int id, const Vector3& position, const Quaternion& rotation, const Vector3& scale);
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
    virtual const BoundingBox& getBoundingBox() const = 0;
    virtual const BoundingBox getTransformedBoundingBox() const;
    virtual const Matrix4& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(Matrix4&);
    virtual Matrix4 getRelativeTransformation() const;
    virtual void setRelativeTransformation(const Matrix4&);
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
    virtual const Vector3& getScale() const;
    virtual void setScale(const Vector3&);
    virtual const Quaternion& getRotation() const;
    virtual void setRotation(const Quaternion&);
    virtual const Vector3& getPosition() const;
    virtual void setPosition(const Vector3&);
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

    void setAutomaticCulling(E_CULLING_TYPE state);
    const AnimatorList& getAnimators() const;
    core::vector3d<float> getAbsolutePosition() const;

protected:
    unsigned char unknown004[0x110 - 4];
    ISceneManager* sceneManager;            // +0x110
    unsigned char unknown114[0x118 - 0x114];
    E_CULLING_TYPE automaticCulling;        // +0x118
};
}  // namespace scene

namespace collada {
class CColladaFactory;

class CColladaDatabase {
public:
    static CColladaFactory DefaultFactory;
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* file, bool shared,
                                             CColladaFactory* factory);
};
}  // namespace collada

}  // namespace glitch

struct DeviceView {
    unsigned char unknown00[0x10];
    glitch::video::IVideoDriver* driver;     // +0x10
    unsigned char unknown14[0x1c - 0x14];
    glitch::scene::ISceneManager* sceneManager;   // +0x1c
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179bc];
    DeviceView* device;                      // +0x179bc
};

glitch::video::IVideoDriver* GetVideoDriver();

// Finishes an impact flash (defined in Weapon.cpp).
void WepaonAnimCallback(glitch::scene::ITimelineController* controller, void* data);

struct BulletTraceRecord {
    glitch::core::vector3d<float> start;     // +0x00
    glitch::core::vector3d<float> target;    // +0x0c
    glitch::core::vector3d<float> impact;    // +0x18
    bool showImpact;                         // +0x24
    float current;                           // +0x28
    float progress;                          // +0x2c
    float rate;                              // +0x30
    float width;                             // +0x34
};

// One corner of a trace triangle.
struct BulletTraceVertex {
    glitch::core::vector3d<float> position;
    glitch::video::SColor color;
};

class BulletTraceManager : public glitch::scene::ISceneNode {
public:
    BulletTraceManager();
    virtual void onAnimate(unsigned int);
    virtual bool onRegisterSceneNode();
    virtual ~BulletTraceManager();
    virtual void render(void*);
    virtual const glitch::scene::BoundingBox& getBoundingBox() const;

    glitch::scene::ISceneNode** getImpacts();
    void PlayBulletTrace(const glitch::core::vector3d<float>& start,
                         const glitch::core::vector3d<float>& target, bool showImpact,
                         const glitch::core::vector3d<float>& impact);

private:
    unsigned char unknown11c[0x12c - 0x11c];
    BulletTraceRecord traces[8];                                     // +0x12c
    int traceCount;                                                  // +0x2ec
    boost::intrusive_ptr<glitch::video::CMaterial> material;         // +0x2f0
    boost::intrusive_ptr<glitch::video::CVertexStreams> vertexStreams;
    boost::intrusive_ptr<glitch::video::IBuffer> vertexBuffer;
    glitch::scene::ISceneNode** impacts;                             // +0x2fc
};

typedef char BulletTraceManagerExtent[sizeof(BulletTraceManager) == 768 + 12 ? 1 : -1];

glitch::scene::ISceneNode** BulletTraceManager::getImpacts()
{
    return impacts;
}

// Registers the trace material (+0x2f0; trace count +0x2ec) with the scene manager
// (+0x110) while automatic culling (+0x118) is temporarily disabled.
bool BulletTraceManager::onRegisterSceneNode()
{
    if (traceCount > 0) {
        glitch::scene::E_CULLING_TYPE culling = automaticCulling;
        setAutomaticCulling(glitch::scene::EAC_OFF);
        sceneManager->registerNodeForRendering(this, &material, 0, 8, 0, 0x7fffffff);
        setAutomaticCulling(culling);
    }
    return true;
}

// Function-local empty box.
const glitch::scene::BoundingBox& BulletTraceManager::getBoundingBox() const
{
    static glitch::core::aabbox3d<float> EmptyBox(0, 0, 0, 0, 0, 0);
    return EmptyBox;
}

// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/BulletTraceManager.cpp:85. Miami stretches traces shorter than 400 units.
typedef glitch::core::vector3d<float> Vector3;

void BulletTraceManager::PlayBulletTrace(const Vector3& start, const Vector3& target,
                                         bool showImpact, const Vector3& impact)
{
    if (traceCount < 8) {
        int index = traceCount++;
        traces[index].start = start;
        traces[index].target = target;
        traces[index].showImpact = showImpact;
        if (showImpact)
            traces[index].impact = impact;
        traces[index].width = 3.0f;
        Vector3 delta = traces[index].target - traces[index].start;
        float length = delta.getLength();
        if (length < 400.0f) {
            traces[index].target = delta * (400.0f / length) + traces[index].start;
            length = 400.0f;
        }
        traces[index].progress = 250.0f / length;
        traces[index].rate = 400.0f / length;
        traces[index].current = traces[index].rate
            + traces[index].progress * -0.01f * static_cast<float>(lrand48() % 100);
        if (traces[index].current + traces[index].progress > 1.0f)
            traces[index].current = traces[index].rate - traces[index].progress - 0.001f;
    }
}

// Advances every trace. A trace that has reached its target shows its impact flash, turned
// towards the impact normal, and is replaced by the last active trace.
void BulletTraceManager::onAnimate(unsigned int)
{
    for (int i = 0; i < traceCount; ++i) {
        traces[i].current += traces[i].progress;
        if (traces[i].current > 1.0f) {
            if (traces[i].showImpact) {
                impacts[i]->setVisible(true);
                impacts[i]->setPosition(traces[i].target);
                glitch::core::quaternion rotation;
                rotation.rotationFromTo(traces[i].impact, glitch::core::vector3d<float>(1.0f, 0.0f, 0.0f));
                impacts[i]->setRotation(rotation);
                impacts[i]->updateAbsolutePosition(true);
                glitch::scene::ITimelineController* controller =
                    impacts[i]->getAnimators().begin()->value->getTimelineCtrl();
                if (controller) {
                    controller->setLoop(false);
                    controller->jumpTo(controller->startTime);
                    controller->setCallback(WepaonAnimCallback, impacts[i]);
                }
            }
            --traceCount;
            traces[i] = traces[traceCount];
            --i;
        }
    }
}

// Draws every trace as one triangle that faces the camera: two corners at the head, the width of
// the trace apart, and one at the tail.
void BulletTraceManager::render(void*)
{
    boost::intrusive_ptr<glitch::video::IBuffer> buffer(vertexStreams->streams[0].buffer);
    glitch::video::SMapBuffer<glitch::video::EBMA_WRITE_DISCARD> map(buffer);
    BulletTraceVertex* vertices = static_cast<BulletTraceVertex*>(map.get());
    const glitch::core::vector3d<float> camera = sceneManager->activeCamera->getAbsolutePosition();
    sceneManager->videoDriver->setMaterial(material);
    sceneManager->videoDriver->setTransform(glitch::video::ETS_WORLD, glitch::core::CMatrix4<float>());
    for (int i = 0; i < traceCount; ++i) {
        glitch::core::vector3d<float> head =
            glitch::core::lerp(traces[i].start, traces[i].target, traces[i].current);
        glitch::core::vector3d<float> tail =
            glitch::core::lerp(traces[i].start, traces[i].target, traces[i].current - traces[i].rate);
        glitch::core::vector3d<float> view = camera - head;
        glitch::core::vector3d<float> along = tail - head;
        glitch::core::vector3d<float> back = -view;
        glitch::core::vector3d<float> side(along.Z * back.Y + view.Z * along.Y,
                                           along.X * back.Z + view.X * along.Z,
                                           along.Y * back.X + view.Y * along.X);
        const float width = traces[i].width;
        side.normalize();
        side *= width;
        vertices[i * 3].position = head;
        vertices[i * 3 + 1].position = head + side;
        vertices[i * 3 + 2].position = tail;
    }
    sceneManager->videoDriver->draw(vertexStreams,
        glitch::video::CPrimitiveStream(boost::intrusive_ptr<glitch::video::IBuffer>(), 0,
                                        traceCount * 3, 0, traceCount * 3, 0xff, 6));
}

BulletTraceManager::~BulletTraceManager()
{
    for (int i = 0; i < 8; ++i)
        impacts[i]->drop();
    delete[] impacts;
    impacts = 0;
}

// The linker kept the copy of this string that belongs to another retail unit, so it has a section of its own.
static const char kMuzzleFlashFile[] __attribute__((section(".rodata._ZL16kMuzzleFlashFile"))) =
    "./sfx_muzzle_flash.bdae";

// The eight impact flashes are loaded once and hidden under the scene root. The vertex buffer holds
// one triangle per trace; render only moves the corners.
BulletTraceManager::BulletTraceManager()
    : glitch::scene::ISceneNode(-1, glitch::core::vector3d<float>(0.0f, 0.0f, 0.0f),
                                glitch::core::quaternion(),
                                glitch::core::vector3d<float>(1.0f, 1.0f, 1.0f)),
      traceCount(0)
{
    material = GetVideoDriver()->materialRendererManager->createMaterialInstance(
        glitch::video::EMT_BULLET_TRACE);
    glitch::video::SColor headColor(255, 255, 0, 255);
    glitch::video::SColor tailColor(255, 255, 0, 255);
    vertexStreams = glitch::video::CVertexStreams::allocate(0, 0x40001);
    vertexBuffer = GetVideoDriver()->createBuffer(0, 1, 0, 0, true);
    boost::intrusive_ptr<glitch::video::IBuffer> buffer(vertexBuffer);
    vertexStreams->setStream(0, glitch::video::SVertexStreamData(buffer, 0, 6, 3, sizeof(BulletTraceVertex)));
    vertexStreams->setStream(1, glitch::video::SVertexStreamData(buffer, 12, 1, 4, sizeof(BulletTraceVertex)));
    vertexStreams->vertexCount = 24;
    buffer->reset(24 * sizeof(BulletTraceVertex),
                  new (BULLET_TRACE_MANAGER_CPP, 49, 2) unsigned char[24 * sizeof(BulletTraceVertex)], true);
    glitch::video::SMapBuffer<glitch::video::EBMA_WRITE> map(buffer);
    BulletTraceVertex* vertices = static_cast<BulletTraceVertex*>(map.get());
    for (int i = 0; i < 24; ++i) {
        const int corner = i % 3;
        vertices[i].position = glitch::core::vector3d<float>(0.0f, 0.0f, 0.0f);
        vertices[i].color = corner == 2 ? tailColor : headColor;
    }
    impacts = new (BULLET_TRACE_MANAGER_CPP, 62, 2) glitch::scene::ISceneNode*[8];
    for (int i = 0; i < 8; ++i) {
        impacts[i] = glitch::collada::CColladaDatabase::constructScene(
            Application::GetInstance()->device->driver, kMuzzleFlashFile, true,
            &glitch::collada::CColladaDatabase::DefaultFactory);
        impacts[i]->setVisible(false);
        Application::GetInstance()->device->sceneManager->rootNode->addChild(impacts[i]);
    }
    map.reset();
    buffer->refresh();
}
