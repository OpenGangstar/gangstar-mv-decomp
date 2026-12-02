// Nonmatching research: six bounded candidates; no exact retail-linked match.
// The original WCH-LICENSE.txt notice below refers here to ../../src/game/world/WCH-LICENSE.txt.
// WCH Trail.cpp:422 algorithm lead at 69988911f45f44aa0abe5305ed57be7161e1d984.
// MIT notice: WCH-LICENSE.txt. Miami buffer path and all accessed offsets are independent.
// Isolated storage/dispatch prefixes only; no instances of engine views are created.
namespace glitch {
namespace memory { enum E_MEMORY_HINT { MemoryHint0 = 0 }; }
namespace core {
    template<class T> class CMatrix4;
    template<class T> class aabbox3d;
    template<class T, memory::E_MEMORY_HINT H> class SAllocator;
}
namespace io { class IAttributes; struct SAttributeReadWriteOptions; }
}
namespace std {
    template<class T> struct char_traits;
    template<class C, class T, class A> class basic_string;
}
namespace glitch { namespace scene {
// The nineteen actual primary-table slots through setVisible. Uncalled return
// declarations follow the WCH semantic lead; no whole engine-header ABI claim.
class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void*);
    virtual unsigned int getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const std::basic_string<char, std::char_traits<char>,
                         core::SAllocator<char, memory::MemoryHint0> >&);
    virtual const core::aabbox3d<float>& getBoundingBox() const;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool);
};
} }
namespace glitch { namespace video {
enum E_BUFFER_MAP_ACCESS { ObservedMapAccess5 = 5 };
class IBuffer {
    const void* observedVtable;
public:
    int references;
    void* map(E_BUFFER_MAP_ACCESS);
};
struct SMapBufferWrite {
    IBuffer* buffer;
    void* data;
    explicit SMapBufferWrite(IBuffer* const& value) : buffer(value)
    {
        if (buffer) ++buffer->references;
        data = value->map(ObservedMapAccess5);
    }
    ~SMapBufferWrite();
};
} }

struct TrailPoint {
    float left[3];
    float right[3];
    int remainingLife;
};
// Actual mapped vertices have 36-byte stride and alpha at byte27. Other bytes
// are opaque here rather than a claim about the full engine vertex format.
struct TrailMappedVertex {
    unsigned char unobserved0[27];
    unsigned char alpha;
    unsigned char unobserved28[8];
};
struct TrailMeshBufferPrefix {
    const void* observedVtable;
    int references;
    void* vertexStreams;
    glitch::video::IBuffer* buffer;
    unsigned int unknown16;
    unsigned int indexCount;
    unsigned int firstVertex;
    unsigned int vertexCount;
};
class Trail {
public:
    virtual ~Trail();
    void Update();
private:
    int trailLifetime;
    float segmentWidth;
    int trailMode;
    int trailPointCount;
    int segmentCount;
    int triangleCount;
    int vertexCount;
    int indexCount;
    TrailPoint* points;
    int unknown40;
    int activePointCount;
    float lastAddedPoint[3];
    float trailScaleSquared;
    unsigned char color[4];
    bool unknown68;
    void* material;
    glitch::video::IBuffer* vertexBuffer;
    TrailMeshBufferPrefix* meshBuffer;
    glitch::scene::ISceneNode* meshSceneNode;
};

void Trail::Update()
{
    activePointCount = 0;
    for (int i = 0; i < trailPointCount; ++i) {
        const int life = points[i].remainingLife - 1;
        points[i].remainingLife = life > 0 ? life : 0;
        if (points[i].remainingLife <= 0) break;
        ++activePointCount;
    }
    const int activeIndexCount = activePointCount * 6 - 6;
    bool visible = false;
    if (activeIndexCount > 0) {
        TrailMeshBufferPrefix* buffer = meshBuffer;
        const int drawVertexCount = vertexCount;
        buffer->indexCount = activeIndexCount;
        buffer->firstVertex = 0;
        buffer->vertexCount = drawVertexCount;
        {
            glitch::video::SMapBufferWrite mapped(vertexBuffer);
            TrailMappedVertex* vertices = static_cast<TrailMappedVertex*>(mapped.data);
            for (int i = 0; i < trailPointCount; ++i) {
                const int alpha = static_cast<int>(static_cast<float>(points[i].remainingLife)
                    / trailLifetime * 192.0f);
                vertices[i * 2].alpha = static_cast<unsigned char>(alpha);
                vertices[i * 2 + 1].alpha = static_cast<unsigned char>(alpha);
            }
        }
        visible = true;
    }
    meshSceneNode->setVisible(visible);
}
