// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp (InfoAchievements/ServiceCorruption::GotFocus).
// See src/game/world/WCH-LICENSE.txt. Following WCH, widget methods are
// reached through their mangled entry points with an untyped receiver so the
// looked-up widget stays one value. Miami offsets: InfoAchievements flag +112,
// WantedLevelManager level +4.

class MenuState;

extern "C" void _ZN10MenuWidget11SetListenerEP9MenuState(void* widget, MenuState* listener);
extern "C" void _ZN7Widgets6Arrows12SetPageCountEiib(void* arrows, int count, int page, bool reset);
extern "C" void _ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb(void* menu, int button, bool refresh);
extern "C" void _ZN7Widgets10Corruption14SetWantedLevelEi(void* corruption, int level);

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();

    int unknown0;
    int level;  // +4
};

class MenuManager {
public:
    static MenuManager* getInstance();

    void* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    unsigned char unobservedPrefix[488];
    void** widgets;   // +488
    int widgetCount;  // +492
};

class MenuState {};

namespace Menus {

class Infos : public MenuState {
public:
    void GotFocus();
};

class InfoAchievements : public Infos {
public:
    void GotFocus();

private:
    unsigned char unobserved0[112];
    bool unknown112;  // +112
};

class Services : public MenuState {
public:
    void GotFocus();
};

class ServiceCorruption : public Services {
public:
    void GotFocus();
};

}  // namespace Menus

void Menus::InfoAchievements::GotFocus()
{
    Infos::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    void* arrows = manager->getWidgetByIndex(18);
    _ZN10MenuWidget11SetListenerEP9MenuState(arrows, this);
    _ZN7Widgets6Arrows12SetPageCountEiib(arrows, 3, 0, !unknown112);
    _ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb(manager->getWidgetByIndex(1), 0, true);
}

void Menus::ServiceCorruption::GotFocus()
{
    Services::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    _ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb(manager->getWidgetByIndex(1), 3, true);
    void* corruption = manager->getWidgetByIndex(5);
    _ZN10MenuWidget11SetListenerEP9MenuState(corruption, this);
    _ZN7Widgets10Corruption14SetWantedLevelEi(corruption, WantedLevelManager::getInstance()->level);
}
