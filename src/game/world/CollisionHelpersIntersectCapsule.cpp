// Reconstructed from Miami retail assembly.
// CollisionHelpers::intersect(Circle2D, Capsule2D) reduces a circle
// against capsule test to a circle against segment test. The circle is
// grown by the capsule radius, and the capsule's axis becomes a temporary
// Segment2D. The shape classes have weak single-slot vtables (getType:
// circle 1, segment 2), which this unit emits as extras.

struct b2Vec2 {
    float x;
    float y;
};

namespace CollisionHelpers {
class Circle2D {
public:
    Circle2D(const b2Vec2& center, float radius) : center(center), radius(radius) {}
    virtual int getType() { return 1; }
    b2Vec2 center;   // +4
    float radius;    // +12
};

class Segment2D {
public:
    Segment2D(const b2Vec2& start, const b2Vec2& end) : start(start), end(end) {}
    virtual int getType() { return 2; }
    b2Vec2 start;    // +4
    b2Vec2 end;      // +12
};

class Capsule2D {
public:
    virtual int getType();
    b2Vec2 start;    // +4
    b2Vec2 end;      // +12
    float radius;    // +20
};

bool intersect(const Circle2D& circle, const Segment2D& segment, float& t, b2Vec2& normal);
bool intersect(const Circle2D& circle, const Capsule2D& capsule, float& t, b2Vec2& normal);
}

bool CollisionHelpers::intersect(const Circle2D& circle, const Capsule2D& capsule, float& t, b2Vec2& normal)
{
    return intersect(Circle2D(circle.center, capsule.radius + circle.radius), Segment2D(capsule.start, capsule.end),
                     t, normal);
}
