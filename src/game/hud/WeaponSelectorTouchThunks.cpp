// WeaponSelector touch non-virtual thunks (+8). Source copied from the
// vehicles worker's verified unit hud-weapon-selector-touch with the
// interface bases added; only the thunks are credited to this unit.
// Reconstructed from Miami retail assembly.
// The weapon selector raises virtual-button events (id 13) while it is
// visible: button 7/8 on release (8 after a swipe), and its own button id
// on touch with action 0 (first touch) or 1 (held).

class IEvent {
public:
    explicit IEvent(int id) : eventID(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

private:
    int eventID;
};

class EvVirtualButton : public IEvent {
public:
    EvVirtualButton(int action, int button) : IEvent(13), m_action(action), m_button(button) {}
    virtual void keyFunction();

private:
    int m_action;  // +8
    int m_button;  // +12
};

class EventManager {
public:
    static EventManager* s_eventManager;
    void raise(const IEvent& event);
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
    virtual void unknownTouchScreenSlot14();
    virtual void unknownTouchScreenSlot15();
    virtual void unknownTouchScreenSlot16();
    virtual void unknownTouchScreenSlot17();
    virtual void unknownTouchScreenSlot18();
    virtual void unknownTouchScreenSlot19();
    virtual int getSwipeDirection(long id);  // slot 20 (+80)
};

// Interface bases of the Miami HUD elements: primary at +0, drawable at +4,
// touchable at +8.
class HudThunkPrimary {
public:
    virtual ~HudThunkPrimary();
};

class HudThunkDrawable {
public:
    virtual ~HudThunkDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class HudThunkTouchable {
public:
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class WeaponSelector : public HudThunkPrimary, public HudThunkDrawable, public HudThunkTouchable {
public:
    virtual ~WeaponSelector();
    virtual void processTouchRelease();
    virtual void processTouch(long id);

    
    unsigned int flags;      // +12; 1 = visible, 2 = touched
    unsigned char unobserved16[48];
    int m_touchTime;         // +64
    unsigned char unobserved68[16];
    int m_alpha;             // +84
    int m_buttonId;          // +88
    unsigned char unobserved92[12];
    int m_swipe;             // +104
};

void WeaponSelector::processTouchRelease()
{
    if ((flags & 1) && (flags & 2)) {
        if (m_swipe == 2)
            EventManager::s_eventManager->raise(EvVirtualButton(2, 8));
        else
            EventManager::s_eventManager->raise(EvVirtualButton(2, 7));
    }
    if (flags & 1) {
        flags &= ~2;
        m_touchTime = 0;
        m_alpha = 255;
    }
}

void WeaponSelector::processTouch(long id)
{
    if (!(flags & 1))
        return;
    if (flags & 2) {
        int swipe = TouchScreenBase::s_touchScreenBase->getSwipeDirection(id);
        if (swipe)
            m_swipe = swipe;
        EventManager::s_eventManager->raise(EvVirtualButton(1, m_buttonId));
    } else {
        EventManager::s_eventManager->raise(EvVirtualButton(0, m_buttonId));
        m_swipe = 0;
    }
    if (flags & 1)
        flags |= 2;
}
