// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: Circle2D centre +4, radius +12.

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    float x, y;
};

inline b2Vec2 operator-(const b2Vec2& a, const b2Vec2& b)
{
    return b2Vec2(a.x - b.x, a.y - b.y);
}

inline float b2Dot(const b2Vec2& a, const b2Vec2& b)
{
    return a.x * b.x + a.y * b.y;
}

inline float b2DistanceSquared(const b2Vec2& a, const b2Vec2& b)
{
    b2Vec2 c = a - b;
    return b2Dot(c, c);
}

namespace CollisionHelpers {
class Segment2D {
public:
    b2Vec2 getClosestPoint(const b2Vec2& point, float& t) const;
};

class Circle2D {
public:
    int unknown0;
    b2Vec2 center; // +4
    float radius;  // +12
};

bool intersect(const Circle2D& circle, const Segment2D& segment, float& t, b2Vec2& closest)
{
    closest = segment.getClosestPoint(circle.center, t);
    float radiusSq = circle.radius * circle.radius;
    b2Vec2 d = closest - circle.center;
    return radiusSq > d.x * d.x + d.y * d.y;
}
} // namespace CollisionHelpers
