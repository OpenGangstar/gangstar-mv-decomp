// Reconstructed from Miami retail assembly.
// CustomSkyBoxSceneNode::setSkyColor recolors the sky dome's first mesh
// buffer through its mapped vertex color stream (attribute 18). Each of the
// 256 rows keeps a list of vertex indices; rows past 6 are white. Rows 0 to
// 6 use the five colors as follows:
// - rows 0 to 2: the first three colors, with the third channel brightened
//   by the fifth color's third channel (clamped to 255);
// - row 3: the fourth color;
// - rows 4 to 6: the third, second and first colors.
// IBuffer::unmap and the vertex streams release are inline, as in
// setCityColor. Field names are inferred from use.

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

enum E_VERTEX_ATTRIBUTE { EVA_COLOR = 18 };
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
        if (__builtin_expect((flags22 & 0x20) != 0, 1))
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
    if (__builtin_expect(--streams->referenceCount == 0, 0))
        delete streams;
}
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
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
};

static inline void brighten(glitch::video::SColor& color, unsigned char boost)
{
    const unsigned int value = color.c2 + boost;
    if (value > 255)
        color.c2 = 255;
    else
        color.c2 = value;
}

class CustomSkyBoxSceneNode {
public:
    void setSkyColor(glitch::video::SColor first, glitch::video::SColor second,
                     glitch::video::SColor third, glitch::video::SColor fourth,
                     glitch::video::SColor boost);

    unsigned char unknown0[0x134];
    VectorView<unsigned int>* skyRows[256];          // +0x134
    unsigned char unknown534[0x560 - 0x534];
    glitch::scene::IMeshSceneNodeView* skyNode;      // +0x560
};

void CustomSkyBoxSceneNode::setSkyColor(glitch::video::SColor first, glitch::video::SColor second,
                                        glitch::video::SColor third, glitch::video::SColor fourth,
                                        glitch::video::SColor boost)
{
    using namespace glitch::video;
    boost::intrusive_ptr<glitch::scene::IMesh> mesh = skyNode->getMesh();
    boost::intrusive_ptr<glitch::scene::IMeshBuffer> buffer = mesh->getMeshBuffer(0);
    boost::intrusive_ptr<CVertexStreams> streams = buffer->getVertexStreams();
    SVertexStream* stream = streams->getStream(EVA_COLOR, streams->streams, streams->streamsEnd);
    unsigned char* data =
        static_cast<unsigned char*>(stream->buffer->map(EBMA_WRITE_DISCARD)) + stream->offset;

    for (int row = 0; row < 256; ++row) {
        SColor color;
        color.c0 = 255;
        color.c1 = 255;
        color.c2 = 255;
        color.alpha = 255;
        switch (row) {
        case 6:
            color = first;
            break;
        case 4:
            color = third;
            break;
        case 5:
            color = second;
            break;
        case 3:
            color = fourth;
            break;
        case 2:
            color = third;
            brighten(color, boost.c2);
            break;
        case 1:
            color = second;
            brighten(color, boost.c2);
            break;
        case 0:
            color = first;
            brighten(color, boost.c2);
            break;
        }
        VectorView<unsigned int>* indices = skyRows[row];
        if (indices && indices->size()) {
            for (unsigned int i = 0; i < skyRows[row]->size(); ++i)
                *reinterpret_cast<SColor*>(data + (*skyRows[row])[i] * stream->stride) = color;
        }
    }

    if (data)
        stream->buffer->unmap();
}
