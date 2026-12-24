// Reconstructed from Miami retail assembly.
// MeshCollision.cpp translation unit (retail file symbol index 2349).
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/MeshCollision.cpp. See src/game/world/WCH-LICENSE.txt.
// The unit also carries glitch::ps::vHalf from the particle headers.
// Partial Miami ABI views; only the members used here are named.

extern "C" void* memset(void* destination, int value, unsigned int size);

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
template<class T> inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template<class T> inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }

template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d<T> operator-(const vector3d<T>& other) const { return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d<T>& normalize();
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
};

template<class T> class line3d {
public:
    line3d(const line3d& other) : start(other.start), end(other.end) {}
    vector3d<T> start;
    vector3d<T> end;
};

template<class T> class triangle3d {
public:
    triangle3d(const vector3d<T>& a, const vector3d<T>& b, const vector3d<T>& c)
        : pointA(a), pointB(b), pointC(c) {}
    bool getIntersectionWithLine(const vector3d<T>& linePoint, const vector3d<T>& lineVect,
        vector3d<T>& outIntersection) const;
    vector3d<T> pointA;
    vector3d<T> pointB;
    vector3d<T> pointC;
};

template<class T> class CMatrix4 {
public:
    CMatrix4()
    {
        memset(M, 0, 16 * sizeof(T));
        M[0] = (T)1;
        M[5] = (T)1;
        M[10] = (T)1;
        M[15] = (T)1;
        definitelyIdentityMatrix = true;
    }
    bool getInverse(CMatrix4<T>& out) const;
    void transformVect(vector3d<T>& vect) const
    {
        T vector[3];
        vector[0] = vect.X * M[0] + vect.Y * M[4] + vect.Z * M[8] + M[12];
        vector[1] = vect.X * M[1] + vect.Y * M[5] + vect.Z * M[9] + M[13];
        vector[2] = vect.X * M[2] + vect.Y * M[6] + vect.Z * M[10] + M[14];
        vect.X = vector[0];
        vect.Y = vector[1];
        vect.Z = vector[2];
    }

private:
    T M[16];
    bool definitelyIdentityMatrix;
};
typedef CMatrix4<float> matrix4;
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
    template<class U>
    intrusive_ptr(const intrusive_ptr<U>& other) : px(other.get())
    {
        if (px)
            px->grab();
    }
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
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
    T* get() const { return px; }

private:
    T* px;
};
}

namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
} // namespace ps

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

struct SVertexStreams {
    unsigned char unknown0[20];
    const SVertexStream* getPositionStream() const
    {
        return reinterpret_cast<const SVertexStream*>(this + 1);
    }
};
}

namespace scene {
class IMeshBuffer : public IReferenceCounted {
public:
    video::SVertexStreams* VertexStreams; // +8
    video::IBuffer* IndexBuffer;          // +12
    unsigned int IndexOffset;             // +16
    unsigned int VertexCount;             // +20
};

class IMesh : public IReferenceCounted {
public:
    virtual void method8() const;
    virtual void method12() const;
    virtual unsigned int getMeshBufferCount() const;                       // +16
    virtual boost::intrusive_ptr<IMeshBuffer> getMeshBuffer(unsigned int i) const; // +20
};

class ISceneNode : public IReferenceCounted {
public:
    virtual void method8() const;
    virtual void method12() const;
    virtual void method16() const;
    virtual void method20() const;
    virtual void method24() const;
    virtual void method28() const;
    virtual void method32() const;
    virtual void method36() const;
    virtual void method40() const;
    virtual void method44() const;
    virtual void method48() const;
    virtual void method52() const;
    virtual const core::matrix4& getAbsoluteTransformation() const; // +56
};
}
}

class MeshCollision {
public:
    MeshCollision(const glitch::scene::IMesh* mesh, const glitch::scene::ISceneNode* node);
    bool isRayCollideMesh(const glitch::core::line3d<float>& input) const;
    bool checkCollision(const glitch::core::triangle3d<float>& triangle,
                        const glitch::core::line3d<float>& line) const;

private:
    const glitch::scene::ISceneNode* node;                              // +0
    const glitch::scene::IMesh* mesh;                                   // +4
    mutable float lowerX, upperX, lowerY, upperY, lowerZ, upperZ;       // +8
    mutable float lengthSquared;                                        // +32
    mutable glitch::core::vector3d<float> rayDirection;                 // +36
};

