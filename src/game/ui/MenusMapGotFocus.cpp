/* Menus::Map::GotFocus. Adapted from OpenGangstar/gangstar-wch-decomp,
 * src/game/ui/MenuState.cpp:1546, commit 69988911f45f44aa0abe5305ed57be7161e1d984.
 * WCH MIT notice retained at src/game/rendering/WCH-LICENSE.txt.
 * In Miami the objective text comes from StoryManager's current mission.
 * A script override field replaces it with text 0x3150. The function also
 * sets Application::s_isInIGMFirst.
 */

class MenuWidget {};

class MenuManager {
public:
    static MenuManager* getInstance();
    void initMap();

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    unsigned char unobservedPrefix[488];
    MenuWidget** widgets;
    int widgetCount;
};

class Mission {
public:
    int getLastObjectiveText() const;
};

class StoryManager {
public:
    static StoryManager* getInstance();
    Mission* currentMission() const { return mission; }

private:
    void* unknown0;
    Mission* mission;  // +4
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    int objectiveOverride() const { return overrideActive; }

private:
    unsigned char unknownPrefix[1024];
    int overrideActive;  // +1024
};

class Application {
public:
    static bool s_isInIGMFirst;
};

namespace Widgets {

class IGMenu : public MenuWidget {
public:
    enum eButton { Button0, Button1, Button2, Button3, Button4, Button5 };

    void SetButtonInfo(eButton button, int textId, bool enabled);
    void SetTitleText(int textId);
    void SetBackButtonText(int textId);
    void GoToFrame(const char* name);
    void SetActiveButton(eButton button, bool animate);
};

class Objective : public MenuWidget {
public:
    void SetObjectiveText(int textId);
};

class BlackBox : public MenuWidget {
public:
    enum eState { StateZero = 0, StateOne = 1 };

    void SetState(eState state);
};

}  // namespace Widgets

namespace Menus {

class InGameMenu {
public:
    void GotFocus();

protected:
    unsigned char unknownPrefix[113];
    bool focusPending;   // +113
    int inputDelay;      // +116
};

class Map : public InGameMenu {
public:
    void GotFocus();
};

}  // namespace Menus

static const char fourButtonMenuFrame[] = "Show4";

void Menus::Map::GotFocus()
{
    InGameMenu::GotFocus();
    inputDelay = 250;
    focusPending = true;
    MenuManager* manager = MenuManager::getInstance();
    Widgets::IGMenu* menu = static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1));
    menu->SetButtonInfo(Widgets::IGMenu::Button0, 0x1032, true);
    menu->SetButtonInfo(Widgets::IGMenu::Button1, 0x1033, true);
    menu->SetButtonInfo(Widgets::IGMenu::Button2, 0x1034, true);
    menu->SetButtonInfo(Widgets::IGMenu::Button3, 0x100f, true);
    menu->SetTitleText(0x105b);
    menu->SetBackButtonText(0x102b);
    menu->GoToFrame(fourButtonMenuFrame);

    Widgets::Objective* objective =
        static_cast<Widgets::Objective*>(manager->getWidgetByIndex(2));
    int text = StoryManager::getInstance()->currentMission()->getLastObjectiveText();
    if (ScriptManager::getInstance()->objectiveOverride() != 0) {
        objective->SetObjectiveText(0x3150);
    } else {
        if (text == -1)
            text = 0x105f;
        objective->SetObjectiveText(text);
    }
    manager->initMap();
    static_cast<Widgets::BlackBox*>(manager->getWidgetByIndex(29))
        ->SetState(Widgets::BlackBox::StateOne);
    menu->SetActiveButton(Widgets::IGMenu::Button5, false);
    Application::s_isInIGMFirst = true;
}
