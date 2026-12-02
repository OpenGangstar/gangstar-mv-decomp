// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/TargetMarker.cpp and TargetMarker.h.
// License retained in ../rendering/WCH-LICENSE.txt.
class ASprite;

// Partial storage view: only the three word stores observed in init.
// Later Miami fields differ from the reference and remain unmodeled.
class TargetMarker {
    ASprite* sprite;
    int markerFrame;
    int targetFrame;
public:
    void init(ASprite*, int, int);
};

void TargetMarker::init(ASprite* value, int marker, int target)
{
    sprite = value;
    markerFrame = marker;
    targetFrame = target;
}
