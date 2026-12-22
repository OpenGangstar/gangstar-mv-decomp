// SpyGauge::draw2d non-virtual thunk (+4). The body is the ui-2 worker's
// near match nonmatching/ui/SpyGaugeDraw2d.cpp with the interface bases
// added; only the thunk is credited to this unit.
// SpyGauge::draw2d, reconstructed from Miami retail assembly.

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

class Player {
public:
    static Player* s_player;
};

// Interface bases of the Miami HUD elements: primary at +0, drawable at +4,
// touchable at +8.
class HudThunkPrimary {
public:
    virtual ~HudThunkPrimary();
};

class HudThunkDrawable {
public:
    virtual ~HudThunkDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class HudThunkTouchable {
public:
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public HudThunkPrimary, public HudThunkDrawable, public HudThunkTouchable {
public:
    virtual ~HudElement();
    virtual void draw2d() const;

protected:
    unsigned int flags;  // +12
    unsigned char unobserved16[28];
    ASprite* sprite;     // +44
};

class SpyGauge : public HudElement {
public:
    virtual ~SpyGauge();
    virtual void draw2d() const;

private:
    unsigned char unobserved48[56];
    int needleX;         // +104
    unsigned char unobserved108[28];
    int backgroundFrame;  // +136
    int frontFrame;       // +140
};

void SpyGauge::draw2d() const
{
    if (Player::s_player) {
        if (flags & 1) {
            HudElement::draw2d();
            sprite->PaintFrame(backgroundFrame, 0, 0, 0);
            sprite->PaintFrame(frontFrame, 0, 0, 0);
            sprite->PaintFrame(150, needleX, 0, 0);
        }
    }
}
