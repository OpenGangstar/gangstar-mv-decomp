// Reconstructed from Miami retail assembly.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
}
namespace video { struct SColor { unsigned char r, g, b, a; }; }
}

struct b2Vec2 { float x, y; };
struct b2Segment { b2Vec2 p1, p2; };

class b2Shape {
public:
    char pad0[8];
    b2Shape* m_next; // +8
};

class b2Body {
public:
    char pad0[100];
    b2Shape* m_shapeList; // +100
};

class Application {
public:
    static Application* GetInstance();
};

static const float PHYSICS_SCALE = 100.0f;

class GS3DStuff {
public:
    static void drawShape(b2Shape* shape, glitch::video::SColor color);
    static void drawBody(b2Body* body, glitch::video::SColor color);
    static void draw3DLineBuffered(const glitch::core::vector3d<float>& from,
                                   const glitch::core::vector3d<float>& to, glitch::video::SColor color);
    static void drawLine(glitch::core::vector3d<float> from, glitch::core::vector3d<float> to, float height,
                         glitch::video::SColor color);
    static void drawPoint(glitch::core::vector3d<float> point, float size, float height, glitch::video::SColor color);
    static void drawPoint(b2Vec2 point, float size, float height, glitch::video::SColor color);
    static void drawSegment(b2Segment segment, float height, glitch::video::SColor color);
};

void GS3DStuff::drawBody(b2Body* body, glitch::video::SColor color)
{
    for (b2Shape* shape = body->m_shapeList; shape; shape = shape->m_next)
        drawShape(shape, color);
}

void GS3DStuff::drawLine(glitch::core::vector3d<float> from, glitch::core::vector3d<float> to, float height,
                         glitch::video::SColor color)
{
    Application::GetInstance();
    from.Z += height;
    to.Z += height;
    draw3DLineBuffered(from, to, color);
}

void GS3DStuff::drawPoint(b2Vec2 point, float size, float height, glitch::video::SColor color)
{
    glitch::core::vector3d<float> position;
    position.X = point.x * PHYSICS_SCALE;
    position.Y = point.y * PHYSICS_SCALE;
    position.Z = 0.0f;
    drawPoint(position, size, height, color);
}

void GS3DStuff::drawSegment(b2Segment segment, float height, glitch::video::SColor color)
{
    glitch::core::vector3d<float> from;
    from.X = segment.p1.x * PHYSICS_SCALE;
    from.Y = segment.p1.y * PHYSICS_SCALE;
    from.Z = 0.0f;
    glitch::core::vector3d<float> to;
    to.X = segment.p2.x * PHYSICS_SCALE;
    to.Y = segment.p2.y * PHYSICS_SCALE;
    to.Z = 0.0f;
    drawLine(from, to, height, color);
}
