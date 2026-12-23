// CollisionHelpers.cpp: Miami translation unit (retail file symbol index 2033).
// Reconstructed from Miami retail assembly. The circle and segment shape
// classes have weak single-slot vtables (getType: circle 1, segment 2),
// emitted here through the inline constructors. b2Vec2 operators follow
// Box2D, written with member stores (x, then y) as retail evaluates them.
// getClosestPoint is folded in from the misc-2 pool worker.
// Not matched yet: Segment2D::getClosestPoint and classify,
// the other intersect overloads and the static initializer.
// Base2D::getType and Capsule2D::getType are retail-WEAK copies reached only
// through unmatched code. They are kept_weak, emitted here as `used` inline
// virtuals.

extern "C" float sqrtf(float);

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& o) : X(o.X), Y(o.Y), Z(o.Z) {}
    vector3d operator+(const vector3d& o) const { return vector3d(X + o.X, Y + o.Y, Z + o.Z); }
    vector3d operator-(const vector3d& o) const { return vector3d(X - o.X, Y - o.Y, Z - o.Z); }
    vector3d operator*(const T v) const { return vector3d(X * v, Y * v, Z * v); }
    T dotProduct(const vector3d& o) const { return X * o.X + Y * o.Y + Z * o.Z; }
    T X, Y, Z;
};
template <class T> struct line3d {
    vector3d<T> start;
    vector3d<T> end;
};
}
}
typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::line3d<float> line3df;

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    float Normalize();
    float LengthSquared() const { return x * x + y * y; }
    float Length() const { return sqrtf(x * x + y * y); }
    float x;
    float y;
};

inline b2Vec2 operator+(const b2Vec2& a, const b2Vec2& b)
{
    b2Vec2 v;
    v.x = a.x + b.x;
    v.y = a.y + b.y;
    return v;
}
inline b2Vec2 operator-(const b2Vec2& a, const b2Vec2& b)
{
    b2Vec2 v;
    v.x = a.x - b.x;
    v.y = a.y - b.y;
    return v;
}
inline b2Vec2 operator*(float s, const b2Vec2& a)
{
    b2Vec2 v;
    v.x = s * a.x;
    v.y = s * a.y;
    return v;
}

namespace CollisionHelpers {
vector3df getClosestPoint(const line3df& line, const vector3df& point);

class Base2D {
public:
    virtual __attribute__((used)) int getType() { return 0; }
};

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
    Capsule2D(const b2Vec2& start, const b2Vec2& end, float radius) : start(start)
    {
        this->end.x = end.x;
        this->end.y = end.y;
        this->radius = radius;
    }
    virtual __attribute__((used)) int getType() { return 3; }
    b2Vec2 start;    // +4
    b2Vec2 end;      // +12
    float radius;    // +20
};

bool intersect(const Circle2D& circle, const Segment2D& segment, float& t, b2Vec2& normal);
bool intersect(const Circle2D& circle, const Capsule2D& capsule, float& t, b2Vec2& normal);
bool intersect(const Capsule2D& a, const Capsule2D& b, float& s, float& t, b2Vec2& point);
bool canGoToPoint(const Circle2D& circle, const Capsule2D& capsule, float& t, b2Vec2& destination);
bool canGoToPoint(const Capsule2D& obstacle, const Capsule2D& path, float& t, b2Vec2& destination);

// A corner around the obstacle that the path may turn to.
struct Detour {
    Detour() : distance(0.0f), blocked(false) {}
    Detour(const b2Vec2& position) : position(position), distance(0.0f), blocked(false) {}
    b2Vec2 position;
    float distance;  // +8, squared distance to the end of the path
    bool blocked;    // +12
};
}

// Closest point on a segment by projection onto the segment direction. The
// clamp tests compare the unnormalised projection with the squared length,
// so the comparisons flip when the length is not positive.
vector3df CollisionHelpers::getClosestPoint(const line3df& line, const vector3df& point)
{
    const vector3df offset = point - line.start;
    const vector3df direction = line.end - line.start;
    const float lengthSq = direction.dotProduct(direction);
    const float projection = offset.dotProduct(direction);
    if (lengthSq > 0.0f) {
        if (projection < 0.0f)
            return line.start;
        if (lengthSq < projection)
            return line.end;
    } else {
        if (projection > 0.0f)
            return line.start;
        if (lengthSq > projection)
            return line.end;
    }
    return line.start + direction * (projection / lengthSq);
}

