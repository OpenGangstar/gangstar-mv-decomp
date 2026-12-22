// Menus::ServiceCarRental::GotFocus and Menus::ServiceWeaponShop::GotFocus.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami listens to shop widget 3, highlights IGMenu button 2 (car rental) or
// 1 (weapon shop), pages the shop list four items at a time and clears the
// cached fonts.

namespace gameswf {
class player_context;
}

class RenderFX {
public:
    static void ClearFonts(gameswf::player_context* context);
};

class MenuState;

class MenuWidget {
public:
    void SetListener(MenuState* listener);
};

class MenuManager {
public:
    static MenuManager* getInstance();

    static int s_CarRentalDataCount;
    static int s_WeaponShopDataCount;

    MenuWidget* getWidgetByIndex(int index) const
    {
        return __builtin_expect(index < widgetCount, 1) ? widgets[index] : 0;
    }

private:
    unsigned char unknown0[488];
    MenuWidget** widgets;  // 488
    int widgetCount;       // 492
};

class MenuState {
public:
    virtual ~MenuState();
    virtual void GotFocus();

protected:
    unsigned char unknown4[108];
};

namespace Widgets {

class IGMenu : public MenuWidget {
public:
    enum eButton { Button0, Button1, Button2, Button3 };

    void SetActiveButton(eButton button, bool active);
};

class Arrows : public MenuWidget {
public:
    void SetPageCount(int count, int page, bool enabled);
};

}  // namespace Widgets

namespace Menus {

class Services : public MenuState {
public:
    virtual ~Services();
    virtual void GotFocus();
};

class ServiceCarRental : public Services {
public:
    virtual ~ServiceCarRental();
    virtual void GotFocus();

private:
    float scale;          // 112
    int selectedVehicle;  // 116
};

class ServiceWeaponShop : public Services {
public:
    virtual ~ServiceWeaponShop();
    virtual void GotFocus();

private:
    float scale;         // 112
    bool inGame;         // 116
    int selectedWeapon;  // 120
};

void ServiceCarRental::GotFocus()
{
    Services::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    manager->getWidgetByIndex(3)->SetListener(this);
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button2, true);
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->SetListener(this);
    arrows->SetPageCount((MenuManager::s_CarRentalDataCount - 1) / 4 + 1,
                         selectedVehicle >= 0 ? selectedVehicle / 4 : 0, true);
    RenderFX::ClearFonts(0);
}

void ServiceWeaponShop::GotFocus()
{
    Services::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    manager->getWidgetByIndex(3)->SetListener(this);
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button1, true);
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->SetListener(this);
    arrows->SetPageCount((MenuManager::s_WeaponShopDataCount - 1) / 4 + 1,
                         selectedWeapon >= 0 ? selectedWeapon / 4 : 0, true);
    RenderFX::ClearFonts(0);
}

}  // namespace Menus
