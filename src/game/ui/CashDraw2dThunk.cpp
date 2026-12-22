// Cash::draw2d non-virtual thunk (+4). The body is ui-1's near match
// nonmatching/ui/CashDraw2d.cpp with the interface bases added; only the
// thunk is credited to this unit.
// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/Cash.cpp (Cash::draw2d). Its MIT notice is retained in
// WCH-LICENSE.txt. Miami gates the draw on Player::s_player, wraps it in
// HudElement::setAlpha/resetAlpha and draws the cash icon once, measured
// from the sprite frame bounding rectangle.

struct FrameRect {
    int left;
    int right;
};

class ASprite {
public:
    const FrameRect* GetFrameBoundingRect(int frame) const;
    void PaintFrame(int frame, int x, int y, int flags) const;

    int GetFrameWidth(int frame) const
    {
        return GetFrameBoundingRect(frame)->right - GetFrameBoundingRect(frame)->left;
    }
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
    void setAlpha() const;
    void resetAlpha() const;

protected:
    unsigned int flags;
    unsigned char unknown10[44 - 16];
    ASprite* sprite;
};

class Cash : public HudElement {
public:
    virtual ~Cash();
    virtual void draw2d() const;
    void drawCash(int value, int& x, int y) const;

private:
    unsigned char unknown30[88 - 48];
    int cash;
    unsigned char unknown5c[104 - 92];
    int iconFrame;
    int positionX;
    int positionY;
    bool alignedLeft;
};

void Cash::draw2d() const
{
    if (!Player::s_player || !(flags & 1))
        return;
    setAlpha();
    int x = positionX;
    const bool left = alignedLeft;
    if (left) {
        if (iconFrame != -1) {
            sprite->PaintFrame(iconFrame, x, positionY, 0);
            x = sprite->GetFrameWidth(iconFrame) + (x + 1);
        }
        drawCash(cash, x, positionY);
        resetAlpha();
        return;
    }
    drawCash(cash, x, positionY);
    if (iconFrame != -1) {
        const int frameWidth = sprite->GetFrameWidth(iconFrame);
        x = x + 1 - frameWidth;
        sprite->PaintFrame(iconFrame, x, positionY, 0);
    }
    resetAlpha();
}
