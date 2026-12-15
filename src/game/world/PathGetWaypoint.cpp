// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/Path.cpp:80. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view: the waypoint vector's begin/end pointers are at
// +104/+108 and the index is checked against its unsigned size.

namespace glitch {
namespace core {
template <class T> struct vector3d {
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

struct WaypointVector {
    unsigned int size() const { return end - begin; }
    const glitch::core::vector3d<float>& operator[](unsigned int index) const { return begin[index]; }
    glitch::core::vector3d<float>* begin; // +0
    glitch::core::vector3d<float>* end;   // +4
};

class Path {
public:
    bool getWaypoint(int index, glitch::core::vector3d<float>& position) const;

private:
    unsigned char unknown0[104];
    WaypointVector waypoints; // +104
};

bool Path::getWaypoint(int index, glitch::core::vector3d<float>& position) const
{
    if (static_cast<unsigned int>(index) >= waypoints.size())
        return false;
    position = waypoints[index];
    return true;
}
