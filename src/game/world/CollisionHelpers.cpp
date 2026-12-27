// CollisionHelpers.cpp: Miami translation unit (retail file symbol index 2033).
// Reconstructed from Miami retail assembly. The circle and segment shape
// classes have weak single-slot vtables (getType: circle 1, segment 2),
// emitted here through the inline constructors. b2Vec2 operators follow
// Box2D, written with member stores (x, then y) as retail evaluates them. The empty
// default constructor of their result also splits the basic block, so values computed before
// it keep their place (classify and the circle against segment test need this).
// getClosestPoint is folded in from the misc-2 pool worker.
// Base2D::getType is a retail-WEAK copy that nothing here calls. Only Base2D's vtable refers to it.

extern "C" float sqrtf(float);

// STLport's comparison helpers.
namespace std {
template <class T> inline const T& min(const T& a, const T& b) { return b < a ? b : a; }
template <class T> inline const T& max(const T& a, const T& b) { return a < b ? b : a; }
}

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

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::line3d<float> line3df;

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    float Normalize();
    float Length() const { return sqrtf(x * x + y * y); }
    float LengthSquared() const { return x * x + y * y; }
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
inline float b2Dot(const b2Vec2& a, const b2Vec2& b) { return a.x * b.x + a.y * b.y; }
inline float b2Cross(const b2Vec2& a, const b2Vec2& b) { return a.x * b.y - a.y * b.x; }
inline float b2Abs(float a) { return __builtin_fabsf(a); }

namespace CollisionHelpers {
vector3df getClosestPoint(const line3df& line, const vector3df& point);

// The common base of the shapes. Their inline constructors make this file emit its vtable.
class Base2D {
public:
    virtual int getType() { return 0; }
};

class Circle2D : public Base2D {
public:
    Circle2D(const b2Vec2& center, float radius) : center(center), radius(radius) {}
    virtual int getType() { return 1; }
    b2Vec2 center;   // +4
    float radius;    // +12
};

class Segment2D : public Base2D {
public:
    Segment2D(const b2Vec2& start, const b2Vec2& end) : start(start), end(end) {}
    virtual int getType() { return 2; }
    b2Vec2 getClosestPoint(const b2Vec2& point, float& t) const;
    float classify(const b2Vec2& point) const;
    b2Vec2 start;    // +4
    b2Vec2 end;      // +12
};

class Capsule2D : public Base2D {
public:
    // The end point is assigned as a whole in the body. The loop in canGoToPoint depends on it.
    Capsule2D(const b2Vec2& start, const b2Vec2& end, float radius) : start(start)
    {
        this->end = end;
        this->radius = radius;
    }
    virtual int getType() { return 3; }
    b2Vec2 start;    // +4
    b2Vec2 end;      // +12
    float radius;    // +20
};

bool intersect(const Segment2D& a, const Segment2D& b, float& ta, float& tb, b2Vec2& point);
bool intersect(const Circle2D& circle, const Segment2D& segment, float& t, b2Vec2& normal);
bool intersect(const Circle2D& circle, const Capsule2D& capsule, float& t, b2Vec2& normal);
bool intersect(const Capsule2D& a, const Capsule2D& b, float& ta, float& tb, b2Vec2& point);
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

// Closest point on the segment by projection, clamped to its ends. Reports the clamped ratio.
b2Vec2 CollisionHelpers::Segment2D::getClosestPoint(const b2Vec2& point, float& ratio) const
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
    b2Vec2 closest = start + ratio * direction;
    return closest;
}

// Side of the segment on which a point lies: the cross product of the segment's direction and
// the vector from the point to the segment's start.
float CollisionHelpers::Segment2D::classify(const b2Vec2& point) const
{
    b2Vec2 offset = start - point;
    b2Vec2 direction = end - start;
    return offset.y * direction.x - offset.x * direction.y;
}

// Intersects two segments. It first rejects segments whose bounding boxes are apart and nearly
// parallel ones. Then it solves for both segment parameters and checks that they are in range.
bool CollisionHelpers::intersect(const Segment2D& a, const Segment2D& b, float& t, float& s, b2Vec2& point)
{
    const b2Vec2 aMin(std::min(a.start.x, a.end.x), std::min(a.start.y, a.end.y));
    const b2Vec2 aMax(std::max(a.start.x, a.end.x), std::max(a.start.y, a.end.y));
    const b2Vec2 bMin(std::min(b.start.x, b.end.x), std::min(b.start.y, b.end.y));
    const b2Vec2 bMax(std::max(b.start.x, b.end.x), std::max(b.start.y, b.end.y));
    if (aMin.x > bMax.x || aMax.x < bMin.x || aMin.y > bMax.y || aMax.y < bMin.y)
        return false;

    b2Vec2 d1 = a.end - a.start;
    b2Vec2 d2 = b.end - b.start;
    b2Vec2 e = a.start - b.start;
    float uNum = e.x * d2.y - e.y * d2.x;
    float vNum = e.x * d1.y - e.y * d1.x;
    float denom = d2.x * d1.y - d2.y * d1.x;
    if (b2Abs(denom) < 0.015625f)
        return false;

    if (denom > 0.0f) {
        if (uNum < 0.0f || uNum > denom || vNum < 0.0f || vNum > denom)
            return false;
    } else {
        if (uNum > 0.0f || uNum < denom || vNum > 0.0f || vNum < denom)
            return false;
    }

    float inv = 1.0f / denom;
    t = uNum * inv;
    s = vNum * inv;
    point = a.start + t * d1;
    if (t < 0.0f || t > 1.0f || s < 0.0f || s > 1.0f)
        return false;
    return true;
}

// Tests whether a segment passes through a circle and returns the point closest to its centre.
bool CollisionHelpers::intersect(const Circle2D& circle, const Segment2D& segment, float& t, b2Vec2& closest)
{
    closest = segment.getClosestPoint(circle.center, t);
    const float radiusSq = circle.radius * circle.radius;
    b2Vec2 offset = closest - circle.center;
    return radiusSq > offset.LengthSquared();
}

// Reduces a circle against capsule test to a circle against segment test:
// the circle is grown by the capsule radius, and the capsule's axis becomes
// a temporary Segment2D.
bool CollisionHelpers::intersect(const Circle2D& circle, const Capsule2D& capsule, float& t, b2Vec2& normal)
{
    return intersect(Circle2D(circle.center, capsule.radius + circle.radius), Segment2D(capsule.start, capsule.end),
                     t, normal);
}

// Intersects two capsules: first their axes, then each end point of one against the other's
// axis, within the summed radius. Reports the segment parameters, -1 when there is no contact.
bool CollisionHelpers::intersect(const Capsule2D& a, const Capsule2D& b, float& ta, float& tb, b2Vec2& point)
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
