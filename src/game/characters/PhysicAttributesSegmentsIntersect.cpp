// Adapted from matched WCH PhysicAttributes.cpp:479 at
// 69988911f45f44aa0abe5305ed57be7161e1d984.
// Reference notice: src/game/world/WCH-LICENSE.txt.
// The isolated declarations describe the measured vector argument layout.
namespace glitch { namespace core {
template<class T> struct vector3d {
    T X;
    T Y;
    T Z;
};
} }

typedef glitch::core::vector3d<float> PositionVector;

class PhysicAttributes {
public:
    static bool SegmentsIntersect(const PositionVector& a, const PositionVector& b,
                                  const PositionVector& c, const PositionVector& d);
};

bool PhysicAttributes::SegmentsIntersect(const PositionVector& a, const PositionVector& b,
                                         const PositionVector& c, const PositionVector& d)
{
    if (a.X == b.X && a.Y == b.Y)
        return false;

    if (c.X == d.X && c.Y == d.Y)
        return false;

    const float denominator = (d.Y - c.Y) * (b.X - a.X) - (d.X - c.X) * (b.Y - a.Y);
    const float numeratorA = (d.X - c.X) * (a.Y - c.Y) - (d.Y - c.Y) * (a.X - c.X);
    const float numeratorB = (b.X - a.X) * (a.Y - c.Y) - (b.Y - a.Y) * (a.X - c.X);

    if (denominator == 0.0f)
        return !(numeratorA != 0.0f || numeratorB != 0.0f);

    const float u = numeratorA / denominator;
    const float v = numeratorB / denominator;
    return u >= 0.0f && u <= 1.0f && v >= 0.0f && v <= 1.0f;
}
