// Reconstructed from Miami retail assembly.
// Nonmatching research candidate; see CollisionHelpersSegment2D.md.
// 2D variant of CollisionHelpers::getClosestPoint that also reports the
// clamped segment ratio.

// Box2D 2.0 vector helpers.
struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x_, float y_) : x(x_), y(y_) {}
    float x, y;
};

inline b2Vec2 operator+(const b2Vec2& a, const b2Vec2& b)
{
    b2Vec2 v(a.x + b.x, a.y + b.y);
    return v;
}
inline b2Vec2 operator-(const b2Vec2& a, const b2Vec2& b)
{
    b2Vec2 v(a.x - b.x, a.y - b.y);
    return v;
}
inline b2Vec2 operator*(float s, const b2Vec2& a)
{
    return b2Vec2(s * a.x, s * a.y);
}
inline float b2Dot(const b2Vec2& a, const b2Vec2& b) { return a.x * b.x + a.y * b.y; }

namespace CollisionHelpers {

class Segment2D {
public:
    b2Vec2 getClosestPoint(const b2Vec2& point, float& ratio) const;

    void* vtable;
    b2Vec2 start;               // +0x04
    b2Vec2 end;                 // +0x0c
};

b2Vec2 Segment2D::getClosestPoint(const b2Vec2& point, float& ratio) const
{
    const b2Vec2 direction = end - start;
    const float lengthSq = b2Dot(direction, direction);
    const float projection = b2Dot(point - start, direction);
    if (lengthSq > 0.0f) {
        if (projection < 0.0f) {
            ratio = 0.0f;
            return start;
        }
        if (lengthSq < projection) {
            ratio = 1.0f;
            return end;
        }
    } else {
        if (projection > 0.0f) {
            ratio = 0.0f;
            return start;
        }
        if (lengthSq > projection) {
            ratio = 1.0f;
            return end;
        }
    }
    ratio = projection / lengthSq;
    return start + ratio * direction;
}

}
