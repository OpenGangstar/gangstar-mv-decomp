// Reconstructed from Miami retail assembly.
// NONMATCHING: Wheel::processTouch(long) 0x2c0a34; see WheelProcessTouch.md.
// Snapshot of the former unit wheel-hud (src/game/vehicles/WheelHud.cpp, removed when Wheel.cpp became tu-wheel).

class ASprite;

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
    bool isEnabled() const
    {
        if (m_flags & 1)
            return true;
        return false;
    }

    unsigned int m_flags;   // 0x0c
    HudTouchRegion m_rect;       // 0x10
    char m_pad20[0x40 - 0x20];
    int m_touchId;          // 0x40
    char m_pad44[0x54 - 0x44];
    int m_alpha;            // 0x54
};

class Wheel : public HudElement
{
public:
    virtual void update(double dt);
    virtual void setHand(bool);
    virtual void processTouch(long id);
    virtual void processTouchRelease();
    virtual void draw2d() const;

    bool m_direction;       // 0x58
    float m_amount;         // 0x5c
    char m_pad60[0x68 - 0x60];
    unsigned int m_range;   // 0x68
};

void Wheel::update(double dt)
{
    Application* application = Application::GetInstance();
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    application->GetScreenScaleFactors(scaleX, scaleY);
    if (isEnabled())
    {
        TouchScreenBase* touchScreen = TouchScreenBase::s_touchScreenBase;
        const float& sx = scaleX;
        const float& sy = scaleY;
        HudTouchRegion rect;
        rect.x = sx * m_rect.x;
        rect.y = sy * m_rect.y;
        rect.w = sx * m_rect.w;
        rect.h = sy * m_rect.h;
        int id = touchScreen->getTouchInRect(&rect);
        if (id == -1)
            processTouchRelease();
        else
            processTouch(id);
    }
}

void Wheel::processTouchRelease()
{
    if ((m_flags & 1) && (m_flags & 2))
        EventManager::s_eventManager->raise(EvWheelReleased(m_direction, m_amount));
    if (m_flags & 1)
    {
        m_flags &= ~2;
        m_touchId = 0;
        m_alpha = 255;
    }
}

void Wheel::processTouch(long id)
{
    if (!(m_flags & 1))
        return;
    TouchScreenBase* touchScreen = TouchScreenBase::s_touchScreenBase;
    TouchInfo* previous = touchScreen->getPreviousTouch();
    if (!previous)
        return;
    TouchPoint position = touchScreen->getTouchPosition(id);
    TouchInfo* current = touchScreen->getTouch(id);
    if (!current)
        return;
    int delta = previous->y - current->y;
    if (delta == 0)
        return;
    if (delta > 0)
    {
        m_direction = true;
    }
    else
    {
        m_direction = false;
        delta = -delta;
    }
    m_amount = (float)delta / (float)m_range;
    if (m_amount > 1.0f)
        m_amount = 1.0f;
    EventManager::s_eventManager->raise(EvWheelTurn(m_direction, m_amount));
    if (m_flags & 1)
        m_flags |= 2;
}
