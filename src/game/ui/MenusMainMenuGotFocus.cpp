// Menus::MainMenu::GotFocus. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami's buttons use text ids 0x102a, 0x1026, 0x1033 and 0x1034; the first
// is enabled only when a save exists. It also resets the day-time flag and
// clears the cached fonts.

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

class MainMenu : public MenuWidget {
public:
    enum eButton { Button0, Button1, Button2, Button3 };

    void SetButtonInfo(eButton button, int textId, bool enabled, bool visible);
};

}  // namespace Widgets

class SaveGame {
public:
    static bool Exists();
};

class DayTime {
public:
    static DayTime s_dayTime;

    unsigned char unknown0[28];
    bool refresh;  // 28
};

namespace Menus {

class MainMenu : public MenuState {
public:
    virtual ~MainMenu();
    virtual void GotFocus();
};

void MainMenu::GotFocus()
{
    MenuState::GotFocus();
    MenuWidget* widget = MenuManager::getInstance()->getWidgetByIndex(0);
    widget->SetListener(this);
    Widgets::MainMenu* menu = static_cast<Widgets::MainMenu*>(widget);
    menu->SetButtonInfo(Widgets::MainMenu::Button0, 0x102a, SaveGame::Exists(), true);
    menu->SetButtonInfo(Widgets::MainMenu::Button1, 0x1026, true, true);
    menu->SetButtonInfo(Widgets::MainMenu::Button2, 0x1033, true, true);
    menu->SetButtonInfo(Widgets::MainMenu::Button3, 0x1034, true, true);
    DayTime::s_dayTime.refresh = false;
    RenderFX::ClearFonts(0);
}

}  // namespace Menus
