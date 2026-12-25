// Trail.cpp: Miami translation unit (retail file symbol index 5918).
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/Trail.cpp and TrailMgr.cpp. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view: only the fields that the matched functions use.
// ~Trail is the key function, so the two-slot vtable is emitted here.
// AddPoint shifts the ring by one point and moves the vertex pairs along through the
// mapped vertex buffer. CreateMeshSceneNode builds the buffers and the hidden scene
// node. BuildPoint writes the vertex pair of one point.

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new[](unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

extern "C" double sqrt(double value);
extern "C" void* memset(void* target, int value, unsigned int size);

namespace glitch {
class IReferenceCounted {
public:
    IReferenceCounted() : ReferenceCounter(0) {}
    virtual ~IReferenceCounted();
    virtual void onDelete();
    void grab() const { ++ReferenceCounter; }
    bool drop() const;

private:
    mutable int ReferenceCounter;
};

template <class T> class ISharedMemoryBlockHeader {};

namespace core {
// The user copy constructor makes by-value vectors travel by reference.
template <class T> struct vector3d {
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
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T> operator*(const T value) const
    {
        return vector3d<T>(X * value, Y * value, Z * value);
    }
    vector3d<T> crossProduct(const vector3d<T>& other) const
    {
        vector3d<T> result;
        result.X = -other.Y * Z + other.Z * Y;
        result.Y = -other.Z * X + Z * other.X;
        result.Z = Y * -other.X + other.Y * X;
        return result;
    }
    vector3d<T>& normalize();
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T X, Y, Z;
};

struct quaternion {
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    float X, Y, Z, W;
};
} // namespace core

// Header static of every TU that includes the engine's particle headers. Its constructor
// makes up the static initializer.
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
} // namespace ps

namespace video {
class CMaterial;

enum E_BUFFER_MAP_ACCESS { EBMA_WRITE_DISCARD = 4, EBMA_WRITE = 5 };

class IBuffer : public IReferenceCounted {
public:
    void* map(E_BUFFER_MAP_ACCESS access);
    void reset(unsigned int size, void* data, bool own);
    bool isFlag3() const { return flag3; }
    bool isFlag1() const { return flag1; }
    // Hands the new contents to the driver, unless the buffer is of usage 4.
    void commit()
    {
        if (!isFlag3() || isFlag1()) {
            if (usage != 4)
                commitImpl(0);
        }
    }
    void unmap()
    {
        const unsigned int count = mapState & 0x1f;
        if (count > 1) {
            mapState = (mapState & ~0x1f) | (count - 1);
            return;
        }
        if (mapped)
            unmapImpl();
        mapState = 0;
    }

private:
    virtual void slot12();
    virtual void slot16();
    virtual void slot20();
    virtual void commitImpl(int unknown); // +24
    virtual void slot28();
    virtual void slot32();
    virtual void unmapImpl();             // +36

    unsigned char unknown8[13];
    unsigned char usage;                  // +21
    unsigned char flag0 : 1;              // +22
    unsigned char flag1 : 1;
    unsigned char flag2 : 1;
    unsigned char flag3 : 1;
    unsigned char flag4 : 1;
    unsigned char mapped : 1;
    unsigned char mapState;               // +23: low five bits are the map count
};

class CMaterialVertexAttributeMap;
class ITexture : public IReferenceCounted {};
} // namespace video

namespace scene {
enum E_CULLING_TYPE { EAC_OFF };

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9();
    virtual void setName(const char* name); // +40
    virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17();
    virtual void setVisible(bool visible);  // +72
    virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual void addChild(ISceneNode* child); // +92
    virtual void slot24(); virtual void slot25();
    virtual void remove(); // +104
    void setAutomaticCulling(E_CULLING_TYPE type);
};
} // namespace scene
} // namespace glitch

inline void intrusive_ptr_add_ref(glitch::IReferenceCounted* p)
{
    p->grab();
}

inline void intrusive_ptr_release(const glitch::IReferenceCounted* p)
{
    p->drop();
}

