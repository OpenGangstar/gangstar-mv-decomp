// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/TargetMarker.cpp:13-27 and TargetMarker.h.
// See src/game/world/WCH-LICENSE.txt.
// Retail translation unit TargetMarker.cpp (file symbol 3746), merged from the
// former hud-target-marker-lifetime and target-marker-init units.
// Partial Miami layout (28 bytes, see the getInstance() static).

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

class ASprite;

class TargetMarker {
public:
    TargetMarker();
    ~TargetMarker();
    void init(ASprite*, int, int);

private:
    ASprite* sprite;   // +0
    int markerFrame;   // +4
    int targetFrame;   // +8
    float depth;       // +12
    bool enabled;      // +16
    int offsetX;       // +20
    int offsetY;       // +24
};

TargetMarker::TargetMarker()
    : sprite(0), depth(0.0f), enabled(true), offsetX(0), offsetY(0)
{
}

TargetMarker::~TargetMarker()
{
}

void TargetMarker::init(ASprite* value, int marker, int target)
{
    sprite = value;
    markerFrame = marker;
    targetFrame = target;
}
