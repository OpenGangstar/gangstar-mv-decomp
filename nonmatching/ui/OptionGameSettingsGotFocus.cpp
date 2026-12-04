// Adapted from WCH MenuState.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984.
// Copyright (c) 2026 the Gangstar: West Coast Hustle decompilation contributors.
// WCH MIT notice retained at src/game/rendering/WCH-LICENSE.txt.

class MenuState {};

class MenuWidget {
public:
    void SetListener(MenuState* listener);
};

namespace Widgets {

class IGMenu : public MenuWidget {
public:
    enum eButton { GameSettings = 3 };

    void SetActiveButton(eButton button, bool refresh);
};

class Arrows : public MenuWidget {
public:
    void SetPageCount(int count, int page, bool reset);
};

}  // namespace Widgets

namespace Menus {
class OptionGameSettings;
}

// Partial storage view for the three widget lookups.
class MenuManager {
public:
    static MenuManager* getInstance();

    void allowCheatsUnlock(bool allow);
    bool areCheatsUnlocked() const;

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    friend class Menus::OptionGameSettings;

    unsigned char unobservedPrefix[488];
    MenuWidget** widgets;
    int widgetCount;
};

class GSLoading {
public:
    static bool isGameLoaded();
};

namespace Menus {

class Options : public MenuState {
public:
    void GotFocus();
};

class OptionGameSettings : public Options {
public:
    void GotFocus();
};

void OptionGameSettings::GotFocus()
{
    Options::GotFocus();

    MenuManager* manager = MenuManager::getInstance();
    manager->allowCheatsUnlock(true);
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::GameSettings, true);

    Widgets::Arrows* arrows = 0;
    if (manager->widgetCount > 18)
        arrows = static_cast<Widgets::Arrows*>(manager->widgets[18]);
    arrows->SetListener(this);
    if (GSLoading::isGameLoaded())
        manager->areCheatsUnlocked();
    arrows->SetPageCount(2, 0, true);

    manager->getWidgetByIndex(28)->SetListener(this);
}

}  // namespace Menus
