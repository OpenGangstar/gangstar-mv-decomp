// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/Trail.cpp and TrailMgr.cpp. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view: segment width +8, last added point +48.

namespace glitch {
namespace core {
// The user copy constructor makes by-value vectors travel by reference.
template <class T> struct vector3d {
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    T X, Y, Z;
};
} // namespace core
} // namespace glitch

class Trail {
public:
    void SetSegmentWidth(float width);
    void SetLastAddedPoint(glitch::core::vector3d<float> point);
    void Render();

private:
    unsigned char unknown0[8];
    float segmentWidth;                     // +8
    unsigned char unknown12[36];
    glitch::core::vector3d<float> lastAdded; // +48
};

class TrailMgr {
public:
    void CleanUp();
};

void Trail::SetSegmentWidth(float width)
{
    segmentWidth = width;
}

void Trail::SetLastAddedPoint(glitch::core::vector3d<float> point)
{
    lastAdded = point;
}

void Trail::Render() {}

void TrailMgr::CleanUp() {}
