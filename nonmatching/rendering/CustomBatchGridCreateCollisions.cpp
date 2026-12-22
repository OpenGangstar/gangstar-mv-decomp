// Reconstructed from Miami retail assembly.
//
// CCustomBatchGridSceneNode::CreateCollisions(void*) builds the Box2D
// collision bodies of one grid cell. It reads the cell's mesh-buffer
// vertex positions and hands each collision triangle (or quad, when a
// fourth index is present) to the static CreateCollisions overload.

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    void grab() const { ++ReferenceCounter; }
    bool drop() const;

private:
    mutable int ReferenceCounter;
};

namespace core {
template<class T> class vector3d {
public:
    vector3d(T nx, T ny, T nz) : X(nx), Y(ny), Z(nz) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    T X, Y, Z;
};
typedef vector3d<float> vector3df;
}

namespace video {
enum E_BUFFER_READ_MAP_ACCESS { EBRMA_READ = 1 };

class IBuffer : public IReferenceCounted {
public:
    void* map(E_BUFFER_READ_MAP_ACCESS access) const;
    void unmap() const
    {
        IBuffer* self = const_cast<IBuffer*>(this);
        const unsigned int count = self->MapState & 0x1F;
        if (count > 1) {
            self->MapState = (self->MapState & ~0x1F) | (count - 1);
        } else {
            if (self->Flags & 0x20)
                self->unmapImpl();
            self->MapState = 0;
        }
    }

private:
    virtual void method8();
    virtual void method12();
    virtual void method16();
    virtual void method20();
    virtual void method24();
    virtual void method28();
    virtual void method32();
    virtual void unmapImpl();      // +36

    unsigned char unknown8[14];
    unsigned char Flags;           // +22
    unsigned char MapState;        // +23: map count in the low five bits
};

struct SVertexStream {
    IBuffer* Buffer;
    unsigned int Offset;
    unsigned char unknown8[6];
    unsigned short Stride;         // +14
};

// Vertex stream header (20 bytes); the stream records follow it, the
// position stream first.
struct SVertexStreams {
    unsigned char unknown0[20];
    const SVertexStream* getPositionStream() const
    {
        return reinterpret_cast<const SVertexStream*>(this + 1);
    }
};

class CMeshBuffer : public IReferenceCounted {
public:
    SVertexStreams* VertexStreams; // +8
    IBuffer* IndexBuffer;          // +12
    unsigned int IndexOffset;      // +16
};
}
}

namespace boost {
template<class T>
class intrusive_ptr {
public:
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            px->drop();
    }
    T* operator->() const { return px; }

private:
    T* px;
};
}

template<class T> class GameAllocator;
class b2Body;

namespace std {
template<class T, class A> class vector;
}

namespace {
struct CollisionTriangle {
    unsigned short indices[4];
    bool oneSided;
    unsigned char unknown9;
};

struct CollisionInfo {
    short getType() const { return type; }
    short type;
    std::vector<b2Body*, GameAllocator<b2Body*> >* bodies;
    CollisionTriangle* begin;
    CollisionTriangle* end;
    unsigned int size() const { return end - begin; }
};

struct PoolRange {
    int group;
    int index;
};

struct PoolGroup {
    glitch::video::CMeshBuffer* meshBuffer;
    unsigned char unknown4[8];
    unsigned short firstCell;      // +12
    unsigned char unknown14[6];
};

struct MeshReference {
    PoolRange* ranges;
};

struct BatchCell {
    MeshReference* reference;      // +0
    int range;                     // +4
    unsigned char unknown8[28];
    unsigned short firstVertex;    // +36
    unsigned char unknown38[6];
    CollisionInfo* collision;      // +44
};

struct BatchGrid {
    unsigned char unknown0[8];
    char* cells;                   // +8
    unsigned char unknown12[8];
    PoolRange* ranges;             // +20
    unsigned char unknown24[8];
    PoolGroup* groups;             // +32
    unsigned char unknown36[76];
    int cellStride;                // +112

    BatchCell* cell(int index) const
    {
        return reinterpret_cast<BatchCell*>(cells + index * cellStride);
    }
};
}

class CCustomBatchGridSceneNode {
public:
    void CreateCollisions(void* cellId);
    static void CreateCollisions(const glitch::core::vector3df& a, const glitch::core::vector3df& b,
                                 const glitch::core::vector3df& c, bool oneSided, void* world,
                                 std::vector<b2Body*, GameAllocator<b2Body*> >* bodies,
                                 const glitch::core::vector3df& d, int triangle, bool solid);

private:
    unsigned char unknown0[300];
    BatchGrid* m_grid;             // +300
};

void CCustomBatchGridSceneNode::CreateCollisions(void* cellId)
{
    typedef glitch::core::vector3df vector3df;
    const int id = reinterpret_cast<int>(cellId);
    BatchGrid* grid = m_grid;
    CollisionInfo* info = grid->cell(id)->collision;
    const PoolRange& range = grid->ranges[id];
    BatchCell* meshCell = grid->cell(grid->groups[range.group].firstCell + range.index);
    const PoolRange& meshRange = meshCell->reference->ranges[meshCell->range];
    boost::intrusive_ptr<glitch::video::CMeshBuffer> meshBuffer(grid->groups[meshRange.group].meshBuffer);

    glitch::video::SVertexStreams* streams = meshBuffer->VertexStreams;
    const unsigned char* indices = static_cast<const unsigned char*>(
        meshBuffer->IndexBuffer->map(glitch::video::EBRMA_READ)) + meshBuffer->IndexOffset;
    const glitch::video::SVertexStream* positions = streams->getPositionStream();
    const unsigned char* vertices = static_cast<const unsigned char*>(
        positions->Buffer->map(glitch::video::EBRMA_READ)) + positions->Offset;
    const unsigned short firstVertex = meshCell->firstVertex;

    for (int i = 0; i < info->size(); ++i) {
        const CollisionTriangle& triangle = info->begin[i];
        vector3df a = *reinterpret_cast<const vector3df*>(
            vertices + (triangle.indices[0] + firstVertex) * positions->Stride);
        vector3df b = *reinterpret_cast<const vector3df*>(
            vertices + (triangle.indices[1] + firstVertex) * positions->Stride);
        vector3df c = *reinterpret_cast<const vector3df*>(
            vertices + (triangle.indices[2] + firstVertex) * positions->Stride);
        vector3df d(0, 0, 0);
        if (triangle.indices[3] != 0xFFFF)
            d = *reinterpret_cast<const vector3df*>(
                vertices + (triangle.indices[3] + firstVertex) * positions->Stride);
        CreateCollisions(a, b, c, triangle.oneSided, cellId, info->bodies, d, i,
                         info->getType() == 9 || info->getType() == 10);
    }

    if (vertices)
        streams->getPositionStream()->Buffer->unmap();
    if (indices)
        meshBuffer->IndexBuffer->unmap();
}
