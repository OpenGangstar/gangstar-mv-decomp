// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.cpp and TouchScreenBase.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
// Partial Miami storage view for update; no touch screen instances are created here.
class TouchScreenBase {
    struct TouchSlot {
        unsigned char pointStorage[24];
        double lastTouchTime;
        bool hasPoints;
        unsigned char unobserved33[11];
        bool active;
        long externalId;
    };

    unsigned char unobserved0[8];
    TouchSlot points[8];
    double currentTime;
    unsigned char unobserved456[4];
    int slotCount;

public:
    void update(double elapsed);
};

void TouchScreenBase::update(double elapsed)
{
    const double cleanupDelay = 0.5;
    currentTime = elapsed;

    for (int i = 0; i < 8; ++i) {
        TouchSlot& slot = points[i];
        if (!slot.hasPoints && slot.lastTouchTime + cleanupDelay < currentTime) {
            if (slot.active) {
                slot.active = false;
                slot.externalId = -1;
                if (slotCount == i)
                    slotCount = i - 1;
            }
        } else if (slot.active) {
            slotCount = i + 1;
        }
    }
}
