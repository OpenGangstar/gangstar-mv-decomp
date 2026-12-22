// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/Message.cpp:77, :99. See src/game/world/WCH-LICENSE.txt.
// Miami offsets: animation object +88, timer +104, animationId +108,
// state +112 (WCH unknown80), untimed +149.

class AnimObject {
public:
    void Draw();
};

// HudElement's three interface bases (gangstar-wch-decomp src/game/hud/HudElement.h):
// IUpdatable at +0, IDrawable at +4, ITouchable at +8. Overriding their
// members makes GCC emit the retail non-virtual thunks (_ZThn4_ / _ZThn8_).
class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double elapsed) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class ITouchable {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    virtual ~HudElement();
};

class Message : public HudElement {
public:
    virtual ~Message();
    void setTimer(int duration);
    virtual void draw2d() const;

private:
    unsigned char unobserved12[76];
    AnimObject* animationObject;  // +88
    unsigned char unobserved92[12];
    int timer;                    // +104
    int animationId;              // +108
    int unknown112;               // +112
    unsigned char unobserved116[33];
    bool untimed;                 // +149
};

void Message::setTimer(int duration)
{
    if (duration == -1) {
        untimed = true;
    } else {
        timer = duration;
        untimed = false;
    }
}

void Message::draw2d() const
{
    if (animationId != -1 && unknown112 != -1)
        animationObject->Draw();
}
