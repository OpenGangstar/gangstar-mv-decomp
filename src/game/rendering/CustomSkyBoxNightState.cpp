// Reconstructed from Miami retail assembly.
// CustomSkyBoxSceneNode::setNightState: when the city mesh exists and the
// state changes, rewrite every vertex Y of the city mesh's first mesh
// buffer (mapped position stream, attribute 1) as the saved original Y
// (vector of vector2d at +0x534) plus -0.25 at night or 0 by day. Driver
// option 16 is cleared for the update and restored afterwards. The vertex
// count is re-read through getVertexStreams() on every iteration.
// IBuffer::unmap is inline, as in setCityColor. Slot and option names are
// inferred from use.

namespace glitch {
class IReferenceCounted {
public:
    void drop() const;
};

namespace video {
struct SColor {
    unsigned char c0;
    unsigned char c1;
    unsigned char c2;
    unsigned char alpha;
};

enum E_VERTEX_ATTRIBUTE { EVA_POSITION = 1 };
enum E_BUFFER_MAP_ACCESS { EBMA_WRITE_DISCARD = 5 };

class IBuffer {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void commitMapped();   // slot 9

    void* map(E_BUFFER_MAP_ACCESS access);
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

    unsigned char unknown4[0x16 - 4];
    unsigned char flags22;            // +0x16
    unsigned char mapState;           // +0x17: low 5 bits = map count
};

struct SVertexStream {
    IBuffer* buffer;                  // +0
    unsigned int offset;              // +4
    unsigned char unknown8[6];
    unsigned short stride;            // +0xe
};

class CVertexStreams {
public:
    ~CVertexStreams();
    unsigned int getVertexCount() const { return vertexCount; }
    SVertexStream* getStream(E_VERTEX_ATTRIBUTE attribute, SVertexStream* begin,
                             SVertexStream* end);

    int referenceCount;               // +0
    unsigned int unknown4;
    unsigned int vertexCount;         // +8
    unsigned int unknownC;
    SVertexStream* streamsEnd;        // +0x10
    SVertexStream streams[1];         // +0x14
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

    bool getOption(unsigned int option) const { return (options & option) != 0; }

    unsigned char unknown4[0x88 - 4];
    unsigned int options;             // +0x88
};
}

namespace core {
template <typename T>
struct vector2d {
    T X;
    T Y;
};

template <typename T>
struct vector3d {
    T X;
    T Y;
    T Z;
};
}

namespace scene {
class IMeshBuffer;
class IMesh;
}

// Declared for the copy constructor; every copy here is elided.
void intrusive_ptr_add_ref(IReferenceCounted* object);

inline void intrusive_ptr_release(IReferenceCounted* object)
{
    object->drop();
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
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T* operator->() const { return px; }
private:
    T* px;
};
}

namespace glitch { namespace scene {
class IMeshBuffer : public IReferenceCounted {
public:
    boost::intrusive_ptr<video::CVertexStreams> getVertexStreams() const { return vertexStreams; }
private:
    unsigned char unknown0[8];
    boost::intrusive_ptr<video::CVertexStreams> vertexStreams;   // +8
};

class IMesh : public IReferenceCounted {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4();
    virtual boost::intrusive_ptr<IMeshBuffer> getMeshBuffer(unsigned int index);   // slot 5
};

class IMeshSceneNodeView {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40(); virtual void slot41(); virtual void slot42(); virtual void slot43();
    virtual void slot44(); virtual void slot45(); virtual void slot46(); virtual void slot47();
    virtual void slot48(); virtual void slot49(); virtual void slot50(); virtual void slot51();
    virtual void slot52(); virtual void slot53(); virtual void slot54(); virtual void slot55();
    virtual void slot56(); virtual void slot57(); virtual void slot58(); virtual void slot59();
    virtual void slot60(); virtual void slot61();
    virtual boost::intrusive_ptr<IMesh> getMesh();   // slot 62
};
} }

template <class T>
struct VectorView {
    T* start;
    T* finish;
    T* endOfStorage;
};

glitch::video::IVideoDriver* GetVideoDriver();

class CustomSkyBoxSceneNode {
public:
    void setNightState(bool night);

    unsigned char unknown0[0x534];
    VectorView<glitch::core::vector2d<float> > cityVertexHeights;   // +0x534
    unsigned char unknown540[0x564 - 0x540];
    glitch::scene::IMeshSceneNodeView* cityNode;   // +0x564
    unsigned char unknown568[0x570 - 0x568];
    bool nightState;                               // +0x570
};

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
        streams->getStream(glitch::video::EVA_POSITION, streams->streams, streams->streamsEnd);
    unsigned char* data = static_cast<unsigned char*>(
        stream->buffer->map(glitch::video::EBMA_WRITE_DISCARD)) + stream->offset;

    for (unsigned int i = 0; i < buffer->getVertexStreams()->getVertexCount(); ++i) {
        reinterpret_cast<glitch::core::vector3d<float>*>(data + i * stream->stride)->Y =
            offset + cityVertexHeights.start[i].Y;
    }

    driver->setOption(16, savedOption);

    if (data)
        stream->buffer->unmap();
}
