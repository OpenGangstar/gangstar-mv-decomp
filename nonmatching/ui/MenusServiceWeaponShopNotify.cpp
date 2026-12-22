// Menus::ServiceWeaponShop::Notify. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp:2305
// (see src/game/rendering/WCH-LICENSE.txt). Miami ignores a shop selection
// while a swipe is in progress and uses confirmation text 0x1028.

class MenuState;
class MenuWidget;

class MenuManager {
public:
    static MenuManager* getInstance();
    MenuState* getState(const char* name) const;
    void push(const char* name, bool animate);

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

    static bool s_swipeAction;

private:
    unsigned char unobservedPrefix[488];
    MenuWidget** widgets;  // +488
    int widgetCount;       // +492
};

class MenuWidget {
public:
    virtual ~MenuWidget();
};

class MenuState {
public:
    virtual ~MenuState();
};

namespace Widgets {

class Arrows : public MenuWidget {
public:
    int GetCurrentPage() const;
};

class Shop : public MenuWidget {
public:
    int GetSelectedItem() const;
};

}  // namespace Widgets

namespace Menus {

enum {
    WIDGET_SHOP = 3,
    WIDGET_ARROWS = 18,
    TEXT_CONFIRM_PURCHASE = 0x1028,
};

class Dialog : public MenuState {
public:
    void SetMessage(int textId);
};

class Services : public MenuState {
public:
    bool Notify(const MenuWidget* widget, int event);
};

class ServiceWeaponShop : public Services {
public:
    bool Notify(const MenuWidget* widget, int event);
    void Refresh();

private:
    unsigned char unobserved4[116];
    int selectedWeapon;  // +120
};

bool ServiceWeaponShop::Notify(const MenuWidget* widget, int event)
{
    if (Services::Notify(widget, event))
        return true;
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(WIDGET_ARROWS));
    Widgets::Shop* shop = static_cast<Widgets::Shop*>(manager->getWidgetByIndex(WIDGET_SHOP));
    if (widget == arrows) {
        if (static_cast<unsigned int>(event) - 1u > 1u)
            return false;
        Refresh();
        return true;
    }
    if (widget == shop && event == 1) {
        if (MenuManager::s_swipeAction)
            return false;
        const int selected = shop->GetSelectedItem();
        selectedWeapon = arrows->GetCurrentPage() * 4 + selected;
        static_cast<Dialog*>(manager->getState("Confirm"))->SetMessage(TEXT_CONFIRM_PURCHASE);
        manager->push("Confirm", false);
        return true;
    }
    return false;
}

}  // namespace Menus
