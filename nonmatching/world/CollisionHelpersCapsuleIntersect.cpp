// Reconstructed from Miami retail assembly.
// Intersects two capsules: first their core segments, then each endpoint of
// one against the other's segment, within the summed radius. Reports the
// segment parameters (-1 when there is no contact).

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void SetZero()
    {
        x = 0.0f;
        y = 0.0f;
    }
    float LengthSquared() const { return x * x + y * y; }
    float x, y;
};

inline b2Vec2 operator-(const b2Vec2& a, const b2Vec2& b)
{
    return b2Vec2(a.x - b.x, a.y - b.y);
}

namespace CollisionHelpers {
class Segment2D {
public:
    Segment2D() {}
    Segment2D(const b2Vec2& s, const b2Vec2& e) : start(s), end(e) {}
    virtual float classify(const b2Vec2& point) const;
    b2Vec2 getClosestPoint(const b2Vec2& point, float& t) const;

    b2Vec2 start; // +4
    b2Vec2 end;   // +12
};

class Capsule2D : public Segment2D {
public:
    float radius; // +20
};

bool intersect(const Segment2D& a, const Segment2D& b, float& ta, float& tb, b2Vec2& point);

bool intersect(const Capsule2D& a, const Capsule2D& b, float& ta, float& tb, b2Vec2& point)
{
    tb = -1.0f;
    point = b2Vec2(0.0f, 0.0f);
    const float radiusA = a.radius, radiusB = b.radius;
    Segment2D segmentA(a.start, a.end);
    Segment2D segmentB(b.start, b.end);
    if (intersect(segmentA, segmentB, ta, tb, point))
        return true;
    b2Vec2 closestStart = segmentA.getClosestPoint(b.start, ta);
    const float radiusSq = (radiusA + radiusB) * (radiusA + radiusB);
    if (radiusSq > (closestStart - b.start).LengthSquared()) {
        tb = 0.0f;
        return true;
    }
    b2Vec2 closestEnd = segmentA.getClosestPoint(b.end, ta);
    if (radiusSq > (closestEnd - b.end).LengthSquared()) {
        tb = 1.0f;
        return true;
    }
    closestStart = segmentB.getClosestPoint(a.start, tb);
    if (radiusSq > (closestStart - a.start).LengthSquared()) {
        ta = 0.0f;
        return true;
    }
    closestEnd = segmentB.getClosestPoint(a.end, tb);
    if (radiusSq > (closestEnd - a.end).LengthSquared()) {
        ta = 1.0f;
        return true;
    }
    tb = -1.0f;
    ta = -1.0f;
    return false;
}
} // namespace CollisionHelpers
