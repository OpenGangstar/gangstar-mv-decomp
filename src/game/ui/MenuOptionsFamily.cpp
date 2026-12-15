// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp:935-1060 (option menus). See
// src/game/rendering/WCH-LICENSE.txt.
//
// Miami's game settings always report two arrow pages, although the loaded
// game and cheat-unlock queries are still made; the cheat-unlock widget
// moved to index 28.

class MenuState;

class MenuWidget {
public:
    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent();
    virtual void UpdateLocalization();  // 24

    void SetListener(MenuState* listener);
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

class Volumes : public MenuWidget {
public:
    void SetPlaylist(int playlist);
};

}  // namespace Widgets

// Partial storage view confirmed by MenuManager::setup and the focus routines.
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
    unsigned char unobservedPrefix[488];
    MenuWidget** widgets;  // 488
    int widgetCount;       // 492
};

class SoundManager {
public:
    static SoundManager* getInstance();
    int getPlaylistCount() const;
    int getPlaylist() const;
};

class GSLoading {
public:
    static bool isGameLoaded();
};

class MenuState {
protected:
    unsigned char unknown0[112];
};

namespace Menus {

// The primary vtables establish these virtual methods. This study declares
// their direct-call ABI only.
class InGameMenu : public MenuState {
public:
    void LostFocus();
};

class Options : public InGameMenu {
public:
    void GotFocus();
    bool Notify(const MenuWidget* widget, int event);
};

class OptionGameSettings : public Options {
public:
    void GotFocus();
    void LostFocus();
    void Refresh();
};

class OptionLanguage : public Options {
public:
    void GotFocus();
};

class OptionVolumes : public Options {
public:
    void GotFocus();
    bool Notify(const MenuWidget* widget, int event);

private:
    int selectedChannel;  // 112
};

}  // namespace Menus

namespace {

inline int settingsPageCount(const MenuManager* manager)
{
    return GSLoading::isGameLoaded() && manager->areCheatsUnlocked() ? 2 : 2;
}

}  // namespace

bool Menus::OptionVolumes::Notify(const MenuWidget* widget, int event)
{
    if (Options::Notify(widget, event))
        return true;
    Widgets::Volumes* volumes =
        static_cast<Widgets::Volumes*>(MenuManager::getInstance()->getWidgetByIndex(7));
    if (widget != volumes)
        return false;
    const int previous = selectedChannel;
    switch (event) {
    case 1:
        if (--selectedChannel < -2)
            selectedChannel = SoundManager::getInstance()->getPlaylistCount() - 1;
        break;
    case 2:
        if (++selectedChannel >= SoundManager::getInstance()->getPlaylistCount())
            selectedChannel = -2;
        break;
    default:
        return false;
    }
    if (previous == selectedChannel)
        return false;
    volumes->SetPlaylist(selectedChannel);
    volumes->UpdateLocalization();
    return true;
}

void Menus::OptionGameSettings::LostFocus()
{
    InGameMenu::LostFocus();
    MenuManager* manager = MenuManager::getInstance();
    manager->allowCheatsUnlock(false);
    manager->getWidgetByIndex(18)->SetListener(0);
    manager->getWidgetByIndex(28)->SetListener(0);
}

void Menus::OptionGameSettings::Refresh()
{
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->SetPageCount(settingsPageCount(manager), 0, true);
}

void Menus::OptionGameSettings::GotFocus()
{
    Options::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    manager->allowCheatsUnlock(true);
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button3, true);
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->SetListener(this);
    int pageCount = 2;
    if (GSLoading::isGameLoaded() && manager->areCheatsUnlocked())
        pageCount = 2;
    arrows->SetPageCount(pageCount, 0, true);
    manager->getWidgetByIndex(28)->SetListener(this);
}

void Menus::OptionLanguage::GotFocus()
{
    Options::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button2, true);
    manager->getWidgetByIndex(9)->SetListener(this);
}

void Menus::OptionVolumes::GotFocus()
{
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Volumes* volumes = static_cast<Widgets::Volumes*>(manager->getWidgetByIndex(7));
    selectedChannel = SoundManager::getInstance()->getPlaylist();
    volumes->SetPlaylist(selectedChannel);
    volumes->SetListener(this);
    Options::GotFocus();
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button0, true);
}
