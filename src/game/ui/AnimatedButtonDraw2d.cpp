// Reconstructed from Miami retail assembly; structure follows
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/AnimatedButton.cpp:96 (Miami has no gray color path).
// See src/game/world/WCH-LICENSE.txt.

class AnimObject {
public:
    void Draw();
};

// HudElement primary vtable through isVisible (+20).
class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    void setAlpha() const;
    void resetAlpha() const;
};

class AnimatedButton : public HudElement {
public:
    void draw2d() const;

private:
    unsigned char unobserved4[88];
    AnimObject* animation;  // +92
};

void AnimatedButton::draw2d() const
{
    if (!isVisible())
        return;
    setAlpha();
    animation->Draw();
    resetAlpha();
}
