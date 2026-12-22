// Research reconstruction of Miami CollisionHelpers::intersect (2D segment
// intersection). Vector helpers follow Box2D 2.0 b2Math.h (zlib licence,
// Copyright (c) 2006-2007 Erin Catto; altered excerpt, notice retained).
struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x_, float y_) : x(x_), y(y_) {}
    float x;
    float y;
};

inline b2Vec2 operator+(const b2Vec2& a, const b2Vec2& b) { return b2Vec2(a.x + b.x, a.y + b.y); }
inline b2Vec2 operator-(const b2Vec2& a, const b2Vec2& b) { return b2Vec2(a.x - b.x, a.y - b.y); }
inline b2Vec2 operator*(float s, const b2Vec2& a) { return b2Vec2(s * a.x, s * a.y); }
inline float b2Cross(const b2Vec2& a, const b2Vec2& b) { return a.x * b.y - a.y * b.x; }
inline float b2Abs(float a) { return __builtin_fabsf(a); }
template<typename T> inline T b2Min(T a, T b) { return a < b ? a : b; }
template<typename T> inline T b2Max(T a, T b) { return a > b ? a : b; }
inline b2Vec2 b2Min(const b2Vec2& a, const b2Vec2& b) { return b2Vec2(b2Min(a.x, b.x), b2Min(a.y, b.y)); }
inline b2Vec2 b2Max(const b2Vec2& a, const b2Vec2& b) { return b2Vec2(b2Max(a.x, b.x), b2Max(a.y, b.y)); }

namespace CollisionHelpers {

struct Segment2D {
    int unknown0;
    b2Vec2 start;
    b2Vec2 end;
};

bool intersect(const Segment2D& a, const Segment2D& b, float& t, float& s, b2Vec2& point);

bool intersect(const Segment2D& a, const Segment2D& b, float& t, float& s, b2Vec2& point)
{
    b2Vec2 aMin = b2Min(a.end, a.start);
    b2Vec2 aMax = b2Max(a.end, a.start);
    b2Vec2 bMin = b2Min(b.end, b.start);
    b2Vec2 bMax = b2Max(b.end, b.start);
    if (aMin.x > bMax.x || aMax.x < bMin.x || aMin.y > bMax.y || aMax.y < bMin.y)
        return false;

    b2Vec2 d1 = a.end - a.start;
    b2Vec2 d2 = b.end - b.start;
    b2Vec2 e = a.start - b.start;
    float uNum = b2Cross(e, d2);
    float vNum = b2Cross(e, d1);
    float denom = b2Cross(d2, d1);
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

}
