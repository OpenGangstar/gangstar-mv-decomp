// Reconstructed from Miami retail assembly.
//
// ASprite::Renderer::AppendQuad maps the renderer's vertex buffer for writing
// and appends two triangles (six 24-byte vertices) for a destination rectangle,
// with texture coordinates scaled from the source rectangle. Vertex 3
// repeats vertex 2 field by field, reusing the converted left edge.

namespace glitch {

class IReferenceCounted {
public:
    void grab() const { ++ReferenceCounter; }
    bool drop() const;

private:
    void* vtable;
    mutable int ReferenceCounter;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted* object) { object->grab(); }
inline void intrusive_ptr_release(const IReferenceCounted* object) { object->drop(); }

namespace core {
template<class T> struct position2d { T X, Y; };
template<class T> struct rect {
    position2d<T> UpperLeftCorner;
    position2d<T> LowerRightCorner;
};
template<class T> struct vector2d {
    vector2d& operator=(const vector2d& other) { X = other.X; Y = other.Y; return *this; }
    void set(T nx, T ny) { X = nx; Y = ny; }
    T X, Y;
};
template<class T> struct vector3d {
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    void set(T nx, T ny, T nz) { X = nx; Y = ny; Z = nz; }
    T X, Y, Z;
};
}

namespace video {

struct SColor {
    unsigned char r, g, b, a;
};

enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 4 };

class IBuffer : public IReferenceCounted {
public:
    void* map(E_BUFFER_MAP_ACCESS access);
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
            intrusive_ptr_add_ref(px);
    }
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
    T* get() const { return px; }

private:
    T* px;
};
}

namespace glitch {
namespace video {
namespace detail {
template<class AccessType, AccessType Access>
class SMapBufferBase {
public:
    explicit SMapBufferBase(const boost::intrusive_ptr<IBuffer>& buffer)
        : Buffer(buffer), Data(buffer->map(Access))
    {
    }
    ~SMapBufferBase();
    void* get() const { return Data; }

private:
    boost::intrusive_ptr<IBuffer> Buffer;
    void* Data;
};
}

template<class AccessType, AccessType Access>
class SMapBuffer : public detail::SMapBufferBase<AccessType, Access> {
public:
    explicit SMapBuffer(const boost::intrusive_ptr<IBuffer>& buffer)
        : detail::SMapBufferBase<AccessType, Access>(buffer)
    {
    }
};
}
}

extern "C" void* memcpy(void* destination, const void* source, unsigned int size);

namespace {
struct QuadVertex {
    glitch::core::vector3d<float> Pos;
    glitch::core::vector2d<float> TCoords;
    unsigned int Color;
};

struct VertexSource {
    unsigned char unknown0[20];
    glitch::video::IBuffer* buffer;   // +20
};
}

class ASprite {
public:
    class Renderer {
    public:
        void AppendQuad(const glitch::core::rect<int>& destination,
                        const glitch::core::rect<int>& source,
                        const glitch::video::SColor& color);

    private:
        unsigned char unknown0[12];
        float m_scaleU;                 // +12
        float m_scaleV;                 // +16
        VertexSource* m_source;         // +20
        int m_vertexCount;              // +24
    };
};

void ASprite::Renderer::AppendQuad(const glitch::core::rect<int>& destination,
                                   const glitch::core::rect<int>& source,
                                   const glitch::video::SColor& color)
{
    const float u0 = source.UpperLeftCorner.X * m_scaleU;
    const float v0 = source.UpperLeftCorner.Y * m_scaleV;
    const float u1 = source.LowerRightCorner.X * m_scaleU;
    const float v1 = source.LowerRightCorner.Y * m_scaleV;

    boost::intrusive_ptr<glitch::video::IBuffer> buffer(m_source->buffer);
    glitch::video::SMapBuffer<glitch::video::E_BUFFER_MAP_ACCESS,
                              glitch::video::EBMA_WRITE> map(buffer);
    QuadVertex* vertices = static_cast<QuadVertex*>(map.get()) + m_vertexCount;
    m_vertexCount += 6;

    vertices[0].Pos.set(destination.LowerRightCorner.X, destination.LowerRightCorner.Y, 0);
    vertices[0].TCoords.set(u1, v1);
    memcpy(&vertices[0].Color, &color, sizeof(color));
    vertices[1].Pos.set(destination.LowerRightCorner.X, destination.UpperLeftCorner.Y, 0);
    vertices[1].TCoords.set(u1, v0);
    memcpy(&vertices[1].Color, &color, sizeof(color));
    const float left = destination.UpperLeftCorner.X;
    vertices[2].Pos.set(left, destination.LowerRightCorner.Y, 0);
    vertices[2].TCoords.set(u0, v1);
    memcpy(&vertices[2].Color, &color, sizeof(color));
    vertices[3].Pos.X = left;
    vertices[3].Pos.Y = vertices[2].Pos.Y;
    vertices[3].Pos.Z = vertices[2].Pos.Z;
    vertices[3].TCoords = vertices[2].TCoords;
    vertices[3].Color = vertices[2].Color;
    vertices[4] = vertices[1];
    vertices[5].Pos.set(destination.UpperLeftCorner.X, destination.UpperLeftCorner.Y, 0);
    vertices[5].TCoords.set(u0, v0);
    memcpy(&vertices[5].Color, &color, sizeof(color));
}
