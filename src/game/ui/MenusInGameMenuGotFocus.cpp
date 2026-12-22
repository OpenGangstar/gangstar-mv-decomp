// Menus::InGameMenu::GotFocus. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami also flags the day-time object outside the main menu and clears the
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

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    unsigned char unknown0[488];
    MenuWidget** widgets;  // 488
    int widgetCount;       // 492
};

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class DayTime {
public:
    static DayTime s_dayTime;

    unsigned char unknown0[28];
    bool refresh;  // 28
};

class MenuState {
public:
    virtual ~MenuState();
    virtual void GotFocus();
};

namespace Menus {

class InGameMenu : public MenuState {
public:
    virtual ~InGameMenu();
    virtual void GotFocus();
};

void InGameMenu::GotFocus()
{
    MenuState::GotFocus();
    MenuManager::getInstance()->getWidgetByIndex(1)->SetListener(this);
    if (!StateMachine::s_isInMainMenu)
        DayTime::s_dayTime.refresh = true;
    RenderFX::ClearFonts(0);
}

}  // namespace Menus
