// Reconstructed from Miami retail assembly.
// SwipeButton.cpp translation unit (retail file symbol index 3714).
// draw2d is adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/SwipeButton.cpp:18,
// with the class declarations from src/game/hud/HudElement.h. See
// src/game/world/WCH-LICENSE.txt. The destructors are from legacy-b's unit.
// HudElement has three interface bases: IUpdatable at +0, IDrawable at +4
// and ITouchable at +8. Overriding their members makes GCC emit the retail
// non-virtual thunks (_ZThn4_ / _ZThn8_). The destructor is inline (weak),
// as in retail. draw2d is declared first so it is the key function that
// emits the vtable here, as retail does. processTouch takes the touch
// screen's swipe direction (TouchScreenBase vtable slot 20, +80) and
// consumes the touch point when there is one. The unit also carries
// glitch::ps::vHalf from the particle headers.
// Partial Miami ABI views; slot and field names are placeholders.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Sprite tables are unaligned, so their halfwords are read bytewise.
struct SpriteFrame {
    unsigned char unknown0[20];
    short firstFModule;  // +20
} __attribute__((packed));

struct SpriteFModule {
    unsigned short module;  // +0
    short x;                // +2
    short y;                // +4
} __attribute__((packed));

struct SpriteModule {
    unsigned char unknown0[6];
    short width;   // +6
    short height;  // +8
} __attribute__((packed));

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
    int GetFrameFromAFrame(int animation, int aframe) const;
    const SpriteFrame* GetFrame(int frame) const;
    const SpriteFModule* GetFModule(int fmodule) const;
    const SpriteModule* GetModule(int module) const;
};

// irr::core::vector2d<f32> / dimension2d<f32> / rect<f32> shapes for the touch region.
struct vector2df {
    vector2df() {}
    vector2df(float x, float y) : X(x), Y(y) {}
    vector2df(const vector2df& other) : X(other.X), Y(other.Y) {}
    vector2df& operator=(const vector2df& other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }
    float X;
    float Y;
};

struct dimension2df {
    dimension2df(float width, float height) : Width(width), Height(height) {}
    float Width;
    float Height;
};

struct HudTouchRegion {
    float left() const { return UpperLeftCorner.X; }
    float top() const { return UpperLeftCorner.Y; }
    float right() const { return LowerRightCorner.X; }
    float bottom() const { return LowerRightCorner.Y; }

    HudTouchRegion() {}
    HudTouchRegion(const vector2df& position, const dimension2df& size)
        : UpperLeftCorner(position), LowerRightCorner(position.X + size.Width, position.Y + size.Height) {}
    vector2df UpperLeftCorner;
    vector2df LowerRightCorner;
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenScaleFactors(float& x, float& y) const;
};

class TouchScreenBase {
public:
    virtual ~TouchScreenBase();
    virtual void update(double elapsed);
    virtual short getLeftBound() const = 0;
    virtual short getRightBound() const = 0;
    virtual short getTopBound() const = 0;
    virtual short getBottomBound() const = 0;
    virtual void getDimension0();
    virtual void getDimension1();
    virtual void touchBegan();
    virtual void touchMoved();
    virtual void touchEnded();
    virtual void touchCancelled();
    virtual void isRegionPressed();
    virtual long getTouchIDInitiatedInRegion(const HudTouchRegion& region);  // +56
    virtual void getTouchIDInRegion();
    virtual void getTouchPoint();
    virtual void getFirstTouchPoint();
    virtual void getNumPoints();
    virtual void getTouchDisplacement();
    virtual int getSwipeDirection(long id) const;  // +80

    void clearTouchPoint(long id);

    static TouchScreenBase* s_touchScreenBase;
};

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
    HudElement(ASprite* sprite, int frame, bool hand);
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

protected:
    unsigned int flags;          // +12, bit 0: active
    HudTouchRegion touchRegion;  // +16
    unsigned char unobserved32[12];
    ASprite* sprite;             // +44
    int frame;                   // +48
    unsigned char unobserved52[36];
};

class SwipeButton : public HudElement {
public:
    SwipeButton(ASprite* sprite, int frame);
    virtual void draw2d() const;
    virtual ~SwipeButton() {}
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();

private:
    int swipeDirection;  // +88
};

void SwipeButton::processTouchRelease()
{
}

void SwipeButton::draw2d() const
{
    if (flags & 1)
        sprite->PaintFrame(frame, 0, 0, 0);
}

// Asks the touch screen for a touch that started inside the scaled region.
void SwipeButton::update(double)
{
    Application* application = Application::GetInstance();
    float scaleX = 0;
    float scaleY = 0;
    application->GetScreenScaleFactors(scaleX, scaleY);
    if (__builtin_expect(flags & 1, 1)) {
        TouchScreenBase* screen = TouchScreenBase::s_touchScreenBase;
        HudTouchRegion region;
        region.UpperLeftCorner.X = scaleX * touchRegion.left();
        region.UpperLeftCorner.Y = scaleY * touchRegion.top();
        region.LowerRightCorner.X = scaleX * touchRegion.right();
        region.LowerRightCorner.Y = scaleY * touchRegion.bottom();
        long touch = screen->getTouchIDInitiatedInRegion(region);
        if (touch != -1)
            processTouch(touch);
    }
}

void SwipeButton::processTouch(long touch)
{
    if (flags & 1) {
        TouchScreenBase* touchScreen = TouchScreenBase::s_touchScreenBase;
        int direction = touchScreen->getSwipeDirection(touch);
        if (direction) {
            swipeDirection = direction;
            touchScreen->clearTouchPoint(touch);
        } else {
            swipeDirection = 0;
        }
    }
}

SwipeButton::SwipeButton(ASprite* sprite, int frame)
    : HudElement(sprite, frame, false), swipeDirection(0)
{
    const SpriteFrame* frameData = this->sprite->GetFrame(frame);
    const SpriteFModule* part = this->sprite->GetFModule(frameData->firstFModule);
    const SpriteModule* module = this->sprite->GetModule(part->module);
    touchRegion = HudTouchRegion(vector2df(part->x, part->y), dimension2df(module->width, module->height));
}
