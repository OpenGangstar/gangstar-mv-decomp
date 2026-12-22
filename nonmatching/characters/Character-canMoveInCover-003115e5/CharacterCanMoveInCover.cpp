// Character::canMoveInCover(bool) const, Miami reconstruction from retail assembly.
// Builds a probe segment beside the character, offset sideways from the cover direction, and asks
// getCoverPoint whether the cover shape still continues on that side. gDebugNPCCover draws the
// shape and the probe (blue when cover continues).
// b2Vec2/b2Segment follow the Box2D 2.0 layout used by GS3DStuffTestSegment.cpp.

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}

    float x, y;
};

inline b2Vec2 operator+(const b2Vec2& a, const b2Vec2& b) { return b2Vec2(a.x + b.x, a.y + b.y); }
inline b2Vec2 operator-(const b2Vec2& a, const b2Vec2& b) { return b2Vec2(a.x - b.x, a.y - b.y); }
inline b2Vec2 operator*(float s, const b2Vec2& a) { return b2Vec2(s * a.x, s * a.y); }

struct b2Segment {
    b2Vec2 p1, p2;
};

class b2Shape;

class b2Body {
public:
    const b2Vec2& GetPosition() const { return position; }

    unsigned char unobserved0[4];
    b2Vec2 position;                           // +4 (m_xf.position)
};

namespace glitch {
namespace video {
class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : b(blue), g(green), r(red), a(alpha) {}

    unsigned char b, g, r, a;
};
}
}

class GS3DStuff {
public:
    static void drawShape(b2Shape* shape, glitch::video::SColor color);
    static void drawSegment(b2Segment segment, float height, glitch::video::SColor color);
};

extern bool gDebugNPCCover;

class Character {
public:
    bool canMoveInCover(bool left) const;
    static int getCoverPoint(b2Shape* shape, float& fraction, b2Vec2& point, b2Segment& segment, bool side, bool);

    unsigned char unobserved0[0x3d4];
    bool coverSide;                            // 0x3d4
    unsigned char unobserved3d5[0x3f4 - 0x3d5];
    b2Vec2 coverDirection;                     // 0x3f4
    unsigned char unobserved3fc[0x42c - 0x3fc];
    b2Shape* coverShape;                       // 0x42c
    unsigned char unobserved430[0x550 - 0x430];
    b2Body* collisionBody;                     // 0x550
};

bool Character::canMoveInCover(bool left) const
{
    const b2Vec2& position = collisionBody->GetPosition();
    b2Segment segment;
    segment.p1 = position;
    b2Vec2 behind = position - coverDirection;
    b2Vec2 side(-coverDirection.y, coverDirection.x);
    b2Vec2 offset = 1.0025f * side;
    if (left) {
        segment.p1 = segment.p1 - side;
        segment.p2 = behind - offset;
    } else {
        segment.p1 = segment.p1 + side;
        segment.p2 = behind + offset;
    }
    float fraction;
    b2Vec2 point;
    int result = getCoverPoint(coverShape, fraction, point, segment, coverSide, false);
    if (gDebugNPCCover) {
        glitch::video::SColor color(255, 255, 255, 255);
        GS3DStuff::drawShape(coverShape, color);
        if (result != -1) {
            color.g = 0;
            color.r = 0;
        }
        GS3DStuff::drawSegment(segment, 400.0f, color);
    }
    return result != -1;
}
