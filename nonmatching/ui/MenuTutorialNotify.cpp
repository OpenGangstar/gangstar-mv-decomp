// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp (Tutorial/BlockingTutorial::Notify).
// See src/game/world/WCH-LICENSE.txt. BlockingTutorial::Notify lives in
// MenuBlockingTutorialNotify.cpp. Miami closes the tutorial through
// MenuManager::closeTutorial and plays sound 107 with fireAndForget.

namespace glitch {
namespace core {
template <class T>
class vector3d;
}
}  // namespace glitch

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop,
                       int channel);
};

class MenuWidget {};

class MenuManager {
public:
    static MenuManager* getInstance();
    void pop(bool animate);
    void closeTutorial();

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    unsigned char unobservedPrefix[488];
    MenuWidget** widgets;  // +488
    int widgetCount;       // +492
};

// WCH-style free accessor returning an untyped widget pointer.
static inline void* getWidgetByIndex(const MenuManager* manager, int index)
{
    return manager->getWidgetByIndex(index);
}

class MenuState {
public:
    bool Notify(const MenuWidget* widget, int event);
};

namespace Menus {

class Tutorial : public MenuState {
public:
    bool Notify(const MenuWidget* widget, int event);
};

class BlockingTutorial : public Tutorial {
public:
    bool Notify(const MenuWidget* widget, int event);
};

}  // namespace Menus

bool Menus::Tutorial::Notify(const MenuWidget* widget, int event)
{
    if (MenuState::Notify(widget, event))
        return true;

    MenuManager* manager = MenuManager::getInstance();
    if (getWidgetByIndex(manager, 23) == widget && event == 1) {
        manager->closeTutorial();
        SoundManager::getInstance()->fireAndForget(107, 0, false, 0);
        return true;
    }
    return false;
}
