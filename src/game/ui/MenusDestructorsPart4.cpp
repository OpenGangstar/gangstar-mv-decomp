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
    virtual ~InGameMenu() {}
    virtual void GotFocus();
};

class Tutorial : public MenuState {
public:
    virtual __attribute__((used)) ~Tutorial() {}
    virtual void Show();
};

class Map : public InGameMenu {
public:
    virtual __attribute__((used)) ~Map() {}
    virtual void GotFocus();
};

class Services : public InGameMenu {
public:
    virtual __attribute__((used)) ~Services() {}
    virtual void GotFocus();
};

class Options : public InGameMenu {
public:
    virtual __attribute__((used)) ~Options() {}
    virtual void GotFocus();
};

class Infos : public InGameMenu {
public:
    virtual __attribute__((used)) ~Infos() {}
    virtual void GotFocus();
};

}
