// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/TargetMarker.cpp:13-27. See src/game/world/WCH-LICENSE.txt.
// Partial Miami layout (28 bytes, see the getInstance() static).

class ASprite;

class TargetMarker {
public:
    TargetMarker();
    ~TargetMarker();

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