namespace glitch {
namespace video {
class CVertexStreams;
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    template <class U> intrusive_ptr(const intrusive_ptr<U>& other) : px(other.get())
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
    intrusive_ptr& operator=(T* p)
    {
        intrusive_ptr(p).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* old = px;
        px = other.px;
        other.px = old;
    }
    T* get() const { return px; }
    typedef T* intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    T* operator->() const { return px; }
    void reset()
    {
        if (px) {
            T* old = px;
            px = 0;
            intrusive_ptr_release(old);
        }
    }

private:
    T* px;
};

// Retail calls the out-of-line copy kept by another translation unit.
template <> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
template <> intrusive_ptr<glitch::video::CMaterialVertexAttributeMap>::~intrusive_ptr();
template <> intrusive_ptr<glitch::video::CVertexStreams>::~intrusive_ptr();

template <bool B, class T = void> struct enable_if_c {
    typedef T type;
};
template <class T> struct enable_if_c<false, T> {};
template <class Cond, class T = void> struct enable_if : public enable_if_c<Cond::value, T> {};
} // namespace boost

namespace glitch {
namespace video {
// Maps a buffer for writing for the lifetime of the scope object.
struct SMapBufferWrite {
    SMapBufferWrite(const boost::intrusive_ptr<IBuffer>& target, E_BUFFER_MAP_ACCESS access)
        : buffer(target), data(target->map(access))
    {
    }
    // noinline: retail calls the destructor, and GCC would inline it at every use here.
    __attribute__((noinline)) ~SMapBufferWrite()
    {
        unmap();
    }
    void unmap()
    {
        if (data)
            buffer->unmap();
    }
    // Unmaps the buffer before the end of the scope.
    void reset()
    {
        if (buffer) {
            unmap();
            boost::intrusive_ptr<IBuffer>().swap(buffer);
            data = 0;
        }
    }

    boost::intrusive_ptr<IBuffer> buffer;
    void* data;
};

enum E_MATERIAL_TYPE { EMT_TRAIL = 6 };
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index) const;
};

namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};
template <class Material, class Header> class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T& value);
};
} // namespace detail

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    int referenceCount;          // +0
    CMaterialRenderer* renderer; // +4
};

inline void intrusive_ptr_add_ref(CMaterial* material)
{
    ++material->referenceCount;
}

class CMaterialRendererManager {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type);
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char* name, const char* path);
};

struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer; // +0
    unsigned int offset;                  // +4
    unsigned short unknown8;
    unsigned short valueType;             // +10
    unsigned short componentCount;        // +12
    unsigned short stride;                // +14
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
    unsigned short componentCount;        // +12
    unsigned short stride;                // +14
};

// Stands in for the retail clone of CVertexStreams::setStream (its bool folded to false).
void setStreamUnforced(CVertexStreams* streams, SVertexStream* stream, const SVertexStreamData& data);

class CVertexStreams {
public:
    static boost::intrusive_ptr<CVertexStreams> allocate(unsigned int attributes);
    void updateHomogeneityInternal(bool force);
    void setStream(unsigned int index, const SVertexStreamData& data)
    {
        setStreamUnforced(this, streams + index, data);
    }

    int referenceCount;       // +0
    unsigned int unknown4;
    unsigned int vertexCount; // +8
    unsigned int unknown12;
    unsigned int unknown16;
    SVertexStream streams[3]; // +20
};

inline void intrusive_ptr_add_ref(CVertexStreams* streams)
{
    ++streams->referenceCount;
}

// The index range that a mesh buffer draws.
struct SPrimitiveStream {
    boost::intrusive_ptr<IBuffer> indices; // +0
    unsigned int offset;                   // +4
    unsigned int first;                    // +8
    unsigned int minimum;                  // +12
    unsigned int count;                    // +16
    unsigned short indexType;              // +20
    unsigned short primitiveType;          // +22
};

class IVideoDriver {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21();
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int type, int usage, unsigned int size, void* data,
                                                       bool own); // +88

    unsigned char unknown4[220 - 4];
    CMaterialRendererManager* materialRendererManager; // +220
    CTextureManager* textureManager;                   // +224
};
} // namespace video

