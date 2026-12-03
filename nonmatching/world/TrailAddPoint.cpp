// Adapted from MIT-licensed WCH Trail.cpp:194-221, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984. See WCH-LICENSE.txt.
namespace glitch {
namespace core {

template<class T> class vector3d {
public:
    T X, Y, Z;

    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
};

}

// Reference-counted prefix observed in Miami's IBuffer and drop().
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

    void grab() const
    {
        ++references;
    }

private:
    mutable unsigned int references;
};

namespace video {

enum E_BUFFER_MAP_ACCESS {
    WriteAccess = 5
};

class IBuffer : public IReferenceCounted {
public:
    void* map(E_BUFFER_MAP_ACCESS access);
};

class SMapBufferWrite {
public:
    explicit SMapBufferWrite(IBuffer* const& source) : buffer(source)
    {
        if (buffer)
            buffer->grab();
        data = source->map(WriteAccess);
    }

    ~SMapBufferWrite();

    void* getData() const { return data; }

private:
    IBuffer* buffer;
    void* data;
};

}
}

struct TrailPoint {
    glitch::core::vector3d<float> left;
    glitch::core::vector3d<float> right;
    int remainingLife;
};

namespace {

struct TrailVertex {
    glitch::core::vector3d<float> position;
    glitch::core::vector3d<float> auxiliary;
    unsigned int color;
    float u;
    float v;

    void operator=(const TrailVertex& other)
    {
        position = other.position;
        auxiliary = other.auxiliary;
        color = other.color;
        u = other.u;
        v = other.v;
    }
};

}

// Partial Miami declaration through the buffer pointer used by AddPoint.
class Trail {
public:
    virtual ~Trail();
    void AddPoint(glitch::core::vector3d<float>& left,
                  glitch::core::vector3d<float>& right, bool buildFlag);

private:
    void BuildPoint(int index, bool buildFlag);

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
    glitch::core::vector3d<float> lastAddedPoint;
    float trailScaleSquared;
    unsigned char fields64To75[12];
    glitch::video::IBuffer* vertexBuffer;
};

typedef char TrailPointExtent[sizeof(TrailPoint) == 28 ? 1 : -1];
typedef char TrailVertexExtent[sizeof(TrailVertex) == 36 ? 1 : -1];
typedef char TrailMapExtent[sizeof(glitch::video::SMapBufferWrite) == 8 ? 1 : -1];

void Trail::AddPoint(glitch::core::vector3d<float>& left,
                     glitch::core::vector3d<float>& right, bool buildFlag)
{
    glitch::video::SMapBufferWrite mapping(vertexBuffer);
    TrailVertex* vertices = static_cast<TrailVertex*>(mapping.getData());
    lastAddedPoint = left;

    for (int i = trailPointCount - 1; i > 0; --i) {
        points[i] = points[i - 1];
        const int current = 2 * i;
        const int previous = current - 2;
        vertices[current] = vertices[previous];
        const int destination = current + 1;
        const int source = current - 1;
        vertices[destination] = vertices[source];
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
