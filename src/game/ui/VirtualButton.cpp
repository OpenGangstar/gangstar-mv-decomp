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
// assembly (frame at +48).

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

    virtual int getEventID() const;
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

class HudPrimary {
public:
    virtual ~HudPrimary();
};

class HudSecondary {
public:
    virtual ~HudSecondary();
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
    virtual ~VirtualButton();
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
