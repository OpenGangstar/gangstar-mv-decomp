/* Menus::MainMenu::Notify. Adapted from OpenGangstar/gangstar-wch-decomp,
 * src/game/ui/MenuState.cpp:2694, commit 69988911f45f44aa0abe5305ed57be7161e1d984.
 * WCH MIT notice retained at src/game/rendering/WCH-LICENSE.txt.
 * Miami differences from WCH:
 * - Event 3 launches GLLive and event 4 launches IGP. Both switch the
 *   language first.
 * - Starting or continuing a game goes through Menus::loadProgress and
 *   StateMachine::popState.
 */

namespace glitch {
namespace core {
template <typename T> struct vector3d;
}
}

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int channel);
    void pauseAllSounds();
    void stopLowFpsMusic();
};

class StringManager {
public:
    int GetLanguage() const { return language; }

private:
    void* unknown0;
    int language;  // +4
};

class Application {
public:
    static Application* GetInstance();
    static bool s_isIGPFinishedRelease;
    StringManager* GetStringManager() const { return stringManager; }
    int IGPGLLIVELanguageSwitch(int language, bool glLive);

private:
    unsigned char unknownPrefix[0x179e0];
    StringManager* stringManager;  // +0x179e0
};

class StateMachine {
public:
    static StateMachine* getInstance();
    void popState();
};

class GS3DStuff {
public:
    static void streamingInit();
};

class SaveGame {
public:
    static bool Exists();
};

extern "C" void appDebugLog(const char* tag, const char* message);
void createIGP(int language);
void CreateGLLive(int language);

class MenuWidget {};

class MenuState {
public:
    bool Notify(const MenuWidget* widget, int event);
};

class MenuManager {
public:
    static MenuManager* getInstance();
    MenuState* getState(const char* name) const;
    void push(const char* name, bool animate);
    void clearFocus();

    MenuWidget* getWidgetByIndex(int index) const
    {
        MenuWidget* widget = 0;
        if (index < widgetCount)
            widget = widgets[index];
        return widget;
    }

private:
    unsigned char unobservedPrefix[488];
    MenuWidget** widgets;
    int widgetCount;
};

namespace Widgets {

class MainMenu : public MenuWidget {
public:
    int GetPressedButton() const;
};

}  // namespace Widgets

namespace Menus {

void loadProgress();

class Dialog : public MenuState {
public:
    void SetMessage(int textId);
};

class MainMenu : public MenuState {
public:
    bool Notify(const MenuWidget* widget, int event);

private:
    unsigned char unknownPrefix[112];
    bool newGameStarted;     // +112
    bool continuePending;    // +113
};

}  // namespace Menus

static const char infoAchievementsName[] = "InfoAchievements";
static const char gameloftTag[] = "----Gameloft-----";
static const char igpPressedMessage[] = "IGP PRESSEDddddddddddddddddddddddd";
static const char optionVolumesName[] = "OptionVolumes";
static const char confirmMenuName[] = "Confirm";

bool Menus::MainMenu::Notify(const MenuWidget* widget, int event)
{
    if (MenuState::Notify(widget, event))
        return true;

    MenuManager* manager = MenuManager::getInstance();
    if (widget != manager->getWidgetByIndex(0))
        return false;

    switch (event) {
    case 1:
        switch (static_cast<const Widgets::MainMenu*>(widget)->GetPressedButton()) {
        case 0:
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            newGameStarted = true;
            loadProgress();
            SoundManager::getInstance()->stopLowFpsMusic();
            StateMachine::getInstance()->popState();
            GS3DStuff::streamingInit();
            return true;
        case 1:
            if (SaveGame::Exists()) {
                continuePending = true;
                static_cast<Dialog*>(manager->getState(confirmMenuName))->SetMessage(0x1027);
                manager->push(confirmMenuName, false);
                return true;
            }
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            loadProgress();
            SoundManager::getInstance()->stopLowFpsMusic();
            StateMachine::getInstance()->popState();
            return true;
        case 2:
            manager->push(optionVolumesName, false);
            break;
        case 3:
            manager->push(infoAchievementsName, false);
            break;
        }
        return true;
    case 3:
        SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
        manager->clearFocus();
        SoundManager::getInstance()->pauseAllSounds();
        SoundManager::getInstance()->stopLowFpsMusic();
        CreateGLLive(Application::GetInstance()->IGPGLLIVELanguageSwitch(
            Application::GetInstance()->GetStringManager()->GetLanguage(), true));
        return false;
    case 4:
        if (!Application::s_isIGPFinishedRelease)
            return false;
        appDebugLog(gameloftTag, igpPressedMessage);
        SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
        manager->clearFocus();
        SoundManager::getInstance()->pauseAllSounds();
        SoundManager::getInstance()->stopLowFpsMusic();
        createIGP(Application::GetInstance()->IGPGLLIVELanguageSwitch(
            Application::GetInstance()->GetStringManager()->GetLanguage(), false));
        return false;
    }
    return false;
}
