// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/AnimatedButton.cpp:25. See src/game/world/WCH-LICENSE.txt.

class AnimatedButton {
public:
    void grayOut(bool gray);

private:
    unsigned char unobserved0[12];
    unsigned int flags;  // +12
};

void AnimatedButton::grayOut(bool gray)
{
    if (gray)
        flags |= 32;
    else
        flags &= ~32u;
}
