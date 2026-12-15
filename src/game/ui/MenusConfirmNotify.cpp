// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp:1321. See src/game/world/WCH-LICENSE.txt.
//
// Miami adds an exit-on-confirm flag at +117: a confirmed dialog with the
// flag set exits the application, and any notification clears the flag.
// Partial ABI views only.

class MenuWidget;

namespace Widgets {
class Dialog {
public:
    int GetPressedButton() const;
};
}

class Application {
public:
    static Application* GetInstance();
    void ExitApplication();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void pop(bool silent);
};

class MenuState {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual MenuWidget* GetWidget(); // +68
    bool Notify(const MenuWidget* widget, int event);
};

namespace Menus {
class Confirm : public MenuState {
public:
    bool Notify(const MenuWidget* widget, int event);

private:
    unsigned char unknown4[112];
    bool m_confirmed;     // +116
    bool m_exitOnConfirm; // +117
};
}

bool Menus::Confirm::Notify(const MenuWidget* widget, int event)
{
    MenuState::Notify(widget, event);
    MenuManager* manager = MenuManager::getInstance();
    if (widget != GetWidget())
        return false;
    if (event != 1) {
        if (m_exitOnConfirm)
            m_exitOnConfirm = false;
        return false;
    }
    m_confirmed = reinterpret_cast<const Widgets::Dialog*>(widget)->GetPressedButton() == 11;
    if (m_exitOnConfirm && m_confirmed)
        Application::GetInstance()->ExitApplication();
    if (m_exitOnConfirm)
        m_exitOnConfirm = false;
    manager->pop(true);
    return true;
}