namespace scene {
class CMeshBuffer : public IReferenceCounted {
public:
    CMeshBuffer(const boost::intrusive_ptr<video::CVertexStreams>& streams, const video::SPrimitiveStream& primitives)
        : streams(streams), primitives(primitives), unknown36(0), unknown40(true)
    {
    }
    virtual ~CMeshBuffer();
    virtual void onDelete();
    void setRange(unsigned int first, unsigned int minimum, unsigned int count)
    {
        primitives.first = first;
        primitives.minimum = minimum;
        primitives.count = count;
    }

private:
    boost::intrusive_ptr<video::CVertexStreams> streams; // +8
    video::SPrimitiveStream primitives;                  // +12
    int unknown36;
    bool unknown40;
};

class IMesh : public IReferenceCounted {};

class CMesh : public IMesh {
public:
    CMesh();
    void addMeshBuffer(const boost::intrusive_ptr<CMeshBuffer>& buffer,
                       const boost::intrusive_ptr<video::CMaterial>& material,
                       const boost::intrusive_ptr<video::CMaterialVertexAttributeMap>& attributes);

private:
    unsigned char unknown8[44 - 8];
};

class CMeshSceneNode : public ISceneNode {
public:
    CMeshSceneNode(const boost::intrusive_ptr<IMesh>& mesh, int id, const core::vector3d<float>& position,
                   const core::quaternion& rotation, const core::vector3d<float>& scale);

private:
    unsigned char unknown4[308 - 4];
};
} // namespace scene
} // namespace glitch

template <class T> inline void DropZ(T*& node)
{
    if (node) {
        node->remove();
        node->drop();
        node = 0;
    }
}

struct SceneManagerView {
    void* unknown0;
    glitch::scene::ISceneNode* root; // +4
};

struct DeviceView {
    unsigned char unknown0[28];
    SceneManagerView* sceneManager;  // +28
};

class Application {
public:
    static Application* GetInstance();
    DeviceView* GetDevice() const { return device; }

private:
    unsigned char unknown0[0x179bc];
    DeviceView* device;              // +0x179bc
};

glitch::video::IVideoDriver* GetVideoDriver();

typedef glitch::core::vector3d<float> Vector3;
typedef glitch::core::vector3d<float> TrailVector;

namespace glitch { namespace core {
template <class T> inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }
} }

struct TrailPoint {
    TrailPoint() : remainingLife(0) {}

    Vector3 left;      // +0
    Vector3 right;     // +12
    int remainingLife; // +24
};

struct TrailColor {
    unsigned char r;
    unsigned char g;
    unsigned char b;
    unsigned char a;
};

struct TrailVertex {
    Vector3 position;
    Vector3 normal;
    TrailColor color;
    float u;
    float v;
};

static const float g_trailTexOffsetY[3][2] = {
    {0.0f, 1.0f},
    {0.25f, 0.5f},
    {0.5f, 0.75f},
};

class Trail {
public:
    Trail();
    virtual ~Trail();
    void SetSegmentWidth(float width);
    void SetLastAddedPoint(glitch::core::vector3d<float> point);
    void Render();
    void Update();
    void AddPoint(Vector3& left, Vector3& right, bool buildFlag);
    bool Update(TrailVector& left, TrailVector& right, bool force);
    void BuildPoint(int index, bool buildFlag);
    void ModifyLife(float scale);
    void CleanUp();
    bool Init(int pointCount, int unknownB, int unknownC, float width, float fadeDistance);
    void CreateMeshSceneNode();

private:
    int trailLifetime;     // +4
    float segmentWidth;    // +8
    int trailMode;         // +12
    int trailPointCount;   // +16
    int segmentCount;      // +20
    int triangleCount;     // +24
    int vertexCount;       // +28
    int indexCount;        // +32
    TrailPoint* points;    // +36
    int unknown40;         // +40
    int activePointCount;  // +44
    glitch::core::vector3d<float> lastAddedPoint; // +48
    float trailScaleSquared; // +60
    TrailColor color;      // +64
    bool unknown68;        // +68
    boost::intrusive_ptr<glitch::video::CMaterial> material;   // +72
    boost::intrusive_ptr<glitch::video::IBuffer> vertexBuffer; // +76
    boost::intrusive_ptr<glitch::scene::CMeshBuffer> mesh;     // +80
    glitch::scene::ISceneNode* meshSceneNode;                  // +84
};

