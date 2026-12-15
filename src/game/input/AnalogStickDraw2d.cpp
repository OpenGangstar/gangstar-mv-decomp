// Reconstructed from Miami retail assembly (WCH's AnalogStick::draw2d also
// tints the sprite; Miami uses HudElement::setAlpha/resetAlpha instead).
// Draws the stick base frame at the origin and the knob frame at its position.

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

class HudElement {
public:
    void setAlpha() const;
    void resetAlpha() const;

protected:
    void* vtable;
    unsigned char unobserved4[8];
    unsigned int flags;  // +12
};

class AnalogStick : public HudElement {
public:
    void draw2d() const;

private:
    unsigned char unobserved16[28];
    ASprite* sprite;   // +44
    int baseFrame;     // +48
    unsigned char unobserved52[56];
    float knobX;       // +108
    float knobY;       // +112
    unsigned char unobserved116[20];
    int knobFrame;     // +136
};

void AnalogStick::draw2d() const
{
    if (!(flags & 1))
        return;
    setAlpha();
    sprite->PaintFrame(baseFrame, 0, 0, 0);
    sprite->PaintFrame(knobFrame, static_cast<int>(knobX), static_cast<int>(knobY), 0);
    resetAlpha();
}
