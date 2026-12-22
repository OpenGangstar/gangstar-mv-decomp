// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/vehicles/Wheel.cpp:221. See src/game/world/WCH-LICENSE.txt.
// NONMATCHING: Wheel::draw2d 0x2c0e18 (+ thunk 0x2c0e04); see WheelDraw2d.md.

extern "C" void* memset(void* dst, int value, unsigned int size);
extern "C" void* memcpy(void* dst, const void* src, unsigned int size);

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

namespace glitch { namespace core {
template <class T> class vector3d
{
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T> operator+(const vector3d<T>& other) const { return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z); }
    T X, Y, Z;
};

template <class T> class CMatrix4
{
public:
    CMatrix4()
    {
        memset(M, 0, 16 * sizeof(T));
        definitelyIdentityMatrix = true;
        M[0] = (T)1;
        M[5] = (T)1;
        M[10] = (T)1;
        M[15] = (T)1;
    }

    CMatrix4& operator=(const CMatrix4& other)
    {
        memcpy(M, other.M, 16 * sizeof(T) + sizeof(bool));
        return *this;
    }

    CMatrix4& setRotationRadians(const vector3d<T>& rotation);

    void rotateVect(vector3d<T>& vect) const
    {
        vector3d<T> tmp = vect;
        vect.X = tmp.X * M[0] + tmp.Y * M[4] + tmp.Z * M[8];
        vect.Y = tmp.X * M[1] + tmp.Y * M[5] + tmp.Z * M[9];
        vect.Z = tmp.X * M[2] + tmp.Y * M[6] + tmp.Z * M[10];
    }

    CMatrix4& setTranslation(const vector3d<T>& translation)
    {
        definitelyIdentityMatrix = false;
        M[12] = translation.X;
        M[13] = translation.Y;
        M[14] = translation.Z;
        return *this;
    }

    T M[16];
    bool definitelyIdentityMatrix;
};
typedef CMatrix4<float> matrix4;
} }

class ASprite
{
public:
    static glitch::core::matrix4 s_global_transform;
    void PaintFrame(int frame, int x, int y, int flags) const;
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
    unsigned int m_flags;   // 0x0c
    HudTouchRegion m_rect;  // 0x10
    char m_pad20[0x2c - 0x20];
    ASprite* m_sprite;      // 0x2c
    int m_frame;            // 0x30
    char m_pad34[0x58 - 0x34];
};

class Wheel : public HudElement
{
public:
    virtual void update(double dt);
    virtual void setHand(bool);
    virtual void processTouch(long id);
    virtual void processTouchRelease();
    virtual void draw2d() const;

    bool m_direction;           // 0x58
    float m_amount;             // 0x5c
};

void Wheel::draw2d() const
{
    if (!(m_flags & 1))
        return;
    if (m_flags & 2)
    {
        float rotation = m_amount;
        if (!m_direction)
            rotation = -rotation;
        const SpriteFrame* spriteFrame = m_sprite->GetFrame(m_frame);
        const SpriteFrameModule* frameModule = m_sprite->GetFModule(spriteFrame->firstModule);
        const SpriteModule* module = m_sprite->GetModule(frameModule->module);
        const float x = (module->width >> 1) + frameModule->x;
        const float y = (module->height >> 1) + frameModule->y;
        glitch::core::matrix4 matrix;
        matrix.setRotationRadians(glitch::core::vector3d<float>(0, 0, rotation));
        glitch::core::vector3d<float> translation(-x, -y, 0);
        matrix.rotateVect(translation);
        matrix.setTranslation(glitch::core::vector3d<float>(x, y, 0) + translation);
        ASprite::s_global_transform = matrix;
        m_sprite->PaintFrame(m_frame, 0, 0, 0);
        ASprite::s_global_transform = glitch::core::matrix4();
    }
    else
    {
        HudElement::draw2d();
    }
}
