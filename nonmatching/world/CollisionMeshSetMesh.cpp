// Inactive research source; no credit. See CollisionMeshSetMesh.md.
// Additions to the class views of src/game/world/PhysicAttributes.cpp, in file order. The
// triangles member of CollisionMesh becomes GameVector<Triangle>; clear and push_back are
// members of GameVector; setMesh and Triangle are members of CollisionMesh.

namespace std {
struct __false_type {};

// STLport's own vector name, for the out-of-line members that setMesh calls. GameVector is
// this file's view of the same storage.
template <class T, class A> class vector {
public:
    void _M_fill_insert(T* position, size_t count, const T& value);
    void _M_insert_overflow_aux(T* position, const T& value, const __false_type&, size_t count,
                                bool atEnd);
};
} // namespace std

    // resize(0, value)
    void clear(const T& value)
    {
        if (size() != 0) {
            if (this->finish != this->start)
                this->finish = this->start;
        } else {
            reinterpret_cast<std::vector<T, GameAllocator<T> >*>(this)->_M_fill_insert(this->finish, 0, value);
        }
    }
    // E is the element type of the out-of-line growth function.
    template <class E> void push_back(const E& value)
    {
        if (this->finish != this->endOfStorage) {
            *reinterpret_cast<E*>(this->finish) = value;
            ++this->finish;
        } else {
            reinterpret_cast<std::vector<E, GameAllocator<E> >*>(this)->_M_insert_overflow_aux(
                reinterpret_cast<E*>(this->finish), value, std::__false_type(), 1, true);
        }
    }
namespace glitch {
namespace video {
struct MappedBuffer {
    unsigned char unknown0[12];
    char* data; // +12
};

struct SVertexStream {
    MappedBuffer* buffer;  // +0
    unsigned int offset;   // +4
    unsigned char unknown8[6];
    unsigned short stride; // +14
};

// The streams follow the header; the first one holds the positions.
class CVertexStreams {
public:
    const SVertexStream* begin() const { return reinterpret_cast<const SVertexStream*>(this + 1); }
    mutable int referenceCount; // +0
    unsigned char unknown4[4];
    int vertexCount;            // +8
    unsigned char unknown12[8];
};
} // namespace video
} // namespace glitch

namespace boost {
template <class T> class intrusive_ptr {
public:
    explicit intrusive_ptr(T* pointer) : px(pointer)
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            px->drop();
    }
    T* get() const { return px; }
    T* operator->() const { return px; }
private:
    T* px;
};

// This destructor stays out of line in retail.
template <> class intrusive_ptr<const glitch::video::CVertexStreams> {
public:
    intrusive_ptr(const glitch::video::CVertexStreams* pointer) : px(pointer)
    {
        if (px)
            ++px->referenceCount;
    }
    ~intrusive_ptr();
    const glitch::video::CVertexStreams* operator->() const { return px; }
private:
    const glitch::video::CVertexStreams* px;
};
} // namespace boost

namespace glitch {
namespace scene {
class CMeshBuffer : public IReferenceCounted {
public:
    boost::intrusive_ptr<const video::CVertexStreams> getVertexStreams() const { return streams; }
    video::CVertexStreams* streams;    // +8
    video::MappedBuffer* indexBuffer;  // +12
    unsigned int indexOffset;          // +16
    int indexCount;                    // +20
    unsigned char unknown24[10];
    unsigned short primitiveType;      // +34: 6 is a triangle list
};

class IMesh {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual int getMeshBufferCount() const;                               // +16
    virtual boost::intrusive_ptr<CMeshBuffer> getMeshBuffer(int i) const; // +20
};
} // namespace scene
} // namespace glitch

    struct Triangle {
        Triangle() {}
        Triangle(int first, int second, int third) : a(first), b(second), c(third) {}
        ~Triangle() {}
        int a, b, c;
    };
    void setMesh(boost::intrusive_ptr<glitch::scene::IMesh> mesh);
    GameVector<Triangle> triangles;            // +0x18
typedef std::vector<vector3df, GameAllocator<vector3df> > PointVector;

// Stands in for the retail clone of vector<vector3df>::resize(0, value).
void resizePointsToZero(GameVector<CollisionVertex>* points, const vector3df& value)
{
    if (points->size() != 0) {
        if (points->finish != points->start)
            points->finish = points->start;
    } else {
        reinterpret_cast<PointVector*>(points)->_M_fill_insert(&points->finish->value(), 0, value);
    }
}

// Reads positions from the first vertex stream.
class PositionReader {
public:
    PositionReader(const glitch::video::SVertexStream* source)
        : stream(source), data(reinterpret_cast<const vector3df*>(source->buffer->data + source->offset)) {}
    const vector3df& operator[](int i) const
    {
        return *reinterpret_cast<const vector3df*>(
            reinterpret_cast<const char*>(data) + stream->stride * i);
    }
private:
    const glitch::video::SVertexStream* stream;
    const vector3df* data;
};

// Reads the vertices, the triangles and the bounding box; the last buffer wins.
void CollisionMesh::setMesh(boost::intrusive_ptr<glitch::scene::IMesh> mesh)
{
    const int bufferCount = mesh->getMeshBufferCount();
    for (int i = 0; i < bufferCount; ++i) {
        boost::intrusive_ptr<glitch::scene::CMeshBuffer> buffer(mesh->getMeshBuffer(i).get());
        const int indexCount = buffer->indexCount;
        const int vertexCount = buffer->getVertexStreams()->vertexCount;
        int triangleCount = 0;
        switch (buffer->primitiveType) {
        case 6:
            triangleCount = indexCount / 3;
            break;
        }
        resizePointsToZero(&vertices, vector3df());
        resizePointsToZero(&transformed, vector3df());
        triangles.clear(Triangle());
        const unsigned short* indices = reinterpret_cast<const unsigned short*>(
            buffer->indexBuffer->data + buffer->indexOffset);
        const PositionReader positions(buffer->getVertexStreams()->begin());
        box.MaxEdge = vector3df(-3.40282347e+38f, -3.40282347e+38f, -3.40282347e+38f);
        box.MinEdge = vector3df(3.40282347e+38f, 3.40282347e+38f, 3.40282347e+38f);
        for (int j = 0; j < vertexCount; ++j) {
            vertices.push_back(positions[j]);
            transformed.push_back(positions[j]);
            box.addInternalPoint(positions[j]);
        }
        for (int j = 0; j < triangleCount; ++j) {
            const unsigned short* corner = indices + j * 3;
            Triangle triangle(corner[0], corner[1], corner[2]);
            triangles.push_back(triangle);
        }
    }
}

