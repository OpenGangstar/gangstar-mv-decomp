// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: Path waypoints vector at +104.

namespace glitch {
namespace core {
template<class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
} // namespace core
namespace video {
class IVideoDriver;
struct SColor {
    SColor(unsigned char alpha, unsigned char red, unsigned char green, unsigned char blue)
    {
        a = alpha;
        r = red;
        g = green;
        b = blue;
    }
    unsigned char r, g, b, a;
};
} // namespace video
} // namespace glitch

class GS3DStuff {
public:
    static void drawCircle(const glitch::core::vector3d<float>& center, float radius,
                           unsigned int segments, const glitch::video::SColor& color);
};

template<class T> class GameVector {
public:
    unsigned int size() const { return finish - start; }
    const T& operator[](unsigned int n) const { return start[n]; }

    T* start;
    T* finish;
    T* endOfStorage;
};

class Path {
public:
    void debug(glitch::video::IVideoDriver* driver, int highlight);

private:
    unsigned char unknown0[104];
    GameVector<glitch::core::vector3d<float> > waypoints; // +104
};

void Path::debug(glitch::video::IVideoDriver* driver, int highlight)
{
    for (int i = 0; (unsigned int)i < waypoints.size(); ++i) {
        glitch::video::SColor color = i == highlight
            ? glitch::video::SColor(255, 255, 0, 0)
            : glitch::video::SColor(255, 255, 255, 255);
        const glitch::core::vector3d<float>& waypoint = waypoints[i];
        glitch::core::vector3d<float> position(waypoint);
        position.Z += 50.0f;
        GS3DStuff::drawCircle(position, 100.0f, 360, color);
        if (i == 0)
            GS3DStuff::drawCircle(position, 10.0f, 360, color);
    }
}
