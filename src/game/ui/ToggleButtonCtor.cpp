// ToggleButton constructor. Miami builds a type-10 VirtualButton and keeps
// the extra argument at +92, starting switched on.

class ASprite;

namespace EvVButton {
struct ButtonType {
    enum Type { Type0 };
};
}  // namespace EvVButton

class TouchPrimary {
public:
    virtual ~TouchPrimary();
    virtual void primary0();
    virtual void primary1();
    virtual void primary2();
    virtual void primary3();
    virtual void primary4();
    virtual void primary5();
    virtual void primary6();
    virtual void primary7();
    virtual void primary8();
    virtual void primary9();
    virtual void primary10();
    virtual void primary11();
    virtual void primary12();
    virtual void primary13();
    virtual void primary14();
};

class TouchSecondary {
public:
    virtual ~TouchSecondary();
    virtual void secondary0();
    virtual void secondary1();
    virtual void secondary2();
};

class TouchTertiary {
public:
    virtual ~TouchTertiary();
};

class VirtualButton : public TouchPrimary, public TouchSecondary, public TouchTertiary {
public:
    VirtualButton(ASprite* sprite, int frame, EvVButton::ButtonType::Type type, bool flag);
    virtual ~VirtualButton();

protected:
    unsigned char unknown12[80];
};

class ToggleButton : public VirtualButton {
public:
    ToggleButton(ASprite* sprite, int frame, int value);
    virtual ~ToggleButton();

private:
    int value;     // 92
    bool on;       // 96
    bool pressed;  // 97
};

ToggleButton::ToggleButton(ASprite* sprite, int frame, int value)
    : VirtualButton(sprite, frame, static_cast<EvVButton::ButtonType::Type>(10), false),
      value(value), on(true), pressed(false)
{
}
