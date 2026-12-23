// NONMATCHING: Vehicle::SetUv 0x34e0f8, see VehicleSetUv.md.
// Additions to src/game/vehicles/Vehicle.cpp (unit tu-vehicle), in three parts.

// Part 1: into namespace glitch::video, before class ITexture. glitch::scene::IMesh and IMeshBuffer
// and the three intrusive_ptr_release overloads of part 2 must also be declared before
// boost::intrusive_ptr, because its destructor calls glitch::intrusive_ptr_release by qualified name.
enum E_BUFFER_MAP_ACCESS { EBMA_READ = 3, EBMA_WRITE = 4 };

class IBuffer {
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
    virtual void commitMapped();            // +0x24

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

    int referenceCount;                     // +0x04
    unsigned char unobserved08[0x16 - 0x08];
    unsigned char flags;                    // +0x16
    unsigned char mapState;                 // +0x17, low 5 bits: map count
};

struct SVertexStream {
    template<class T> const T& getElement(const void* data, unsigned int index) const
    {
        return *reinterpret_cast<const T*>(static_cast<const char*>(data) + index * stride);
    }

    IBuffer* buffer;                        // +0x00
    int offset;                             // +0x04
    unsigned char unobserved08[0x0e - 0x08];
    unsigned short stride;                  // +0x0e
};

struct CVertexStreams {
    // The streams follow the header: position, texture coordinates, spare coordinates.
    SVertexStream* getStreams() { return reinterpret_cast<SVertexStream*>(this + 1); }
    SVertexStream* getStream(unsigned int index) { return getStreams() + index; }

    unsigned char unobserved0[8];
    unsigned int vertexCount;               // +0x08
    unsigned char streamCount;              // +0x0c
    unsigned char unobserved0d[0x14 - 0x0d];
};

// Part 2: into namespace glitch, after boost::intrusive_ptr. ISceneNode also needs
// `virtual boost::intrusive_ptr<IMesh> getMesh() const;` as slot 62 (+0xf8).
inline void intrusive_ptr_release(video::IBuffer* buffer)
{
    reinterpret_cast<IReferenceCounted*>(buffer)->drop();
}

namespace video {
// Keeps a buffer mapped for the lifetime of the object.
template<E_BUFFER_MAP_ACCESS Access> class SMapBuffer {
public:
    explicit SMapBuffer(IBuffer* const& source) : buffer(source), data(source->map(Access)) {}
    ~SMapBuffer()
    {
        if (data)
            buffer.get()->unmap();
    }
    void* get() const { return data; }

private:
    boost::intrusive_ptr<IBuffer> buffer;
    void* data;
};
}

namespace scene {
class IMeshBuffer {
public:
    void* vtable;
    int referenceCount;                     // +0x04
    video::CVertexStreams* streams;         // +0x08
};

class IMesh {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual int getMeshBufferCount() const;                                  // +0x10
    virtual boost::intrusive_ptr<IMeshBuffer> getMeshBuffer(int index) const; // +0x14

    int referenceCount;                     // +0x04
};
}

inline void intrusive_ptr_release(scene::IMeshBuffer* buffer)
{
    reinterpret_cast<IReferenceCounted*>(buffer)->drop();
}

inline void intrusive_ptr_release(scene::IMesh* mesh)
{
    reinterpret_cast<IReferenceCounted*>(mesh)->drop();
}

// Part 3: the function.
static const char s_bodySkinMorpherMesh[] = "car_body-mesh-morpher-skin";
static const char s_bodyMorpherMesh[] = "car_body-mesh-morpher";
static const char s_bodyMesh[] = "car_body-mesh";

// Copies one of the spare texture coordinate sets over the active one: the first spare set, or a
// random one.
void Vehicle::SetUv(bool random)
{
    const char* const names[] = { s_bodySkinMorpherMesh, s_bodyMorpherMesh, s_bodyMesh };
    glitch::scene::ISceneNode* node = 0;
    for (int i = 0; i < 3; ++i) {
        node = sceneNode->getSceneNodeFromUID(names[i]);
        if (node)
            break;
    }
    if (!node)
        return;

    boost::intrusive_ptr<glitch::scene::IMesh> mesh = node->getMesh();
    for (int i = mesh.get()->getMeshBufferCount(); --i >= 0;) {
        boost::intrusive_ptr<glitch::scene::IMeshBuffer> held = mesh.get()->getMeshBuffer(i);
        glitch::scene::IMeshBuffer* const buffer = held.get();
        const unsigned int vertexCount = buffer->streams->vertexCount;
        const unsigned char streamCount = buffer->streams->streamCount;
        if (streamCount > 1) {
            unsigned char index = 2;
            if (random)
                index = static_cast<unsigned int>(rand()) % (streamCount - 1) + 2;
            glitch::video::SVertexStream* stream = buffer->streams->getStream(index);
            unsigned char* source = static_cast<unsigned char*>(
                stream->buffer->map(glitch::video::EBMA_READ)) + stream->offset;
            {
                glitch::video::SMapBuffer<glitch::video::EBMA_WRITE> mapping(
                    buffer->streams->getStream(1)->buffer);
                b2Vec2* coordinates = static_cast<b2Vec2*>(mapping.get());
                for (int vertex = 0; vertex < vertexCount; ++vertex) {
                    b2Vec2& target = coordinates[vertex];
                    const b2Vec2& value = stream->getElement<b2Vec2>(source, vertex);
                    const float u = value.x;
                    const float v = value.y;
                    target.x = u;
                    target.y = v;
                }
            }
            if (source)
                stream->buffer->unmap();
        }
    }
}
