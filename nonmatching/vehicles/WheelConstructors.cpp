// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/vehicles/Wheel.cpp:73. See src/game/world/WCH-LICENSE.txt.
// NONMATCHING: Wheel::Wheel(ASprite*, int) C2 0x2c0c68 / C1 0x2c0b10; see WheelConstructors.md.

struct SpriteFrame
{
    char m_pad0[0x14];
    short firstModule;      // 0x14
} __attribute__((packed));

struct SpriteFrameModule
{
    unsigned short module;  // 0x00
    short x;                // 0x02
    short y;                // 0x04
} __attribute__((packed));

struct SpriteModule
{
    char m_pad0[6];
    short width;            // 0x06
    short height;           // 0x08
} __attribute__((packed));

class ASprite
{
public:
    const SpriteFrame* GetFrame(int frame) const;
    const SpriteFrameModule* GetFModule(int module) const;
    const SpriteModule* GetModule(int module) const;
};

class IEvent
{
public:
    IEvent(int id) : m_id(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const { return m_id; }

    int m_id;
};

class EvWheelTurn : public IEvent
{
public:
    EvWheelTurn(bool direction, float amount)
        : IEvent(14), m_direction(direction), m_amount(amount) {}

    bool m_direction;
    float m_amount;
};

class EvWheelReleased : public IEvent
{
public:
    EvWheelReleased(bool direction, float amount)
        : IEvent(15), m_direction(direction), m_amount(amount) {}

    bool m_direction;
    float m_amount;
};

class EventManager
{
public:
    static EventManager* s_eventManager;
    void raise(const IEvent& event);
};

struct HudTouchRegion
{
    float x, y, w, h;
};

struct TouchPoint
{
    int x, y;
    TouchPoint(const TouchPoint& o) : x(o.x), y(o.y) {}
    TouchPoint() {}
};

struct TouchInfo
{
    int id;
    short y;
};

class TouchScreenBase
{
public:
    static TouchScreenBase* s_touchScreenBase;
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13();
    virtual int getTouchInRect(const HudTouchRegion* rect);
    virtual void v15();
    virtual TouchInfo* getPreviousTouch();
    virtual TouchInfo* getTouch(long id);
    virtual void v18();
    virtual TouchPoint getTouchPosition(long id);
};

class Application
{
public:
    static Application* GetInstance();
    void GetScreenScaleFactors(float& x, float& y) const;
};

class IUpdatable
{
public:
    virtual ~IUpdatable();
    virtual void update(double) = 0;
};

class IDrawable
{
public:
    virtual ~IDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class ITouchable
{
public:
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable
{
public:
    HudElement(ASprite* sprite, int frame, bool visible);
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
    void setAnchor(float x, float y)
    {
        m_anchorX = x;
        m_anchorY = y;
    }

    unsigned int m_flags;   // 0x0c
    HudTouchRegion m_rect;  // 0x10
    float m_anchorX;        // 0x20
    float m_anchorY;        // 0x24
    char m_pad28[0x2c - 0x28];
    ASprite* m_sprite;      // 0x2c
    int m_frame;            // 0x30
    char m_pad34[0x58 - 0x34];
};

class Wheel : public HudElement
{
public:
    Wheel(ASprite* sprite, int frame);
    virtual void update(double dt);
    virtual void setHand(bool);
    virtual void processTouch(long id);
    virtual void processTouchRelease();
    virtual void draw2d() const;

    bool m_direction;           // 0x58
    float m_amount;             // 0x5c
    float m_centerX;            // 0x60
    float m_centerY;            // 0x64
    unsigned int m_range;       // 0x68
    float m_previousTouchX;     // 0x6c
    float m_previousTouchY;     // 0x70
};

Wheel::Wheel(ASprite* sprite, int frame)
    : HudElement(sprite, frame, true),
      m_direction(false), m_amount(0.0f), m_centerX(0.0f), m_centerY(0.0f),
      m_previousTouchX(0.0f), m_previousTouchY(0.0f)
{
    const SpriteFrame* spriteFrame = m_sprite->GetFrame(m_frame);
    const SpriteFrameModule* module = m_sprite->GetFModule(spriteFrame->firstModule);
    setAnchor(module->x, module->y);
    const SpriteModule* image = m_sprite->GetModule(module->module);
    HudTouchRegion rect;
    rect.x = static_cast<float>(module->x - 50);
    rect.y = static_cast<float>(module->y - 50);
    rect.w = static_cast<float>(module->x + image->width + 50);
    rect.h = static_cast<float>(module->y + image->height + 50);
    rect.w += rect.x;
    rect.h += rect.y;
    m_rect = rect;

    m_range = 70;
    const float y = static_cast<float>((image->height >> 1) + module->y);
    const float x = static_cast<float>(module->x + m_range);
    m_centerX = x;
    m_centerY = y;
}
