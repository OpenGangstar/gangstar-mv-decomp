// VirtualButton.cpp: one source for the retail translation unit VirtualButton.cpp
// (STT_FILE #3818), verified in got-tools per-TU mode (miami_tu_v1). It merges
// virtual-button-touch and VirtualButton::setFrame from cash-add-virtual-button-set-frame.
//
// VirtualButton::processTouch and processTouchRelease are adapted from
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/VirtualButton.cpp. See src/game/rendering/WCH-LICENSE.txt.
//
// Miami raises the events through EventManager::s_eventManager, sets the
// pressed bit again only while the button is active, and on release also
// resets the touch state at +64 and +84. setFrame is reconstructed from Miami retail
// assembly (frame at +48). The inline destructor is folded in from the legacy-b pool
// worker (HudButtonDestructors.cpp).

// Shared header static; its dynamic initialisation is the TU's static initializer.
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

// getEventID is IEvent's key function and is declared only: retail keeps the weak IEvent
// vtable and members in Application.cpp. EvVirtualButton has no key function, so this file
// emits its weak vtable and both destructors.
class IEvent {
public:
    explicit IEvent(int id) : eventID(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

protected:
    int eventID;  // 4
};

struct EvVButton {
    struct ButtonType {
        enum Type { ForceWidth = 0x7fffffff };
    };
};

class EvVirtualButton : public IEvent {
public:
    enum Action { Pressed, Held, Released, Canceled, ForceWidth = 0x7fffffff };

    EvVirtualButton(Action action, EvVButton::ButtonType::Type type)
        : IEvent(13), action(action), buttonType(type)
    {
    }

    virtual ~EvVirtualButton() {}

private:
    Action action;                           // 8
    EvVButton::ButtonType::Type buttonType;  // 12
};

class EventManager {
public:
    static EventManager* s_eventManager;

    void raise(const IEvent& event);
};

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
    virtual long getTouchIDInitiatedInRegion(const HudTouchRegion& region);  // slot 14 (+56)
    virtual long getTouchIDInRegion(const HudTouchRegion& region);           // slot 15 (+60)
};

class HudPrimary {
public:
    virtual ~HudPrimary();
    virtual void update(double elapsed) = 0;
};

class HudSecondary {
public:
    virtual ~HudSecondary();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

// ITouchable: the third base, at +8. Overriding its slots emits the
// _ZThn8_ thunks.
class HudTertiary {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public HudPrimary, public HudSecondary, public HudTertiary {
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
    unsigned int flags;  // 12
    HudTouchRegion touchRegion;  // 16
    unsigned char unknown32[8];
    bool wasInRegionLastFrame;  // 40
    unsigned char unknown41[3];
    ASprite* sprite;  // 44
    int frame;  // 48
    unsigned char unknown52[12];
    int touchTime;  // 64
    unsigned char unknown68[16];
    int touchId;  // 84
};

class VirtualButton : public HudElement {
public:
    // update is the key function, so this file emits the vtable. The vtable references the
    // inline destructor; `used` dates from when update was not matched.
    VirtualButton(ASprite* sprite, int frame, EvVButton::ButtonType::Type type, bool hand);
    virtual void update(double elapsed);
    __attribute__((used)) virtual ~VirtualButton() {}
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    void setFrame(int frame);

private:
    EvVButton::ButtonType::Type buttonType;  // 88
};

void VirtualButton::setFrame(int value)
{
    frame = value;
}

void VirtualButton::update(double)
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
    HudTouchRegion region;
    region.UpperLeftCorner.X = x * touchRegion.UpperLeftCorner.X;
    region.UpperLeftCorner.Y = y * touchRegion.UpperLeftCorner.Y;
    region.LowerRightCorner.X = x * touchRegion.LowerRightCorner.X;
    region.LowerRightCorner.Y = y * touchRegion.LowerRightCorner.Y;
    long id = screen->getTouchIDInitiatedInRegion(region);
    if (id != -1)
        processTouch(id);
    else if (isUsed())
        processTouchRelease();
    wasInRegionLastFrame = screen->getTouchIDInRegion(region) != -1;
}

void VirtualButton::processTouchRelease()
{
    if ((flags & 1) && (flags & 2)) {
        if (wasInRegionLastFrame)
            EventManager::s_eventManager->raise(EvVirtualButton(EvVirtualButton::Released, buttonType));
        else
            EventManager::s_eventManager->raise(EvVirtualButton(EvVirtualButton::Canceled, buttonType));
    }
    if (flags & 1) {
        flags &= ~2u;
        touchTime = 0;
        touchId = 255;
    }
}

void VirtualButton::processTouch(long)
{
    if (flags & 1) {
        if (flags & 2)
            EventManager::s_eventManager->raise(EvVirtualButton(EvVirtualButton::Held, buttonType));
        else
            EventManager::s_eventManager->raise(EvVirtualButton(EvVirtualButton::Pressed, buttonType));
        if (flags & 1)
            flags |= 2u;
    }
}

VirtualButton::VirtualButton(ASprite* sprite, int frame, EvVButton::ButtonType::Type type, bool hand)
    : HudElement(sprite, frame, hand), buttonType(type)
{
    const SpriteFrame* frameData = this->sprite->GetFrame(frame);
    const SpriteFModule* part = this->sprite->GetFModule(frameData->firstFModule);
    const SpriteModule* module = this->sprite->GetModule(part->module);
    touchRegion = HudTouchRegion(vector2df(part->x, part->y), dimension2df(module->width, module->height));
}
