// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/Trail.cpp:358. See src/game/world/WCH-LICENSE.txt.
// Miami writes the two vertices of a trail point through a mapped glitch
// vertex buffer (+76) held by an SMapBufferWrite scope object, and scales the
// texture distance by 1/1000. Only the Trail fields consumed here are laid out.

extern "C" double sqrt(double value);

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T> operator-() const { return vector3d<T>(-X, -Y, -Z); }
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T> operator*(const T value) const
    {
        return vector3d<T>(X * value, Y * value, Z * value);
    }
    vector3d<T> crossProduct(const vector3d<T>& p) const
    {
        return vector3d<T>(Y * p.Z - Z * p.Y, Z * p.X - X * p.Z, X * p.Y - Y * p.X);
    }
    vector3d<T>& normalize();

    T X;
    T Y;
    T Z;
};
} // namespace core

namespace video {
// Access mode 5 is the only one observed here.
enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 5 };

class IBuffer {
public:
    virtual void destroy();
    void grab() { ++referenceCount; }
    void* map(E_BUFFER_MAP_ACCESS access);

private:
    int referenceCount; // +4
};

class BufferPtr {
public:
    BufferPtr(const BufferPtr& other) : pointer(other.pointer)
    {
        if (pointer)
            pointer->grab();
    }
    IBuffer* operator->() const { return pointer; }

private:
    IBuffer* pointer;
};

// Maps a buffer for writing for the lifetime of the scope object.
struct SMapBufferWrite {
    SMapBufferWrite(const BufferPtr& target, E_BUFFER_MAP_ACCESS access)
        : buffer(target), data(target->map(access))
    {
    }
    ~SMapBufferWrite();

    BufferPtr buffer;
    void* data;
};
} // namespace video
} // namespace glitch

typedef glitch::core::vector3d<float> Vector3;

struct TrailColor {
    unsigned char r;
    unsigned char g;
    unsigned char b;
    unsigned char a;
};

struct TrailVertex {
    Vector3 position;  // +0
    Vector3 normal;    // +12
    TrailColor color;  // +24
    float u;           // +28
    float v;           // +32
};

struct TrailPoint {
    Vector3 left;       // +0
    Vector3 right;      // +12
    int remainingLife;  // +24
};

static const float g_trailTexOffsetY[3][2] = {
    {0.0f, 1.0f},
    {0.25f, 0.5f},
    {0.5f, 0.75f},
};

class Trail {
public:
    void BuildPoint(int index, bool transparent);

private:
    int unknown0;
    int trailLifetime;      // +4
    float segmentWidth;     // +8
    int trailMode;          // +12
    unsigned char unknown16[20];
    TrailPoint* points;     // +36
    int unknown40;
    int activePointCount;   // +44
    unsigned char unknown48[16];
    TrailColor color;       // +64
    unsigned char unknown68[8];
    glitch::video::BufferPtr vertexBuffer; // +76
};

void Trail::BuildPoint(int index, bool transparent)
{
    Vector3 direction;
    if (index == 0)
        direction = points[0].left - points[1].left;
    else
        direction = points[index - 1].left - points[index].left;
    direction.normalize();

    Vector3 normal;
    // right x direction, written with the operand order of the retail code.
    const Vector3 right = points[index].right;
    normal.X = -direction.Y * right.Z + direction.Z * right.Y;
    normal.Y = -direction.Z * right.X + right.Z * direction.X;
    normal.Z = right.Y * -direction.X + direction.Y * right.X;
    normal.normalize();

    const Vector3& center = points[index].left;
    const float halfWidth = 0.5f * segmentWidth;
    Vector3 p1 = center - normal * halfWidth;
    Vector3 p2 = normal * halfWidth + center;
    float length = 0.0f;
    if (index != activePointCount) {
        Vector3 d = center - points[index + 1].left;
        length += (float)sqrt(d.X * d.X + d.Y * d.Y + d.Z * d.Z) / 1000.0f;
    }

    glitch::video::SMapBufferWrite mapped(vertexBuffer, glitch::video::EBMA_WRITE);
    TrailVertex* vertices = static_cast<TrailVertex*>(mapped.data);
    float leftU = 0.0f;
    float rightU = 0.0f;
    if (index == 0) {
        leftU = length + vertices[2].u;
        rightU = length + vertices[3].u;
    }

    TrailVertex& leftVertex = vertices[2 * index];
    TrailVertex& rightVertex = vertices[2 * index + 1];
    leftVertex.position = p1;
    leftVertex.color = color;
    rightVertex.position = p2;
    rightVertex.color = color;
    if (transparent) {
        leftVertex.u = 0.0f;
        leftVertex.v = 0.0f;
        rightVertex.u = 0.0f;
        rightVertex.v = 0.0f;
        rightVertex.color.a = 0;
        leftVertex.color.a = 0;
    } else {
        leftVertex.u = leftU;
        leftVertex.v = 1.0f - g_trailTexOffsetY[trailMode][1];
        rightVertex.u = rightU;
        rightVertex.v = 1.0f - g_trailTexOffsetY[trailMode][0];
    }
}
