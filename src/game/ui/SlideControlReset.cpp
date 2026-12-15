// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/SlideControl.cpp:143. See src/game/world/WCH-LICENSE.txt.
// Miami stores the three cleared values at +108/+112/+116 (WCH +76/+80/+84).

class SlideControl {
public:
    void reset();

private:
    unsigned char unobserved0[12];
    unsigned int flags;  // +12
    unsigned char unobserved16[92];
    float unknown108;
    float unknown112;
    float unknown116;
};

void SlideControl::reset()
{
    flags &= ~2u;
    unknown108 = 0.0f;
    unknown112 = 0.0f;
    unknown116 = 0.0f;
}
