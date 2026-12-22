// SwipeButton::update. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/SwipeButton.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami scales the touch region by the screen scale factors before asking
// the touch screen for a touch that started inside it.

class Application {
public:
    static Application* GetInstance();
    void GetScreenScaleFactors(float& x, float& y) const;
};

struct TouchRect {
    float x0;
    float y0;
    float x1;
    float y1;
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;

    virtual ~TouchScreenBase();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual long getTouchIDInitiatedInRegion(const TouchRect& region);  // 56
};

class HudPrimary {
public:
    virtual ~HudPrimary();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual void getTouchRegion() const;
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);  // 40
};

class HudSecondary {
public:
    virtual ~HudSecondary();
};

class HudTertiary {
public:
    virtual void tertiary0();
};

class HudElement : public HudPrimary, public HudSecondary, public HudTertiary {
public:
    virtual ~HudElement();

protected:
    unsigned int flags;   // 12
    TouchRect touchRegion;  // 16
};

class SwipeButton : public HudElement {
public:
    virtual ~SwipeButton();
    virtual void update(double elapsed);
};

void SwipeButton::update(double)
{
    Application* application = Application::GetInstance();
    float scaleX = 0;
    float scaleY = 0;
    application->GetScreenScaleFactors(scaleX, scaleY);
    if (__builtin_expect(flags & 1, 1)) {
        TouchScreenBase* screen = TouchScreenBase::s_touchScreenBase;
        TouchRect region;
        region.x0 = scaleX * touchRegion.x0;
        region.y0 = scaleY * touchRegion.y0;
        region.x1 = scaleX * touchRegion.x1;
        region.y1 = scaleY * touchRegion.y1;
        long touch = screen->getTouchIDInitiatedInRegion(region);
        if (touch != -1)
            processTouch(touch);
    }
}
