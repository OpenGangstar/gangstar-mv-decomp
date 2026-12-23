// Reconstructed from Miami retail assembly (emitted from CGameFactory.cpp).
// CLightFactory::createGeometry builds the geometry with the base
// CColladaFactory. For geometry whose name contains "car_body" it also
// copies vertex stream 1 of mesh buffer 0 into a new driver buffer: each
// vertex copies the stream's first 8 bytes. The copy is allocated with
// CustomAlloc, and the stream is pointed at it with offset 0 and a packed
// stride (component count * value type size). IBuffer::unmap and
// CVertexStreams::setStream are inline. Slot numbers and field names are
// inferred from use.

extern "C" char* strstr(const char* text, const char* pattern);
void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

#define CGAMEFACTORY_FILE "..\\..\\..\\project_vs2008/..\\sources\\Utils\\CGameFactory.cpp"

namespace glitch {
class IReferenceCounted {
public:
    void grab() const { ++referenceCounter; }
    virtual ~IReferenceCounted();
    void drop() const;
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
}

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
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        T* next = other.px;
        if (next)
            intrusive_ptr_add_ref(next);
        T* previous = px;
        px = next;
        if (previous)
            intrusive_ptr_release(previous);
        return *this;
    }
    T* operator->() const { return px; }
    T* get() const { return px; }
private:
    T* px;
};
}

namespace glitch {
namespace video {
enum E_BUFFER_MAP_ACCESS { EBMA_READ = 3, EBMA_WRITE = 4 };
class IBuffer : public IReferenceCounted {
public:
    virtual void slot2(); virtual void slot3(); virtual void slot4();
    virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8();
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
    unsigned char unknown8[0x16 - 8];
    unsigned char flags22;    // +0x16
    unsigned char mapState;   // +0x17: low 5 bits = map count
};

struct SPair {
    unsigned long long value;
};

namespace detail {
struct SVertexAttributeTypeInspection {
    static const unsigned char ValueTypeSize[];
};
}

struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer;   // +0
    unsigned int offset;                    // +4
    unsigned short unknown8;
    unsigned short valueType;               // +0xa
    unsigned short componentCount;          // +0xc
    unsigned short stride;                  // +0xe
};

struct SVertexStreamData {
    SVertexStreamData(const boost::intrusive_ptr<IBuffer>& buffer, unsigned int offset,
                      unsigned short valueType, unsigned short componentCount,
                      unsigned short stride)
        : buffer(buffer), offset(offset), valueType(valueType),
          componentCount(componentCount), stride(stride)
    {
    }
    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned short valueType;
    unsigned short componentCount;
    unsigned short stride;
};

class CVertexStreams {
public:
    void updateHomogeneityInternal(bool force);
    void setStream(unsigned int index, const SVertexStreamData& data)
    {
        SVertexStream& stream = getStreams()[index];
        stream.buffer = data.buffer;
        stream.offset = data.offset;
        stream.valueType = data.valueType;
        stream.componentCount = data.componentCount;
        stream.stride = data.stride;
        updateHomogeneityInternal(false);
    }
    int referenceCount;           // +0
    unsigned int unknown4;
    int vertexCount;              // +8
    unsigned char streamCount;    // +0xc
    unsigned char unknownD[0x14 - 0xd];

    // The streams are stored behind the object.
    SVertexStream* getStreams() { return reinterpret_cast<SVertexStream*>(this + 1); }
};

class IVideoDriver {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21();
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int type, int usage, unsigned int size,
                                                       void* data, bool own);   // slot 22
};
}

namespace scene {
class IMeshBuffer : public IReferenceCounted {
public:
    video::CVertexStreams* getVertexStreams() const { return vertexStreams; }
private:
    video::CVertexStreams* vertexStreams;   // +8
};
class IMesh : public IReferenceCounted {
public:
    virtual void slot2(); virtual void slot3(); virtual void slot4();
    virtual boost::intrusive_ptr<IMeshBuffer> getMeshBuffer(unsigned int index);   // slot 5
};
}

namespace collada {
class CColladaDatabase;
struct SGeometry {
    const char* id;     // +0
    const char* name;   // +4
};
class CColladaFactory {
public:
    virtual ~CColladaFactory();
    boost::intrusive_ptr<scene::IMesh> createGeometry(const CColladaDatabase& database,
                                                      video::IVideoDriver* driver,
                                                      SGeometry* geometry);
};
}
}

glitch::video::IVideoDriver* GetVideoDriver();

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    boost::intrusive_ptr<glitch::scene::IMesh> createGeometry(
        const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
        glitch::collada::SGeometry* geometry);
};

boost::intrusive_ptr<glitch::scene::IMesh> CLightFactory::createGeometry(
    const glitch::collada::CColladaDatabase& database, glitch::video::IVideoDriver* driver,
    glitch::collada::SGeometry* geometry)
{
    using namespace glitch::video;
    boost::intrusive_ptr<glitch::scene::IMesh> mesh =
        glitch::collada::CColladaFactory::createGeometry(database, driver, geometry);
    if (strstr(geometry->name, "car_body")) {
        boost::intrusive_ptr<glitch::scene::IMeshBuffer> meshBuffer = mesh->getMeshBuffer(0);
        glitch::scene::IMeshBuffer* const buffer = meshBuffer.get();
        CVertexStreams* streams = buffer->getVertexStreams();
        if (streams->streamCount > 1) {
            SVertexStream& stream = streams->getStreams()[1];
            const int vertexCount = streams->vertexCount;
            const unsigned short valueType = stream.valueType;
            const unsigned short componentCount = stream.componentCount;
            const unsigned char typeSize =
                detail::SVertexAttributeTypeInspection::ValueTypeSize[valueType];
            const unsigned int size = vertexCount * componentCount * typeSize;
            const unsigned int stride = componentCount * typeSize;
            unsigned char* source =
                static_cast<unsigned char*>(stream.buffer->map(EBMA_READ)) + stream.offset;
            boost::intrusive_ptr<IBuffer> copy = GetVideoDriver()->createBuffer(0, 0, 0, 0, true);
            copy->reset(size, CustomAlloc(size, CGAMEFACTORY_FILE, 304, 2), true);
            boost::intrusive_ptr<IBuffer> target = copy;
            SPair* destination = static_cast<SPair*>(copy->map(EBMA_WRITE));
            for (int i = 0; i < vertexCount; ++i)
                destination[i] = *reinterpret_cast<SPair*>(source + i * stream.stride);
            if (source)
                stream.buffer->unmap();
            {
                SVertexStreamData data(copy, 0, valueType, componentCount, stride);
                buffer->getVertexStreams()->setStream(1, data);
            }
            if (destination)
                target->unmap();
        }
    }
    return mesh;
}