void Trail::SetSegmentWidth(float width)
{
    segmentWidth = width;
}

Trail::Trail()
{
    trailLifetime = 600;
    SetSegmentWidth(25.0f);
    color.a = 0xff;
    color.b = 0xff;
    color.g = 0xff;
    color.r = 0xff;
    trailPointCount = 0;
    segmentCount = 0;
    triangleCount = 0;
    vertexCount = 0;
    indexCount = 0;
    points = 0;
    unknown40 = 0;
    activePointCount = 0;
    unknown68 = false;
}

void Trail::SetLastAddedPoint(glitch::core::vector3d<float> point)
{
    lastAddedPoint = point;
}

void Trail::Render() {}

void Trail::ModifyLife(float scale)
{
    activePointCount = 0;
    for (int i = 0; i < trailPointCount; ++i) {
        if (points[i].remainingLife <= 0) break;
        points[i].remainingLife = static_cast<int>(points[i].remainingLife * scale);
        ++activePointCount;
    }
}

// Writes the vertex pair of one trail point: the segment's direction and the point's right vector
// give the offset to both sides of the trail.
void Trail::BuildPoint(int index, bool transparent)
{
    Vector3 direction;
    if (index == 0)
        direction = points[0].left - points[1].left;
    else
        direction = points[index - 1].left - points[index].left;
    direction.normalize();

    Vector3 normal;
    normal = points[index].right.crossProduct(direction);
    normal.normalize();

    const Vector3& center = points[index].left;
    const float halfWidth = 0.5f * segmentWidth;
    Vector3 p1 = center - normal * halfWidth;
    Vector3 p2 = normal * halfWidth + center;
    float length = 0.0f;
    if (index != activePointCount) {
        Vector3 d = center - points[index + 1].left;
        length += (float)sqrt(d.X * d.X + d.Y * d.Y + d.Z * d.Z) / 1000.0f;
    }

    glitch::video::SMapBufferWrite mapped(vertexBuffer, glitch::video::EBMA_WRITE);
    TrailVertex* vertices = static_cast<TrailVertex*>(mapped.data);
    float leftU = 0.0f;
    float rightU = 0.0f;
    if (index == 0) {
        leftU = length + vertices[2].u;
        rightU = length + vertices[3].u;
    }

    TrailVertex& leftVertex = vertices[2 * index];
    leftVertex.position = p1;
    leftVertex.color = color;
    TrailVertex& rightVertex = vertices[2 * index + 1];
    rightVertex.position = p2;
    rightVertex.color = color;
    if (transparent) {
        leftVertex.u = 0.0f;
        leftVertex.v = 0.0f;
        rightVertex.u = 0.0f;
        rightVertex.v = 0.0f;
        rightVertex.color.a = 0;
        leftVertex.color.a = 0;
    } else {
        leftVertex.u = leftU;
        leftVertex.v = 1.0f - g_trailTexOffsetY[trailMode][1];
        rightVertex.u = rightU;
        rightVertex.v = 1.0f - g_trailTexOffsetY[trailMode][0];
    }
}

void Trail::AddPoint(Vector3& left, Vector3& right, bool buildFlag)
{
    glitch::video::SMapBufferWrite mapped(vertexBuffer, glitch::video::EBMA_WRITE);
    TrailVertex* vertices = static_cast<TrailVertex*>(mapped.data);
    lastAddedPoint = left;

    for (int i = trailPointCount - 1; i > 0; --i) {
        points[i] = points[i - 1];
        TrailVertex* previous = &vertices[2 * i - 2];
        vertices[2 * i] = previous[0];
        vertices[2 * i + 1] = previous[1];
    }

    points[0].remainingLife = trailLifetime;
    points[0].left = left;
    points[0].right = right;
    ++activePointCount;
    if (activePointCount > trailPointCount)
        activePointCount = trailPointCount;
    if (activePointCount == 2)
        BuildPoint(1, buildFlag);
    if (activePointCount > 1)
        BuildPoint(0, buildFlag);
}