// Reduces a circle against capsule test to a circle against segment test:
// the circle is grown by the capsule radius, and the capsule's axis becomes
// a temporary Segment2D.
bool CollisionHelpers::intersect(const Circle2D& circle, const Capsule2D& capsule, float& t, b2Vec2& normal)
{
    return intersect(Circle2D(circle.center, capsule.radius + circle.radius), Segment2D(capsule.start, capsule.end),
                     t, normal);
}

// Tests whether a circle can move along a capsule's axis. It sweeps the
// circle, grown by the capsule radius plus 0.1, against the axis segment:
// - no hit: t = 1, the destination is the segment end, and it returns true;
// - hit: the destination is pushed out from the circle centre along the
//   sum of the directions to the hit and to the segment start, and it
//   returns false.
bool CollisionHelpers::canGoToPoint(const Circle2D& circle, const Capsule2D& capsule, float& t,
                                    b2Vec2& destination)
{
    Segment2D segment(capsule.start, capsule.end);
    float radius = capsule.radius + circle.radius + 0.1f;
    Circle2D swept(circle.center, radius);
    b2Vec2 hit;
    if (!intersect(swept, segment, t, hit)) {
        t = 1.0f;
        destination = capsule.end;
        return true;
    }
    b2Vec2 direction = (hit - swept.center) + (capsule.start - swept.center);
    direction.Normalize();
    destination = radius * direction + swept.center;
    return false;
}

// Tests whether the path capsule passes an obstacle capsule. When it does not, the
// destination becomes one of the four corners around the obstacle: the one nearest to the
// path's end among those the path's start can reach, or among all four when none can be
// reached.
bool CollisionHelpers::canGoToPoint(const Capsule2D& obstacle, const Capsule2D& path, float& t,
                                    b2Vec2& destination)
{
    const b2Vec2 obstacleStart = obstacle.start;
    const b2Vec2 obstacleEnd = obstacle.end;
    const float obstacleRadius = obstacle.radius;
    const b2Vec2 pathStart = path.start;
    const b2Vec2 pathEnd = path.end;
    const float pathRadius = path.radius;

    destination = pathEnd;
    float s;
    b2Vec2 point;
    if (!intersect(obstacle, path, s, t, point))
        return true;

    const float startDistance = (obstacleStart - pathStart).Length();
    const float endDistance = (obstacleEnd - pathStart).Length();
    Detour detours[4];
    const float radius = obstacleRadius + pathRadius;
    b2Vec2 direction = obstacleEnd - obstacleStart;
    direction.Normalize();
    const b2Vec2 along = radius * direction;
    b2Vec2 nearCorner;
    b2Vec2 farCorner;
    if (startDistance < endDistance) {
        nearCorner = obstacleStart - along;
        farCorner = obstacleEnd + along;
    } else {
        nearCorner = obstacleEnd + along;
        farCorner = obstacleStart - along;
    }
    const b2Vec2 side = radius * b2Vec2(direction.y, -direction.x);
    detours[0] = Detour(nearCorner + side);
    detours[1] = Detour(nearCorner - side);
    detours[2] = Detour(farCorner + side);
    detours[3] = Detour(farCorner - side);

    bool reachable = false;
    for (int i = 0; i < 4; ++i) {
        float detourS;
        float detourT;
        b2Vec2 detourPoint;
        const Capsule2D detourPath(pathStart, detours[i].position, pathRadius);
        detours[i].blocked = intersect(obstacle, detourPath, detourS, detourT, detourPoint);
        reachable = reachable || !detours[i].blocked;
    }

    float nearest = 999999.0f;
    if (reachable) {
        for (int i = 0; i < 4; ++i) {
            if (!detours[i].blocked) {
                const float distance = (pathEnd - detours[i].position).LengthSquared();
                detours[i].distance = distance;
                if (nearest > distance) {
                    nearest = distance;
                    destination = detours[i].position;
                }
            }
        }
    } else {
        for (int i = 0; i < 4; ++i) {
            const float distance = (pathEnd - detours[i].position).LengthSquared();
            detours[i].distance = distance;
            if (nearest > distance) {
                nearest = distance;
                destination = detours[i].position;
            }
        }
    }
    return false;
}
