// Reconstructed from Miami retail assembly.
// GS3DStuff::drawPoint: draw a debug cube of half-size `size` centred on
// `position` raised by `heightOffset`, through the buffered box drawer.
// Retail fetches Application::GetInstance() before the static draw call
// (the returned pointer is unused after the static call resolves).

namespace glitch {
namespace core {
template <typename T>
struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    T X;
    T Y;
    T Z;
};

template <typename T>
struct aabbox3d {
    aabbox3d(const vector3d<T>& minEdge, const vector3d<T>& maxEdge)
        : MinEdge(minEdge), MaxEdge(maxEdge) {}
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}
namespace video {
struct SColor {
    unsigned int color;
};
}
}

class GS3DStuff {
public:
    static void drawPoint(glitch::core::vector3d<float> position, float heightOffset, float size,
                          glitch::video::SColor color);
    static void draw3DBoxBuffered(const glitch::core::aabbox3d<float>& box,
                                  glitch::video::SColor color);
};

class Application {
public:
    static Application* GetInstance();
    GS3DStuff* GetGS3DStuff() { return gs3dStuff; }
private:
    GS3DStuff* gs3dStuff;
};

void GS3DStuff::drawPoint(glitch::core::vector3d<float> position, float heightOffset, float size,
                          glitch::video::SColor color)
{
    const glitch::core::vector3d<float> minEdge(position.X - size, position.Y - size,
                                                heightOffset + position.Z - size);
    const glitch::core::vector3d<float> maxEdge(position.X + size, position.Y + size,
                                                heightOffset + position.Z + size);
    glitch::core::aabbox3d<float> box(minEdge, maxEdge);
    Application::GetInstance()->GetGS3DStuff()->draw3DBoxBuffered(box, color);
}