// Adds the pair of edge points once the trail has moved far enough, or moves the newest pair.
bool Trail::Update(TrailVector& left,TrailVector& right,bool force)
{
    if (activePointCount>1) {
        const TrailVector delta(left.X-lastAddedPoint.X,left.Y-lastAddedPoint.Y,0.0f);
        if (force || delta.getLengthSQ()>trailScaleSquared) {
            if (unknown68) {
                AddPoint(lastAddedPoint,right,true);
                AddPoint(left,right,true);
                AddPoint(left,right,false);
                unknown68=false;
                return true;
            }
            AddPoint(left,right,false);
            return true;
        }
        points[0].remainingLife=trailLifetime;
        points[0].left=left;
        points[0].right=right;
        BuildPoint(0,false);
        return false;
    }
    AddPoint(left,right,false);
    return true;
}

// Ages the points, counts the leading live ones, sets the drawn index range and fades the
// alpha of each vertex pair with the remaining life. The node is hidden without a live pair.
void Trail::Update()
{
    activePointCount = 0;
    for (int i = 0; i < trailPointCount; ++i) {
        points[i].remainingLife = glitch::core::max_(points[i].remainingLife - 1, 0);
        if (points[i].remainingLife <= 0)
            break;
        ++activePointCount;
    }

    const int activeIndexCount = activePointCount * 6 - 6;
    const bool visible = activeIndexCount > 0;
    if (visible) {
        mesh->setRange(activeIndexCount, 0, vertexCount);
        glitch::video::SMapBufferWrite map(vertexBuffer, glitch::video::EBMA_WRITE);
        TrailVertex* vertices = static_cast<TrailVertex*>(map.data);
        for (int i = 0; i < trailPointCount; ++i) {
            const unsigned char alpha = static_cast<int>(
                static_cast<float>(points[i].remainingLife) / trailLifetime * 192.0f);
            vertices[i * 2].color.a = alpha;
            vertices[i * 2 + 1].color.a = alpha;
        }
    }
    meshSceneNode->setVisible(visible);
}

// Miami drops the mesh scene node and mesh directly instead of queueing the
// node for deletion.
void Trail::CleanUp()
{
    Application::GetInstance();
    DropZ(meshSceneNode);
    mesh.reset();
    trailLifetime = 600;
    SetSegmentWidth(25.0f);
    trailPointCount = 0;
    segmentCount = 0;
    triangleCount = 0;
    vertexCount = 0;
    indexCount = 0;
    unknown40 = 0;
    activePointCount = 0;
    delete[] reinterpret_cast<char*>(points);
    points = 0;
    unknown68 = false;
}

Trail::~Trail()
{
    CleanUp();
}

void glitch::video::setStreamUnforced(CVertexStreams* streams, SVertexStream* stream, const SVertexStreamData& data)
{
    stream->buffer = data.buffer;
    stream->offset = data.offset;
    stream->valueType = data.valueType;
    stream->componentCount = data.componentCount;
    stream->stride = data.stride;
    streams->updateHomogeneityInternal(false);
}

