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

struct HudTouchRegion;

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
    unsigned char unknown16[24];
    bool wasInRegionLastFrame;  // 40
    unsigned char unknown41[7];
    int frame;  // 48
    unsigned char unknown52[12];
    int touchTime;  // 64
    unsigned char unknown68[16];
    int touchId;  // 84
};

class VirtualButton : public HudElement {
public:
    // update is not matched yet; it is the key function, so the vtable stays external and
    // the inline destructor is emitted through `used`.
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