MeshCollision::MeshCollision(const glitch::scene::IMesh* mesh, const glitch::scene::ISceneNode* node)
    : node(node), mesh(mesh)
{
}

// Rejects a triangle outside the ray's cached bounds, then requires the hit point to lie within the
// ray's length of both end points.
bool MeshCollision::checkCollision(const glitch::core::triangle3d<float>& triangle,
    const glitch::core::line3d<float>& line) const
{
    if (lowerX > triangle.pointA.X && lowerX > triangle.pointB.X && lowerX > triangle.pointC.X) return false;
    if (upperX < triangle.pointA.X && upperX < triangle.pointB.X && upperX < triangle.pointC.X) return false;
    if (lowerY > triangle.pointA.Y && lowerY > triangle.pointB.Y && lowerY > triangle.pointC.Y) return false;
    if (upperY < triangle.pointA.Y && upperY < triangle.pointB.Y && upperY < triangle.pointC.Y) return false;
    if (lowerZ > triangle.pointA.Z && lowerZ > triangle.pointB.Z && lowerZ > triangle.pointC.Z) return false;
    if (upperZ < triangle.pointA.Z && upperZ < triangle.pointB.Z && upperZ < triangle.pointC.Z) return false;
    glitch::core::vector3d<float> intersection;
    bool result = false;
    if (triangle.getIntersectionWithLine(line.start, rayDirection, intersection)) {
        const float fromStart = intersection.getDistanceFromSQ(line.start);
        const float toEnd = intersection.getDistanceFromSQ(line.end);
        result = fromStart < lengthSquared && toEnd < lengthSquared;
    }
    return result;
}

// The access takes an unsigned index; the triangle loop counts with an int.
static inline const glitch::core::vector3d<float>& vertexAt(
    const unsigned char* vertices, const glitch::video::SVertexStream* stream, unsigned int index)
{
    return *reinterpret_cast<const glitch::core::vector3d<float>*>(vertices + stream->Stride * index);
}

// Moves the ray into mesh space, caches its bounds, direction and squared length, then tests every
// vertex triple of each mesh buffer's position stream.
bool MeshCollision::isRayCollideMesh(const glitch::core::line3d<float>& input) const
{
    using namespace glitch::core;
    using namespace glitch::video;
    matrix4 inverse;
    node->getAbsoluteTransformation().getInverse(inverse);
    line3d<float> line(input);
    inverse.transformVect(line.start);
    inverse.transformVect(line.end);
    lowerX = min_(line.start.X, line.end.X);
    upperX = max_(line.start.X, line.end.X);
    lowerY = min_(line.start.Y, line.end.Y);
    upperY = max_(line.start.Y, line.end.Y);
    lowerZ = min_(line.start.Z, line.end.Z);
    upperZ = max_(line.start.Z, line.end.Z);
    rayDirection = (line.end - line.start).normalize();
    lengthSquared = line.start.getDistanceFromSQ(line.end);

    const unsigned int bufferCount = mesh->getMeshBufferCount();
    boost::intrusive_ptr<const glitch::scene::IMesh> meshRef(mesh);
    for (unsigned int b = 0; b < bufferCount; ++b) {
        boost::intrusive_ptr<const glitch::scene::IMeshBuffer> buffer(meshRef->getMeshBuffer(b));
        const unsigned char* indices = static_cast<const unsigned char*>(
            buffer->IndexBuffer->map(EBRMA_READ)) + buffer->IndexOffset;
        SVertexStreams* streams = buffer->VertexStreams;
        const SVertexStream* positions = streams->getPositionStream();
        const unsigned char* vertices = static_cast<const unsigned char*>(
            positions->Buffer->map(EBRMA_READ)) + positions->Offset;
        const unsigned int vertexCount = buffer->VertexCount;
        for (int i = 0; i < vertexCount; i += 3) {
            const vector3d<float> a =
                vertexAt(vertices, positions, i + 2);
            const vector3d<float> b =
                vertexAt(vertices, positions, i + 1);
            const vector3d<float> c =
                vertexAt(vertices, positions, i);
            triangle3d<float> triangle(a, b, c);
            if (checkCollision(triangle, line)) {
                if (vertices)
                    positions->Buffer->unmap();
                if (indices)
                    buffer->IndexBuffer->unmap();
                return true;
            }
        }
        if (vertices)
            streams->getPositionStream()->Buffer->unmap();
        if (indices)
            buffer->IndexBuffer->unmap();
    }
    return false;
}
