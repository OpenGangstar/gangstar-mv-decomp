// Menus::Options::Notify. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami ignores the IGMenu press while a swipe is active and plays sound 99.

class MenuWidget;

namespace glitch {
namespace core {
template <class T>
class vector3d;
}  // namespace core
}  // namespace glitch

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void switchTo(const char* name, bool animate);

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

    static bool s_swipeAction;

private:
    unsigned char unknown0[488];
    MenuWidget** widgets;  // 488
    int widgetCount;       // 492
};

class MenuWidget {
public:
    virtual bool AutoHide() const;
};

namespace Widgets {

class IGMenu : public MenuWidget {
public:
    int GetLastPressedButton() const;
};

}  // namespace Widgets

class MenuState {
public:
    virtual ~MenuState();
};

namespace Menus {

class InGameMenu : public MenuState {
public:
    virtual ~InGameMenu();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class Options : public InGameMenu {
public:
    virtual ~Options();
    virtual bool Notify(const MenuWidget* widget, int event);
};

static const char optionGameSettingsName[] = "OptionGameSettings";
static const char optionControlsName[] = "OptionControls";
static const char optionLanguageName[] = "OptionLanguage";
static const char optionVolumesName[] = "OptionVolumes";

bool Options::Notify(const MenuWidget* widget, int event)
{
    if (InGameMenu::Notify(widget, event))
        return true;
    MenuManager* manager = MenuManager::getInstance();
    const Widgets::IGMenu* menu = static_cast<const Widgets::IGMenu*>(manager->getWidgetByIndex(1));
    if (widget != menu)
        return false;
    if (event == 2 && !MenuManager::s_swipeAction) {
        SoundManager::getInstance()->fireAndForget(99, 0, false, 0);
        switch (menu->GetLastPressedButton()) {
        case 0:
            manager->switchTo(optionVolumesName, false);
            break;
        case 1:
            manager->switchTo(optionControlsName, false);
            break;
        case 2:
            manager->switchTo(optionLanguageName, false);
            break;
        case 3:
            manager->switchTo(optionGameSettingsName, false);
            break;
        }
        return true;
    }
    return false;
}

}  // namespace Menus
