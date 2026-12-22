// Reconstructed from Miami retail assembly.
//
// Menus::* destructors are header-inline: retail keeps D1 and D0 as weak
// COMDAT copies and has no D2. `used` makes this translation unit emit them;
// the D2 bodies are discarded. Each class declares one of its own retail
// virtual overrides without a body (the key function), so the vtables stay
// external. A class whose D1 stores its base's vtable derives from that
// base here; the base's inline destructor is inlined into it.

void operator delete(void*) throw();

class MenuWidget;

class MenuState {
public:
    virtual ~MenuState();
};

namespace Menus {

class InGameMenu : public MenuState {
public:
    virtual __attribute__((used)) ~InGameMenu() {}
    virtual void GotFocus();
};

class Dialog : public MenuState {
public:
    virtual ~Dialog() {}
    virtual void GotFocus();
};

class Achievement : public MenuState {
public:
    virtual __attribute__((used)) ~Achievement() {}
    virtual void Show();
};

class OptionVolumes : public InGameMenu {
public:
    virtual __attribute__((used)) ~OptionVolumes() {}
    virtual void GotFocus();
};

class ConfirmPayment : public Dialog {
public:
    virtual __attribute__((used)) ~ConfirmPayment() {}
    virtual MenuWidget* GetWidget();
};

class InfoStatistics : public InGameMenu {
public:
    virtual __attribute__((used)) ~InfoStatistics() {}
    virtual void GotFocus();
};

}
