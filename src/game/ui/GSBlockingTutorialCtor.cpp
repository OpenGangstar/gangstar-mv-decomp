// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSBlockingTutorial.cpp (GSBlockingTutorial::ctor). Its MIT
// notice is retained in WCH-LICENSE.txt. Miami locks the HUD, closes an open
// tutorial and starts the cutscene sound mode before pushing the blocking
// tutorial.

class StateMachine;

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void pause();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void beginCutscene();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    bool hasTutorialActive() const;
    void closeTutorial();
    void popAll(bool animate);
    int getDepth() const;
    void hideTexts();
    void push(const char* name, bool keep);
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void lock();
};

class GSBlockingTutorial {
public:
    virtual ~GSBlockingTutorial();
    void ctor(const StateMachine* machine);

private:
    int menuDepth;
};

static const char blockingTutorialMenuName[] = "BlockingTutorial";

void GSBlockingTutorial::ctor(const StateMachine*)
{
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::s_hudManager->lock();
    if (MenuManager::getInstance()->hasTutorialActive())
        MenuManager::getInstance()->closeTutorial();
    SoundManager::getInstance()->beginCutscene();
    MenuManager::getInstance()->popAll(false);
    menuDepth = MenuManager::getInstance()->getDepth();
    MenuManager::getInstance()->hideTexts();
    MenuManager::getInstance()->push(blockingTutorialMenuName, false);
}
