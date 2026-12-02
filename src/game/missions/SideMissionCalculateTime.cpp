// Algorithm lead: pinned WCH SideMission.cpp at
// 69988911f45f44aa0abe5305ed57be7161e1d984; MIT notice in ../rendering/WCH-LICENSE.txt.
// Partial vector ABI declaration: by-value arguments use observed indirect copies.
extern "C" double sqrt(double);
namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(const vector3d&);
};
} }

class SideMission {
public:
    static int calculateTime(glitch::core::vector3d<float> from,
        glitch::core::vector3d<float> to, int timePerKilometer, int level);
};

typedef char SideMissionVectorExtent[sizeof(glitch::core::vector3d<float>) == 12 ? 1 : -1];

int SideMission::calculateTime(glitch::core::vector3d<float> from,
    glitch::core::vector3d<float> to, int timePerKilometer, int level)
{
    const float dx = from.X - to.X;
    const float dy = from.Y - to.Y;
    const float dz = from.Z - to.Z;
    const float distance = static_cast<float>(sqrt(static_cast<double>(dx * dx + dy * dy + dz * dz))) / 100000.0f;
    const float time = timePerKilometer * distance;
    const float levelFactor = (level * -2.5f + 100.0f) * 0.01f;
    const int seconds = static_cast<int>(time * levelFactor);
    return seconds >= 30 ? seconds * 1000 : 30000;
}
