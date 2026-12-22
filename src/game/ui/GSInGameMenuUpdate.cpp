// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSInGameMenu.cpp (GSInGameMenu::update). Its MIT notice is
// retained in WCH-LICENSE.txt. Miami keeps the world hidden while a menu
// overlay flag is set, honours both s_skipFadeIn and s_switchFadeIn, and only
// resumes sounds (no ambient restart) when the fade-in finishes.

class StateMachine {
public:
    double getTimeStamp() const;
    void popState();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void resumeAllSounds();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
    void push(const char* name, bool keep);
    void topSetVisible(bool visible);

    unsigned char unknown0[504];
    bool keepWorldHidden;
};

class Application {
public:
    static Application* GetInstance();
    void SetDrawAll(bool drawAll);
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void hide();
    void show();
};

class GSInGameMenu {
public:
    virtual ~GSInGameMenu();
    void update(StateMachine* machine);

    static bool s_skipFadeIn;
    static bool s_switchFadeIn;

private:
    int state;
    int timer;
    int fadeDuration;
    int menuDepth;
};

static const char inGameMenuMapName[] = "Map";

void GSInGameMenu::update(StateMachine* machine)
{
    Application* app = Application::GetInstance();
    switch (state) {
    case 0:
        timer = static_cast<int>(timer - machine->getTimeStamp());
        if (timer <= 0) {
            state = 1;
            MenuManager::getInstance()->topSetVisible(false);
            MenuManager::getInstance()->push(inGameMenuMapName, false);
            app->SetDrawAll(false);
            CHudManager::s_hudManager->hide();
            TouchScreenBase::s_touchScreenBase->clear();
        }
        break;
    case 1:
        if (MenuManager::getInstance()->getDepth() <= menuDepth) {
            state = 2;
            if (!MenuManager::getInstance()->keepWorldHidden) {
                app->SetDrawAll(true);
                CHudManager::s_hudManager->show();
            }
            timer = fadeDuration = 350;
            if (s_skipFadeIn) {
                timer = 0;
                s_skipFadeIn = false;
            }
            if (s_switchFadeIn)
                timer = 0;
            MenuManager::getInstance()->topSetVisible(true);
        }
        break;
    case 2:
        timer = static_cast<int>(timer - machine->getTimeStamp());
        if (timer <= 0) {
            SoundManager::getInstance()->resumeAllSounds();
            TouchScreenBase::s_touchScreenBase->clear();
            machine->popState();
        }
        break;
    }
}
