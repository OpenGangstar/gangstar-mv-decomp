// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.cpp and TouchScreenBase.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
// Partial slot view: constructor and accessors establish offset/stride only.
class TouchScreenBase {
    struct __attribute__((aligned(8))) TouchSlot {
        unsigned char unobserved0[44];
        bool active;
        unsigned char unobserved45[11];
    };
    unsigned char unobserved0[8];
    TouchSlot points[8];
public:
    void clear();
    void clearTouchPoint(long id);
};

void TouchScreenBase::clear()
{
    for (int i = 0; i < 8; ++i)
        points[i].active = false;
}

void TouchScreenBase::clearTouchPoint(long id)
{
    points[id].active = false;
}
