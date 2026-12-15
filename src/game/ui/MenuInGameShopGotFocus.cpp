// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp:1040. See src/game/world/WCH-LICENSE.txt.
// Miami title ids: 0x103f (car rental), 0x3017 (weapon shop).

class MenuWidget {};

namespace Widgets {
class IGMenu : public MenuWidget {
public:
    void HideButtons();
    void SetTitleText(int id);
};
}  // namespace Widgets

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

namespace Menus {

class ServiceCarRental {
public:
    void GotFocus();
};

class ServiceWeaponShop {
public:
    void GotFocus();
};

class InGameCarRental : public ServiceCarRental {
public:
    void GotFocus();
};

class InGameWeaponShop : public ServiceWeaponShop {
public:
    void GotFocus();
};

}  // namespace Menus

void Menus::InGameCarRental::GotFocus()
{
    ServiceCarRental::GotFocus();
    Widgets::IGMenu* menu =
        static_cast<Widgets::IGMenu*>(MenuManager::getInstance()->getWidgetByIndex(1));
    menu->HideButtons();
    menu->SetTitleText(0x103f);
}

void Menus::InGameWeaponShop::GotFocus()
{
    ServiceWeaponShop::GotFocus();
    Widgets::IGMenu* menu =
        static_cast<Widgets::IGMenu*>(MenuManager::getInstance()->getWidgetByIndex(1));
    menu->HideButtons();
    menu->SetTitleText(0x3017);
}
