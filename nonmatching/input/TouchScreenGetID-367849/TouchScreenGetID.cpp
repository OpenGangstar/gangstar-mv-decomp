// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.cpp and TouchScreenBase.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
// This partial storage view uses the slot layout observed in the Miami constructor.
class TouchScreenBase {
    struct TouchSlot {
        unsigned char pointStorage[24];
        double lastTouchTime;
        unsigned char unobserved32[12];
        bool active;
        long externalId;
    };

    unsigned char unobserved0[8];
    TouchSlot points[8];

public:
    long getID(long externalId);
};

long TouchScreenBase::getID(long externalId)
{
    long freeSlot = -1;
    long i = 0;
    for (; i < 8; ++i) {
        if (points[i].externalId == externalId)
            return i;
        if (!points[i].active && freeSlot == -1)
            freeSlot = i;
    }

    // The retail fallback assumes a free slot for a new ID.
    // Exhaustion leaves the index at -1 and the access out of bounds.
    points[freeSlot].externalId = externalId;
    return freeSlot;
}
