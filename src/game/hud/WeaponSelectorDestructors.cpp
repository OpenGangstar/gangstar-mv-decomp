// WeaponSelector constructors and destructors.
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.h. See src/game/world/WCH-LICENSE.txt.
// Miami chain: HudElement (88 B) <- VirtualButton (+88) <- AnimatedButton
// (animation at +92) <- WeaponSelector (animation at +100). The button
// destructors are inline; AnimatedButton's is emitted out of line here.

class ASprite;

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    void SetAnim(int animation);
private:
    unsigned char unknown0[40];
public:
    ASprite* sprite;  // +40
};

void* CustomAlloc(unsigned int size, const char* file, int line, int flags);

inline void* operator new(unsigned int size, const char* file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

#define WEAPON_SELECTOR_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\Elements\\WeaponSelector.cpp"

namespace EvVButton {
namespace ButtonType {
enum Type { Type0 };
}
}

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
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
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

// irr::core::vector2d<f32> / rect<f32> shapes for the touch region.
struct vector2df {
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

struct HudTouchRegion {
    HudTouchRegion(float x, float y, float x2, float y2) : UpperLeftCorner(x, y), LowerRightCorner(x2, y2) {}
    vector2df UpperLeftCorner;
    vector2df LowerRightCorner;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
        virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion() const;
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
    unsigned int flags;          // +12
    HudTouchRegion touchRegion;  // +16
    float unknown32;
    float unknown36;
    bool wasInRegionLastFrame;   // +40
    ASprite* sprite;             // +44
    int frame;                   // +48
    int unknown52;
    int unknown56;
    int unknown60;
    int unknown64;
    unsigned char unobserved68[20];
};

class VirtualButton : public HudElement {
public:
    virtual void update(double elapsed);
    virtual ~VirtualButton() {}
protected:
    int buttonType;  // +88
};

class AnimatedButton : public VirtualButton {
public:
    AnimatedButton(ASprite* sprite, int frame, EvVButton::ButtonType::Type type, bool hand);
    virtual void update(double elapsed);
    virtual ~AnimatedButton() __attribute__((noinline))
    {
        delete animation;
        animation = 0;
    }
protected:
    AnimObject* animation;  // +92
    int unknown96;
};

class WeaponSelector : public AnimatedButton {
public:
    WeaponSelector(ASprite* sprite, int frame);
    virtual void update(double elapsed);
    virtual ~WeaponSelector();
private:
    AnimObject* selectorAnimation;  // +100
};

WeaponSelector::WeaponSelector(ASprite* sprite, int frame)
    : AnimatedButton(sprite, frame, static_cast<EvVButton::ButtonType::Type>(6), true)
{
    unknown96 = 0;
    unknown56 = 2000;
    unknown60 = 1000;
    unknown52 = 100;
    selectorAnimation = new (WEAPON_SELECTOR_SOURCE, 24, 1) AnimObject();
    selectorAnimation->sprite = sprite;
    selectorAnimation->SetAnim(15);
    touchRegion = HudTouchRegion(touchRegion.UpperLeftCorner.X - 25.0f, touchRegion.UpperLeftCorner.Y - 20.0f,
                                 touchRegion.LowerRightCorner.X + 25.0f, touchRegion.LowerRightCorner.Y + 20.0f);
}

WeaponSelector::~WeaponSelector()
{
    delete selectorAnimation;
    selectorAnimation = 0;
}
