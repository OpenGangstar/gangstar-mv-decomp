// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp:1197. See src/game/world/WCH-LICENSE.txt.

class MenuState;

class MenuWidget {
public:
    void SetListener(MenuState* listener);
};

namespace Widgets {
class Title : public MenuWidget {
public:
    void SetIcon(const char* icon);
};
}  // namespace Widgets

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

class InGameMenu : public MenuState {
public:
    void LostFocus();
};

class InfoAchievements : public InGameMenu {
public:
    void LostFocus();
};

}  // namespace Menus

void Menus::InfoAchievements::LostFocus()
{
    static_cast<Widgets::Title*>(getWidgetByIndex(15))->SetIcon(0);
    InGameMenu::LostFocus();
    getWidgetByIndex(18)->SetListener(0);
}
