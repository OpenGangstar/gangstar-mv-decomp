// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/Trail.cpp Trail::Update. See src/game/world/WCH-LICENSE.txt.
// Trail::Update ages every point and counts the live prefix. When at least
// two points are live, it sets the index range of the primitive stream
// (count, first index 0, vertex count). It then maps the vertex buffer for
// writing and fades each point's vertex pair by its remaining life
// (alpha = life / lifetime * 192). Miami uses glitch buffers
// (IBuffer::map through SMapBufferWrite) instead of the Irrlicht mesh
// buffer. Member names follow WCH; the stream fields are placeholders.

namespace glitch {
namespace core {
template <class T>
inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }
}

namespace video {
enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 5 };

class IBuffer {
public:
    virtual ~IBuffer();
    void grab() { ++referenceCounter; }
    void* map(E_BUFFER_MAP_ACCESS access);
private:
    int referenceCounter;   // +4
};

inline void intrusive_ptr_add_ref(IBuffer* buffer)
{
    buffer->grab();
}
}
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    T* operator->() const { return px; }
private:
    T* px;
};
}

namespace glitch { namespace video {
struct SMapBufferWrite {
    SMapBufferWrite(const boost::intrusive_ptr<IBuffer>& buffer, E_BUFFER_MAP_ACCESS access)
        : buffer(buffer), data(buffer->map(access))
    {
    }
    ~SMapBufferWrite();
    boost::intrusive_ptr<IBuffer> buffer;
    void* data;
};

struct S3DVertex {
    unsigned char unknown0[24];
    unsigned char b, g, r, a;   // +24
    unsigned char unknown28[8];
};

struct SPrimitiveStream {
    void setRange(int count, int first, int vertices)
    {
        indexCount = count;
        firstIndex = first;
        vertexCount = vertices;
    }
    unsigned char unknown0[20];
    int indexCount;    // +20
    int firstIndex;    // +24
    int vertexCount;   // +28
};
} }

class IMeshSceneNode {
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
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void setVisible(bool visible);
};

struct TrailPoint {
    unsigned char unknown0[24];
    int remainingLife;   // +24
};

class Trail {
public:
    void Update();

    int unknown0;
    int trailLifetime;                                            // +4
    unsigned char unknown8[8];
    int trailPointCount;                                          // +16
    unsigned char unknown20[8];
    int vertexCount;                                              // +28
    unsigned char unknown32[4];
    TrailPoint* points;                                           // +36
    unsigned char unknown40[4];
    int activePointCount;                                         // +44
    unsigned char unknown48[28];
    boost::intrusive_ptr<glitch::video::IBuffer> vertexBuffer;    // +76
    glitch::video::SPrimitiveStream* primitives;                  // +80
    IMeshSceneNode* meshSceneNode;                                // +84
};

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
    bool visible = false;
    if (activeIndexCount > 0) {
        primitives->setRange(activeIndexCount, 0, vertexCount);
        glitch::video::SMapBufferWrite map(vertexBuffer, glitch::video::EBMA_WRITE);
        glitch::video::S3DVertex* vertices = static_cast<glitch::video::S3DVertex*>(map.data);
        for (int i = 0; i < trailPointCount; ++i) {
            const unsigned char alpha = static_cast<unsigned char>(
                static_cast<float>(points[i].remainingLife) / trailLifetime * 192.0f);
            vertices[i * 2].a = alpha;
            vertices[i * 2 + 1].a = alpha;
        }
        visible = true;
    }
    meshSceneNode->setVisible(visible);
}
