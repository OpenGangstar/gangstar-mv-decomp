// WantedMeter::draw2d non-virtual thunk (+4). Source copied from the hud
// worker's near match nonmatching/hud/WantedMeterDraw2d.cpp (one compare
// operand order differs in the body); only the thunk is credited to this
// unit.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/WantedMeter.cpp:64-95. See src/game/world/WCH-LICENSE.txt.
// Miami reads the star count at WantedLevelManager+4, selects the alternate
// animation block from the meter byte at +112 and passes the elapsed time to
// AnimObject::UpdateFrame(float).

class AnimObject {
public:
    void SetAnim(int anim);
    void UpdateFrame(float elapsed);
    void Draw();
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();

    unsigned char unobserved0[4];
    int stars; // +4
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable() {}
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class ITouchable {
public:
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    virtual ~HudElement();

protected:
    unsigned int flags;  // +12, bit 0 = visible
    unsigned char unobserved16[32];
    int frame;           // +48
    unsigned char unobserved52[36];
};

class WantedMeter : public HudElement {
public:
    virtual ~WantedMeter();
    virtual void update(double elapsed);
    virtual void draw2d() const;

private:
    AnimObject* stars[5]; // +88
    unsigned char unobserved108[4];
    bool alternate;       // +112
};

void WantedMeter::draw2d() const
{
    if (!(flags & 1))
        return;
    const int level = WantedLevelManager::getInstance()->stars;
    for (int i = 0; i < level; ++i)
        stars[i]->Draw();
}
