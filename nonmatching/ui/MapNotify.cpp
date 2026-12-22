// Reconstructed from Miami retail assembly (Menus::Map::Notify). The map
// state forwards to InGameMenu first, then handles the in-game menu widget
// (manager widget 1): buttons push the volumes, achievements or missions
// states, or open the quit confirmation whose message depends on whether the
// current mission is in state 4.

class MenuWidget;

namespace Widgets {
class IGMenu {
public:
    int GetLastPressedButton() const;
};
}

class MenuState;

class MenuManager {
public:
    static MenuManager* getInstance();
    MenuState* getState(const char* name) const;
    void push(const char* name, bool keep);

    MenuWidget* getWidget(int id) const { return id >= 0 && id < widgetCount ? widgets[id] : 0; }

private:
    unsigned char prefix[0x1e8];
    MenuWidget** widgets;
    int widgetCount;
};

class Mission {
public:
    int getState() const;
};

class StoryManager {
public:
    static StoryManager* getInstance();

    int unknown0;
    Mission* currentMission;
};

namespace Menus {

class Dialog {
public:
    void SetMessage(int id);
};

class InGameMenu {
public:
    virtual ~InGameMenu();
    bool Notify(const MenuWidget* widget, int action);
};

class Map : public InGameMenu {
public:
    bool Notify(const MenuWidget* widget, int action);

private:
    unsigned char unknown04[112 - 4];
    bool quitRequested;
};

}

static const char confirmMenuName[] = "Confirm";
static const char optionVolumesMenuName[] = "OptionVolumes";
static const char infoAchievementsMenuName[] = "InfoAchievements";
static const char serviceMissionsMenuName[] = "ServiceMissions";

bool Menus::Map::Notify(const MenuWidget* widget, int action)
{
    if (!InGameMenu::Notify(widget, action)) {
        MenuManager* manager = MenuManager::getInstance();
        if (widget != manager->getWidget(1) || action != 2)
            return false;
        switch (reinterpret_cast<const Widgets::IGMenu*>(widget)->GetLastPressedButton()) {
        case 0:
            manager->push(serviceMissionsMenuName, false);
            return false;
        case 1:
            manager->push(optionVolumesMenuName, false);
            break;
        case 2:
            manager->push(infoAchievementsMenuName, false);
            return false;
        case 3: {
            quitRequested = true;
            Dialog* confirm = reinterpret_cast<Dialog*>(manager->getState(confirmMenuName));
            confirm->SetMessage(StoryManager::getInstance()->currentMission->getState() != 4 ? 0x1024 : 0x1025);
            manager->push(confirmMenuName, false);
            break;
        }
        default:
            return false;
        }
    }
    return true;
}
