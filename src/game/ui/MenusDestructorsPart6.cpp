// Reconstructed from Miami retail assembly.
//
// Menus::* destructors are header-inline: retail keeps D1 and D0 as weak
// COMDAT copies and has no D2. `used` makes this translation unit emit them;
// the D2 bodies are discarded. Each class declares one of its own retail
// virtual overrides without a body (the key function), so the vtables stay
// external. A class whose D1 stores its base's vtable derives from that
// base here; the base's inline destructor is inlined into it.
//
// Splash, Minisave, CopBribe and CarRepair have no override of their own in the
// retail vtable, yet the vtable is strong. GotFocus() is declared here only as
// a key-function stand-in; the destructor code does not depend on it.

void operator delete(void*) throw();

class MenuWidget;

class MenuState {
public:
    virtual ~MenuState();
};

namespace Menus {

class Dialog : public MenuState {
public:
    virtual ~Dialog() {}
    virtual void GotFocus();
};

class Splash : public MenuState {
public:
    virtual __attribute__((used)) ~Splash() {}
    virtual void GotFocus();
};

class Minisave : public Dialog {
public:
    virtual __attribute__((used)) ~Minisave() {}
    virtual void GotFocus();
};

class CopBribe : public Dialog {
public:
    virtual __attribute__((used)) ~CopBribe() {}
    virtual void GotFocus();
};

class CarRepair : public Dialog {
public:
    virtual __attribute__((used)) ~CarRepair() {}
    virtual void GotFocus();
};

}
