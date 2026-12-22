// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/input/AnalogStick.cpp:45. See src/game/world/WCH-LICENSE.txt.
// Miami scales the touch region by the screen scale factors before asking
// the touch screen for a touch started inside it. The destructor is
// inline, so retail only has the vtable-driven D1/D0 and their thunks;
// update() is the key function that emits them here.

class Application {
public:
    static Application* GetInstance();
    void GetScreenScaleFactors(float& x, float& y) const;
};

struct TouchRegion {
    float left;
    float top;
    float right;
    float bottom;
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    virtual void unknownTouchScreenSlot0();
    virtual void unknownTouchScreenSlot1();
    virtual void unknownTouchScreenSlot2();
    virtual void unknownTouchScreenSlot3();
    virtual void unknownTouchScreenSlot4();
    virtual void unknownTouchScreenSlot5();
    virtual void unknownTouchScreenSlot6();
    virtual void unknownTouchScreenSlot7();
    virtual void unknownTouchScreenSlot8();
    virtual void unknownTouchScreenSlot9();
    virtual void unknownTouchScreenSlot10();
    virtual void unknownTouchScreenSlot11();
    virtual void unknownTouchScreenSlot12();
    virtual void unknownTouchScreenSlot13();
    virtual long getTouchIDInitiatedInRegion(const TouchRegion& region);  // slot 14 (+56)
};

class ASprite;
struct HudTouchRegion;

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
    virtual void update(double);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool);
    virtual void processTouch(long);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

protected:
    unsigned int flags;      // +12
    TouchRegion touch;       // +16
    unsigned char unobserved32[56];
};

class AnalogStick : public HudElement {
public:
    virtual ~AnalogStick() {}
    virtual void update(double elapsed);
    virtual void reset();
    virtual void draw2d() const;
    virtual void processTouch(long id);
    virtual void processTouchRelease();
};

void AnalogStick::update(double)
{
    Application* application = Application::GetInstance();
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    application->GetScreenScaleFactors(scaleX, scaleY);
    if (__builtin_expect(!(flags & 1), 0))
        return;
    TouchScreenBase* screen = TouchScreenBase::s_touchScreenBase;
    const float& x = scaleX;
    const float& y = scaleY;
    TouchRegion region;
    region.left = x * touch.left;
    region.top = y * touch.top;
    region.right = x * touch.right;
    region.bottom = y * touch.bottom;
    long id = screen->getTouchIDInitiatedInRegion(region);
    if (id != -1)
        processTouch(id);
    else
        processTouchRelease();
}
