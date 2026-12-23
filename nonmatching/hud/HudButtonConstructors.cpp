// Nonmatching candidate; see HudButtonConstructors.md.
// SwipeButton and VirtualButton constructors, reconstructed from the Miami
// listing. Class shapes follow src/game/hud/HudButtonDestructors.cpp.
// Both take their touch rectangle (left, top, right, bottom at +16)
// from the first frame module of the given sprite frame: the module's
// offset plus the module's size. The sprite records are packed.

class ASprite;
struct HudTouchRegion;

struct ASpriteFrame {
    unsigned char unknown0[20];
    short firstFModule;          // +20
} __attribute__((packed));

struct ASpriteFModule {
    unsigned short module;       // +0
    short offsetX;               // +2
    short offsetY;               // +4
} __attribute__((packed));

struct ASpriteModule {
    unsigned char unknown0[6];
    short width;                 // +6
    short height;                // +8
} __attribute__((packed));

class ASprite {
public:
    const ASpriteFrame* GetFrame(int frame) const;
    const ASpriteFModule* GetFModule(int fmodule) const;
    const ASpriteModule* GetModule(int module) const;
};

namespace EvVButton {
namespace ButtonType {
enum Type {};
}
}

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double) = 0;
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
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

struct TouchPoint {
    TouchPoint(float px, float py) : x(px), y(py) {}
    float x;
    float y;
};

struct TouchRect {
    TouchRect(float x, float y, float x2, float y2) : upperLeft(x, y), lowerRight(x2, y2) {}
    TouchPoint upperLeft;
    TouchPoint lowerRight;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite* sprite, int firstFrame, bool hand);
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
    void setTouchRectFromFrame(int frame)
    {
        const ASpriteFrame* spriteFrame = m_sprite->GetFrame(frame);
        const ASpriteFModule* fmodule = m_sprite->GetFModule(spriteFrame->firstFModule);
        const ASpriteModule* module = m_sprite->GetModule(fmodule->module);
        float left = fmodule->offsetX;
        float top = fmodule->offsetY;
        float width = module->width;
        float height = module->height;
        m_rect = TouchRect(left, top, left + width, top + height);
    }

    unsigned int m_flags;        // +12
    TouchRect m_rect;            // +16
    unsigned char unknown20[12];
    ASprite* m_sprite;           // +44
    unsigned char unknown30[40];
};

typedef char HudElementSize[sizeof(HudElement) == 88 ? 1 : -1];

// update() is declared first so the vtables stay external, as in retail.
class SwipeButton : public HudElement {
public:
    SwipeButton(ASprite* sprite, int frame);
    virtual void update(double);
    virtual ~SwipeButton() {}

private:
    int m_state;                 // +88
};

class VirtualButton : public HudElement {
public:
    VirtualButton(ASprite* sprite, int frame, EvVButton::ButtonType::Type type, bool hand);
    virtual void update(double);
    virtual ~VirtualButton() {}

private:
    EvVButton::ButtonType::Type m_type; // +88
};

SwipeButton::SwipeButton(ASprite* sprite, int frame)
    : HudElement(sprite, frame, false), m_state(0)
{
    setTouchRectFromFrame(frame);
}

VirtualButton::VirtualButton(ASprite* sprite, int frame, EvVButton::ButtonType::Type type, bool hand)
    : HudElement(sprite, frame, hand), m_type(type)
{
    setTouchRectFromFrame(frame);
}