// Builds the vertex and index buffers, the material and the hidden scene node that draws
// the trail as one quad per segment.
void Trail::CreateMeshSceneNode()
{
    using namespace glitch;
    boost::intrusive_ptr<video::CVertexStreams> streams = video::CVertexStreams::allocate(0x40003);
    vertexBuffer = GetVideoDriver()->createBuffer(0, 1, 0, 0, true);
    streams->setStream(0, video::SVertexStreamData(vertexBuffer, 0, 6, 3, sizeof(TrailVertex)));
    streams->setStream(1, video::SVertexStreamData(vertexBuffer, 28, 6, 2, sizeof(TrailVertex)));
    streams->setStream(2, video::SVertexStreamData(vertexBuffer, 24, 1, 4, sizeof(TrailVertex)));
    streams->vertexCount = vertexCount;

    char* vertexData = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Trail\\Trail.cpp", 107, 2)
        char[vertexCount * sizeof(TrailVertex)];
    vertexBuffer->reset(vertexCount * sizeof(TrailVertex), vertexData, true);
    {
        video::SMapBufferWrite mapped(vertexBuffer, video::EBMA_WRITE_DISCARD);
        memset(mapped.data, 0, vertexCount * sizeof(TrailVertex));
    }
    vertexBuffer->commit();

    video::SPrimitiveStream primitives;
    {
        boost::intrusive_ptr<video::IBuffer> indexBuffer = GetVideoDriver()->createBuffer(1, 1, 0, 0, true);
        const unsigned int size = indexCount * sizeof(unsigned short);
        char* indexData = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Trail\\Trail.cpp", 125, 2) char[size];
        indexBuffer->reset(size, indexData, true);

        video::SMapBufferWrite indices(indexBuffer, video::EBMA_WRITE_DISCARD);
        unsigned short* out = static_cast<unsigned short*>(indices.data);
        for (unsigned int i = 1; i < static_cast<unsigned int>(trailPointCount); ++i) {
            const unsigned short vertex = (i - 1) * 2;
            const unsigned short following = i * 2;
            const unsigned short right = vertex + 1;
            out[0] = vertex;
            out[1] = right;
            out[2] = following;
            out[3] = vertex + 3;
            out[4] = following;
            out[5] = right;
            out += 6;
        }
        indices.reset();
        indexBuffer->commit();
        primitives.indices = indexBuffer;
        primitives.offset = 0;
        primitives.first = 0;
        primitives.minimum = 0;
        primitives.count = vertexCount;
        primitives.indexType = 1;
        primitives.primitiveType = 6;
    }

    material = GetVideoDriver()->materialRendererManager->createMaterialInstance(video::EMT_TRAIL);
    mesh = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Trail\\Trail.cpp", 151, 1)
        scene::CMeshBuffer(streams, primitives);

    boost::intrusive_ptr<video::ITexture> texture = GetVideoDriver()->textureManager->getTexture("./trail.tga", 0);
    const unsigned short id = material->renderer->getParameterID(video::ESPT_TEXTURE, 0);
    if (id != 0xffff)
        material->setParameter(id, 0, texture);

    boost::intrusive_ptr<scene::CMesh> trailMesh =
        new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Trail\\Trail.cpp", 162, 1) scene::CMesh();
    trailMesh->addMeshBuffer(mesh, material, boost::intrusive_ptr<video::CMaterialVertexAttributeMap>());
    meshSceneNode = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Trail\\Trail.cpp", 164, 1)
        scene::CMeshSceneNode(trailMesh, -1, Vector3(), core::quaternion(),
                              Vector3(1.0f, 1.0f, 1.0f));

    SceneManagerView* sceneManager = Application::GetInstance()->GetDevice()->sceneManager;
    if (meshSceneNode) {
        sceneManager->root->addChild(meshSceneNode);
        meshSceneNode->setName("TrailMesh");
        meshSceneNode->setAutomaticCulling(scene::EAC_OFF);
        meshSceneNode->setVisible(false);
    }
}

// Sizes the point ring and its index counts, allocates the zeroed point
// records and builds the mesh scene node.
bool Trail::Init(int pointCount, int unknownB, int unknownC, float width, float fadeDistance)
{
    trailMode = unknownB;
    trailScaleSquared = fadeDistance * fadeDistance;
    trailLifetime = unknownC;
    SetSegmentWidth(width);
    vertexCount = pointCount * 2;
    segmentCount = pointCount - 1;
    triangleCount = (pointCount - 1) * 2;
    indexCount = segmentCount * 4 + triangleCount;
    trailPointCount = pointCount;
    points = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Trail\\Trail.cpp", 58, 2)
        TrailPoint[pointCount];
    meshSceneNode = 0;
    unknown68 = false;
    CreateMeshSceneNode();
    return true;
}
