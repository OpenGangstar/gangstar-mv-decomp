// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp (InGameMenu-derived LostFocus overrides).
// See src/game/world/WCH-LICENSE.txt.

class MenuState;

class MenuWidget {
public:
    void SetListener(MenuState* listener);
};

// Partial storage view shared with MenuFocusFamily.cpp.
class MenuManager {
public:
    static MenuManager* getInstance();

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    unsigned char unobservedPrefix[488];
    MenuWidget** widgets;  // +488
    int widgetCount;       // +492
};

static inline MenuWidget* getWidgetByIndex(int index)
{
    return MenuManager::getInstance()->getWidgetByIndex(index);
}

class MenuState {};

namespace Menus {

// Direct-call ABI only; retail vtables make LostFocus virtual.
class InGameMenu : public MenuState {
public:
    void LostFocus();
};

class InfoHelp : public InGameMenu {
public:
    void LostFocus();
};

class ServiceCorruption : public InGameMenu {
public:
    void LostFocus();
};

class ServiceCarRental : public InGameMenu {
public:
    void LostFocus();
};

class ServiceWeaponShop : public InGameMenu {
public:
    void LostFocus();
};

}  // namespace Menus

void Menus::InfoHelp::LostFocus()
{
    InGameMenu::LostFocus();
    getWidgetByIndex(18)->SetListener(0);
}

void Menus::ServiceCorruption::LostFocus()
{
    InGameMenu::LostFocus();
    getWidgetByIndex(5)->SetListener(0);
}

void Menus::ServiceCarRental::LostFocus()
{
    InGameMenu::LostFocus();
    getWidgetByIndex(18)->SetListener(0);
}

void Menus::ServiceWeaponShop::LostFocus()
{
    InGameMenu::LostFocus();
    getWidgetByIndex(18)->SetListener(0);
}
