// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/SwipeButton.cpp:18. See src/game/world/WCH-LICENSE.txt.
// Miami offsets: flags +12, sprite +44, frame +48.

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

class SwipeButton {
public:
    void draw2d() const;

private:
    unsigned char unobserved0[12];
    unsigned int flags;  // +12
    unsigned char unobserved16[28];
    ASprite* sprite;     // +44
    int frame;           // +48
};

void SwipeButton::draw2d() const
{
    if (flags & 1)
        sprite->PaintFrame(frame, 0, 0, 0);
}
