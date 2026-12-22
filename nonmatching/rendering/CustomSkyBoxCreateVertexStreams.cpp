// Reconstructed from Miami retail assembly (emitted from
// CustomSkyBoxSceneNode.cpp).
// createVertexStreams allocates a vertex stream set and points each stream
// into one shared buffer of 36-byte vertices. The attribute picks the
// stream's offset and format:
// - 0: position, 3 floats at 0;
// - 17: normal, 3 floats at 12;
// - 18: color, 4 unsigned bytes at 24;
// - 1: texture coordinates, 2 floats at 28.
// It then sizes the buffer for vertexCount vertices, copies the vertices in
// through a scoped write mapping, and refreshes the buffer.
// The second parameter is unused. setStream is called through GCC's local
// IPA clone, which drops the constant bool argument. Field and flag names
// are inferred from use.

extern "C" void* memcpy(void* destination, const void* source, unsigned int size);
void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

#define CUSTOMSKYBOX_FILE \
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CustomSkyBoxSceneNode.cpp"

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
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
    T* get() const { return px; }
    T* operator->() const { return px; }
private:
    T* px;
};
}

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    void grab() const { ++referenceCounter; }
    bool drop() const;
private:
    mutable int referenceCounter;   // +4
};
inline void intrusive_ptr_add_ref(const IReferenceCounted* object)
{
    object->grab();
}
inline void intrusive_ptr_release(const IReferenceCounted* object)
{
    object->drop();
}

namespace video {
enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 4 };

class IBuffer : public IReferenceCounted {
public:
    virtual void slot2(); virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void update(int mode);   // slot 6
    virtual void slot7(); virtual void slot8();
    virtual void commitMapped();     // slot 9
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
    void refresh()
    {
        if ((!dirty || shadowed) && usage != 4)
            update(0);
    }
    unsigned char unknown8[0x15 - 8];
    unsigned char usage;      // +0x15
    union {
        unsigned char flags22;   // +0x16
        struct {
            unsigned char flag0 : 1;
            unsigned char shadowed : 1;   // bit 1
            unsigned char flag2 : 1;
            unsigned char dirty : 1;      // bit 3
            unsigned char flag4 : 1;
            unsigned char flag5 : 1;
        };
    };
    unsigned char mapState;   // +0x17: low 5 bits = map count
};

struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer;   // +0
    unsigned int offset;                    // +4
    unsigned short attribute;               // +8
    unsigned short unknownA;
    unsigned short componentCount;
    unsigned short stride;
};

struct SVertexStreamData {
    SVertexStreamData(const boost::intrusive_ptr<IBuffer>& buffer, unsigned int offset,
                      unsigned int valueType, unsigned short componentCount,
                      unsigned short stride)
        : buffer(buffer), offset(offset), valueType(valueType),
          componentCount(componentCount), stride(stride)
    {
    }
    boost::intrusive_ptr<IBuffer> buffer;   // +0
    unsigned int offset;                    // +4
    unsigned int valueType;                 // +8
    unsigned short componentCount;          // +0xc
    unsigned short stride;                  // +0xe
};

class CVertexStreams;
void CVertexStreams_setStream(CVertexStreams* streams, SVertexStream* stream,
                              const SVertexStreamData& data)
    __asm__("_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.3");

class CVertexStreams {
public:
    ~CVertexStreams();
    static boost::intrusive_ptr<CVertexStreams> allocate(unsigned int attributes);
    void setStream(unsigned int index, const SVertexStreamData& data)
    {
        CVertexStreams_setStream(this, streams + index, data);
    }
    int referenceCounter;         // +0
    unsigned int unknown4;
    unsigned int vertexCount;     // +8
    unsigned char unknownC;
    unsigned char streamCount;    // +0xd
    unsigned char unknownE[0x14 - 0xe];
    SVertexStream streams[1];     // +0x14
};
inline void intrusive_ptr_add_ref(CVertexStreams* streams)
{
    ++streams->referenceCounter;
}
inline void intrusive_ptr_release(CVertexStreams* streams)
{
    if (__builtin_expect(--streams->referenceCounter == 0, 0))
        delete streams;
}

class ScopedBufferMap {
public:
    ScopedBufferMap(boost::intrusive_ptr<IBuffer>& buffer, E_BUFFER_MAP_ACCESS access)
        : m_buffer(buffer), m_data(buffer->map(access))
    {
    }
    ~ScopedBufferMap()
    {
        if (m_data)
            m_buffer->unmap();
    }
    void* data() const { return m_data; }
private:
    boost::intrusive_ptr<IBuffer> m_buffer;
    void* m_data;
};
}
}

void operator delete(void*) throw();

struct vertex {
    float position[3];
    float normal[3];
    unsigned char color[4];
    float texcoord[2];
};

boost::intrusive_ptr<glitch::video::CVertexStreams> createVertexStreams(
    unsigned int attributes, unsigned int, unsigned int vertexCount, vertex* vertices,
    boost::intrusive_ptr<glitch::video::IBuffer>& buffer)
{
    using namespace glitch::video;
    boost::intrusive_ptr<CVertexStreams> streams = CVertexStreams::allocate(attributes);
    const SVertexStream* layout = streams->streams;
    for (unsigned int i = 0; i < streams->streamCount; ++i) {
        switch (static_cast<short>(layout[i].attribute)) {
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
    buffer->reset(size, CustomAlloc(size, CUSTOMSKYBOX_FILE, 131, 2), true);
    {
        ScopedBufferMap mapping(buffer, EBMA_WRITE);
        memcpy(mapping.data(), vertices, size);
    }
    buffer->refresh();
    return streams;
}
