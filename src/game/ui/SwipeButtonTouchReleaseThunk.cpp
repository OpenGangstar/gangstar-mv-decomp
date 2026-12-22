// SwipeButton::processTouchRelease non-virtual thunk (+8). The empty body
// matches the hud worker's verified unit ui-hud-widget-accessors; only the
// thunk is credited to this unit.

class HudPrimary {
public:
    virtual ~HudPrimary();
};

class HudSecondary {
public:
    virtual ~HudSecondary();
};

// Touchable interface, at +8.
class HudTertiary {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public HudPrimary, public HudSecondary, public HudTertiary {
public:
    virtual ~HudElement();
};

class SwipeButton : public HudElement {
public:
    virtual ~SwipeButton();
    virtual void processTouchRelease();
};

void SwipeButton::processTouchRelease() {}
