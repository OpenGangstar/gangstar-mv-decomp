// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: Segment2D endpoints at +4 and +12.

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    float x, y;
};

inline b2Vec2 operator-(const b2Vec2& a, const b2Vec2& b)
{
    return b2Vec2(a.x - b.x, a.y - b.y);
}

namespace CollisionHelpers {
class Segment2D {
public:
    float classify(const b2Vec2& point) const;

private:
    int unknown0;
    b2Vec2 start; // +4
    b2Vec2 end;   // +12
};

float Segment2D::classify(const b2Vec2& point) const
{
    float dx = start.x - point.x;
    float dy = start.y - point.y;
    return -(dx * (end.y - start.y)) + dy * (end.x - start.x);
}
} // namespace CollisionHelpers
