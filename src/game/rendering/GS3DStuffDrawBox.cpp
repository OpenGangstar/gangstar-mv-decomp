// Reconstructed from Miami retail assembly.
//
// drawBox draws the twelve edges of an axis-aligned box: the four top
// (MaxEdge.Y) edges, the four bottom edges and the four verticals.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d(T nx, T ny, T nz) : X(nx), Y(ny), Z(nz) {}
    T X, Y, Z;
};
template<class T> class aabbox3d {
public:
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}
namespace video {
struct SColor {
    unsigned char r, g, b, a;
};
}
}

class GS3DStuff {
public:
    static void draw3DLineBuffered(const glitch::core::vector3d<float>& start,
                                   const glitch::core::vector3d<float>& end,
                                   glitch::video::SColor color);
};

void drawBox(const glitch::core::aabbox3d<float>& box, const glitch::video::SColor& color)
{
    typedef glitch::core::vector3d<float> vector3df;
    const vector3df& minimum = box.MinEdge;
    const vector3df& maximum = box.MaxEdge;

    vector3df topMaxMax(maximum.X, maximum.Y, maximum.Z);
    vector3df topMaxMin(maximum.X, maximum.Y, minimum.Z);
    vector3df topMinMin(minimum.X, maximum.Y, minimum.Z);
    vector3df topMinMax(minimum.X, maximum.Y, maximum.Z);
    vector3df bottomMinMin(minimum.X, minimum.Y, minimum.Z);
    vector3df bottomMaxMin(maximum.X, minimum.Y, minimum.Z);
    vector3df bottomMaxMax(maximum.X, minimum.Y, maximum.Z);
    vector3df bottomMinMax(minimum.X, minimum.Y, maximum.Z);

    GS3DStuff::draw3DLineBuffered(topMaxMax, topMaxMin, color);
    GS3DStuff::draw3DLineBuffered(topMaxMin, topMinMin, color);
    GS3DStuff::draw3DLineBuffered(topMinMin, topMinMax, color);
    GS3DStuff::draw3DLineBuffered(topMinMax, topMaxMax, color);
    GS3DStuff::draw3DLineBuffered(bottomMinMin, bottomMaxMin, color);
    GS3DStuff::draw3DLineBuffered(bottomMaxMin, bottomMaxMax, color);
    GS3DStuff::draw3DLineBuffered(bottomMaxMax, bottomMinMax, color);
    GS3DStuff::draw3DLineBuffered(bottomMinMax, bottomMinMin, color);
    GS3DStuff::draw3DLineBuffered(topMaxMax, bottomMaxMax, color);
    GS3DStuff::draw3DLineBuffered(topMaxMin, bottomMaxMin, color);
    GS3DStuff::draw3DLineBuffered(bottomMinMin, topMinMin, color);
    GS3DStuff::draw3DLineBuffered(topMinMax, bottomMinMax, color);
}
