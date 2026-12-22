// Reconstructed from Miami retail assembly.
// GS3DStuff::draw3DBoxBuffered: queue the twelve edges of an axis-aligned
// box as buffered debug lines. aabbox3d<f32>::getEdges and
// draw3DLineBuffered stay external. SColor is modelled as four bytes: as a
// byte-aligned aggregate it lives in memory, matching retail, which spills
// the colour to the stack and reloads it for every call.

namespace glitch {
namespace core {
template <typename T>
struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    T X;
    T Y;
    T Z;
};

template <typename T>
struct aabbox3d {
    void getEdges(vector3d<T>* edges) const;
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}
namespace video {
struct SColor {
    unsigned char c0;
    unsigned char c1;
    unsigned char c2;
    unsigned char alpha;
};
}
}

class GS3DStuff {
public:
    static void draw3DBoxBuffered(const glitch::core::aabbox3d<float>& box,
                                  glitch::video::SColor color);
    static void draw3DLineBuffered(const glitch::core::vector3d<float>& start,
                                   const glitch::core::vector3d<float>& end,
                                   glitch::video::SColor color);
};

void GS3DStuff::draw3DBoxBuffered(const glitch::core::aabbox3d<float>& box,
                                  glitch::video::SColor color)
{
    glitch::core::vector3d<float> edges[8];
    box.getEdges(edges);

    draw3DLineBuffered(edges[0], edges[1], color);
    draw3DLineBuffered(edges[0], edges[2], color);
    draw3DLineBuffered(edges[0], edges[4], color);
    draw3DLineBuffered(edges[1], edges[3], color);
    draw3DLineBuffered(edges[1], edges[5], color);
    draw3DLineBuffered(edges[2], edges[3], color);
    draw3DLineBuffered(edges[2], edges[6], color);
    draw3DLineBuffered(edges[3], edges[7], color);
    draw3DLineBuffered(edges[4], edges[5], color);
    draw3DLineBuffered(edges[4], edges[6], color);
    draw3DLineBuffered(edges[5], edges[7], color);
    draw3DLineBuffered(edges[6], edges[7], color);
}
