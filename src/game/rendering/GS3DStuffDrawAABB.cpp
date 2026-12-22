// Reconstructed from Miami retail assembly.
// GS3DStuff::draw3dAABB: build the eight box corners explicitly and queue
// twelve buffered debug lines between them, in the corner pairing retail
// uses. Retail fetches Application::GetInstance() first and leaves the
// result unused. SColor is a 4-byte aggregate (kept in memory, as in
// draw3DBoxBuffered).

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
    unsigned char c0;
    unsigned char c1;
    unsigned char c2;
    unsigned char alpha;
};
}
}

class GS3DStuff;

class Application {
public:
    static Application* GetInstance();
    GS3DStuff* GetGS3DStuff() { return gs3dStuff; }
private:
    GS3DStuff* gs3dStuff;
};

class GS3DStuff {
public:
    static void draw3dAABB(const glitch::core::aabbox3d<float>& box, glitch::video::SColor color);
    static void draw3DLineBuffered(const glitch::core::vector3d<float>& start,
                                   const glitch::core::vector3d<float>& end,
                                   glitch::video::SColor color);
};

void GS3DStuff::draw3dAABB(const glitch::core::aabbox3d<float>& box, glitch::video::SColor color)
{
    GS3DStuff* stuff = Application::GetInstance()->GetGS3DStuff();
    const float maxX = box.MaxEdge.X;
    const float maxZ = box.MaxEdge.Z;
    const float minZ = box.MinEdge.Z;
    const float maxY = box.MaxEdge.Y;
    const float minX = box.MinEdge.X;
    const float minY = box.MinEdge.Y;

    const glitch::core::vector3d<float> c0(maxX, maxY, maxZ);
    const glitch::core::vector3d<float> c1(maxX, minY, maxZ);
    const glitch::core::vector3d<float> c2(minX, maxY, maxZ);
    const glitch::core::vector3d<float> c3(minX, minY, maxZ);
    const glitch::core::vector3d<float> c4(maxX, maxY, minZ);
    const glitch::core::vector3d<float> c5(maxX, minY, minZ);
    const glitch::core::vector3d<float> c6(minX, maxY, minZ);
    const glitch::core::vector3d<float> c7(minX, minY, minZ);

    stuff->draw3DLineBuffered(c0, c1, color);
    stuff->draw3DLineBuffered(c1, c2, color);
    stuff->draw3DLineBuffered(c2, c3, color);
    stuff->draw3DLineBuffered(c3, c0, color);
    stuff->draw3DLineBuffered(c4, c5, color);
    stuff->draw3DLineBuffered(c5, c6, color);
    stuff->draw3DLineBuffered(c6, c7, color);
    stuff->draw3DLineBuffered(c7, c4, color);
    stuff->draw3DLineBuffered(c0, c4, color);
    stuff->draw3DLineBuffered(c1, c5, color);
    stuff->draw3DLineBuffered(c2, c6, color);
    stuff->draw3DLineBuffered(c3, c7, color);
}
