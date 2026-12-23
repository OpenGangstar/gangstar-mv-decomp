// MiniMap.cpp: one source for the retail translation unit MiniMap.cpp (STT_FILE #3493,
// retail path sources/Game/HUD/Elements/MiniMap.cpp), verified in per-TU mode
// (miami_tu_v1). Reconstructed from Miami retail assembly.
//
// Defined here: TargetMarker::getInstance, folded in from the ui-1 pool worker
// (TargetMarkerGetInstance.cpp). It is a header inline that retail keeps as a WEAK copy
// in this TU; its callers here are not matched yet, so it is marked used and listed in
// kept_weak. MiniMap itself is not matched yet.

class ASprite;

class TargetMarker {
public:
    TargetMarker();
    ~TargetMarker();

    // A function-local static, guarded by __cxa_guard_acquire/release.
    __attribute__((used)) static TargetMarker* getInstance()
    {
        static TargetMarker map;
        return &map;
    }

private:
    ASprite* sprite;   // +0
    int markerFrame;   // +4
    int targetFrame;   // +8
    float depth;       // +12
    bool enabled;      // +16
    int offsetX;       // +20
    int offsetY;       // +24
};
