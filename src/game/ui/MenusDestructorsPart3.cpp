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

class InGameWeaponShop : public InGameMenu {
public:
    virtual __attribute__((used)) ~InGameWeaponShop() {}
    virtual void Hide();
};

class InfoAchievements : public InGameMenu {
public:
    virtual __attribute__((used)) ~InfoAchievements() {}
    virtual void GotFocus();
};

class ServiceCarRental : public InGameMenu {
public:
    virtual __attribute__((used)) ~ServiceCarRental() {}
    virtual void GotFocus();
};

class ServiceCorruption : public InGameMenu {
public:
    virtual __attribute__((used)) ~ServiceCorruption() {}
    virtual void GotFocus();
};

class ServiceWeaponShop : public InGameMenu {
public:
    virtual __attribute__((used)) ~ServiceWeaponShop() {}
    virtual void GotFocus();
};

}
