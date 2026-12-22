// Reconstructed from Miami retail assembly.
//
// GS3DStuff::drawCircle draws a circle in the XY plane at center.Z, one
// octant arc per step: the eight symmetric points of each angle are
// joined to those of the previous angle, walking from 0 to PI/4.

extern "C" float sinf(float value);
extern "C" float cosf(float value);

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d(T nx, T ny, T nz) : X(nx), Y(ny), Z(nz) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    T X, Y, Z;
};
}
namespace video {
struct SColor {
    unsigned char r, g, b, a;
};
}
}

class Application {
public:
    static Application* GetInstance();
};

class GS3DStuff {
public:
    static void draw3DLineBuffered(const glitch::core::vector3d<float>& start,
                                   const glitch::core::vector3d<float>& end,
                                   glitch::video::SColor color);
    static void drawCircle(const glitch::core::vector3d<float>& center, float radius,
                           unsigned int segments, const glitch::video::SColor& color);
};

void GS3DStuff::drawCircle(const glitch::core::vector3d<float>& center, float radius,
                           unsigned int segments, const glitch::video::SColor& color)
{
    typedef glitch::core::vector3d<float> vector3df;
    Application* application = Application::GetInstance();
    (void)application;

    const float step = 6.28318548f / segments;
    float angle = 0.0f;
    float s = sinf(angle);
    float c = cosf(angle);
    s *= radius;
    c *= radius;

    vector3df previous1(center.X + s, center.Y + c, center.Z);
    vector3df previous2(center.X - s, center.Y - c, center.Z);
    vector3df previous3(center.X + s, center.Y - c, center.Z);
    vector3df previous4(center.X - s, center.Y + c, center.Z);
    vector3df previous5(center.X + c, center.Y + s, center.Z);
    vector3df previous6(center.X - c, center.Y - s, center.Z);
    vector3df previous7(center.X + c, center.Y - s, center.Z);
    vector3df previous8(center.X - c, center.Y + s, center.Z);

    while (angle <= 0.785398185f) {
        angle += step;
        s = sinf(angle);
        c = cosf(angle);
        s *= radius;
        c *= radius;

        vector3df current1(center.X + s, center.Y + c, center.Z);
        vector3df current2(center.X - s, center.Y - c, center.Z);
        vector3df current3(center.X + s, center.Y - c, center.Z);
        vector3df current4(center.X - s, center.Y + c, center.Z);
        vector3df current5(center.X + c, center.Y + s, center.Z);
        vector3df current6(center.X - c, center.Y - s, center.Z);
        vector3df current7(center.X + c, center.Y - s, center.Z);
        vector3df current8(center.X - c, center.Y + s, center.Z);

        draw3DLineBuffered(previous1, current1, color);
        draw3DLineBuffered(previous2, current2, color);
        draw3DLineBuffered(previous3, current3, color);
        draw3DLineBuffered(previous4, current4, color);
        draw3DLineBuffered(previous5, current5, color);
        draw3DLineBuffered(previous6, current6, color);
        draw3DLineBuffered(previous7, current7, color);
        draw3DLineBuffered(previous8, current8, color);

        previous1 = current1;
        previous2 = current2;
        previous3 = current3;
        previous4 = current4;
        previous5 = current5;
        previous6 = current6;
        previous7 = current7;
        previous8 = current8;
    }
}
