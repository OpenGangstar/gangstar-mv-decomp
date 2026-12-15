// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/BulletTraceManager.cpp:85. See src/game/world/WCH-LICENSE.txt.
// Miami differences (from retail assembly): the active count is incremented
// before the record is filled, the flag is stored as given and selects the
// impact copy, traces shorter than 400 units are stretched to 400, and the
// record carries a 3.0f width. Records are 56 bytes starting at +0x12c.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
};
} }

typedef glitch::core::vector3d<float> Vector3;

extern "C" long lrand48();
extern "C" double sqrt(double);

struct BulletTraceRecord {
    Vector3 start;      // +0x00
    Vector3 direction;  // +0x0c
    Vector3 impact;     // +0x18
    bool flag;          // +0x24
    float current;      // +0x28
    float progress;     // +0x2c
    float rate;         // +0x30
    float width;        // +0x34
};

class BulletTraceManager {
public:
    void PlayBulletTrace(const Vector3& start, const Vector3& target, bool flag,
                         const Vector3& impact);

private:
    unsigned char unknown000[0x12c];
    BulletTraceRecord traces[8];    // +0x12c
    int activeTraces;               // +0x2ec
};

void BulletTraceManager::PlayBulletTrace(const Vector3& start, const Vector3& target,
                                         bool flag, const Vector3& impact)
{
    if (activeTraces < 8) {
        BulletTraceRecord& trace = traces[activeTraces++];
        trace.start = start;
        trace.direction = target;
        trace.flag = flag;
        if (flag)
            trace.impact = impact;
        trace.width = 3.0f;
        float dx = trace.direction.X - trace.start.X;
        float dy = trace.direction.Y - trace.start.Y;
        float dz = trace.direction.Z - trace.start.Z;
        float length = static_cast<float>(sqrt(static_cast<double>(dx * dx + dy * dy + dz * dz)));
        if (length < 400.0f) {
            float scale = 400.0f / length;
            trace.direction = Vector3(scale * dx + trace.start.X,
                                      scale * dy + trace.start.Y,
                                      scale * dz + trace.start.Z);
            length = 400.0f;
        }
        trace.progress = 250.0f / length;
        trace.rate = 400.0f / length;
        trace.current = trace.rate + (-0.01f * trace.progress) * static_cast<float>(lrand48() % 100);
        if (trace.current + trace.progress > 1.0f)
            trace.current = trace.rate - trace.progress - 0.001f;
    }
}
