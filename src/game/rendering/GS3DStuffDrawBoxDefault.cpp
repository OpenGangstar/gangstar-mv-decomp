// Reconstructed from Miami retail assembly.
// drawBox(const aabbox3d<f32>&): build the eight box corners explicitly and
// queue twelve black buffered debug lines between them, in retail's corner
// pairing. Each call gets its own SColor(255, 0, 0, 0) temporary.

namespace glitch {
namespace core {
template <typename T>
struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X;
    T Y;
    T Z;
};

template <typename T>
struct aabbox3d {
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}
namespace video {
struct SColor {
    SColor(unsigned char a, unsigned char r, unsigned char g, unsigned char b)
        : c0(b), c1(g), c2(r), alpha(a) {}
    unsigned char c0;
    unsigned char c1;
    unsigned char c2;
    unsigned char alpha;
};
}
}

class GS3DStuff {
public:
    static void draw3DLineBuffered(const glitch::core::vector3d<float>& start,
                                   const glitch::core::vector3d<float>& end,
                                   glitch::video::SColor color);
};

void drawBox(const glitch::core::aabbox3d<float>& box)
{
    const glitch::core::vector3d<float>& lo = box.MinEdge;
    const glitch::core::vector3d<float>& hi = box.MaxEdge;

    const glitch::core::vector3d<float> c0(hi.X, hi.Y, hi.Z);
    const glitch::core::vector3d<float> c1(hi.X, hi.Y, lo.Z);
    const glitch::core::vector3d<float> c2(lo.X, hi.Y, lo.Z);
    const glitch::core::vector3d<float> c3(lo.X, hi.Y, hi.Z);
    const glitch::core::vector3d<float> c4(lo.X, lo.Y, lo.Z);
    const glitch::core::vector3d<float> c5(hi.X, lo.Y, lo.Z);
    const glitch::core::vector3d<float> c6(hi.X, lo.Y, hi.Z);
    const glitch::core::vector3d<float> c7(lo.X, lo.Y, hi.Z);

    GS3DStuff::draw3DLineBuffered(c0, c1, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c1, c2, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c2, c3, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c3, c0, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c4, c5, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c5, c6, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c6, c7, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c7, c4, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c0, c6, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c1, c5, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c4, c2, glitch::video::SColor(255, 0, 0, 0));
    GS3DStuff::draw3DLineBuffered(c3, c7, glitch::video::SColor(255, 0, 0, 0));
}
