// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSMainMenu.cpp (GSMainMenu::update). Its MIT notice is retained
// in WCH-LICENSE.txt. Miami also selects the title logo for the current
// string pack: 6 shows the Korean logo, 5 the Japanese one, and every other
// pack the Latin one.

class StateMachine;

class RenderFX {
public:
    void SetVisible(const char* path, bool visible);
};

class MenuManager {
public:
    static MenuManager* getInstance();
    bool areAnimsEnabled() const;
    void enableAnims(bool enabled);
    RenderFX* getMenuFX();
};

class StringManager {
public:
    int GetCurrentPack() const { return currentPack; }

private:
    int unknown0;
    int currentPack;
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

private:
    unsigned char unknownPrefix[0x179e0];
    StringManager* stringManager;
};

class GSMainMenu {
public:
    void update(StateMachine* machine);
};

static const char logoLatinPath[] = "LogoLatin";
static const char logoKoreanPath[] = "LogoKorean";
static const char logoJapanesePath[] = "LogoJapanese";

void GSMainMenu::update(StateMachine*)
{
    if (!MenuManager::getInstance()->areAnimsEnabled())
        MenuManager::getInstance()->enableAnims(true);

    if (Application::GetInstance()->GetStringManager()->GetCurrentPack() == 6) {
        MenuManager::getInstance()->getMenuFX()->SetVisible(logoLatinPath, false);
        MenuManager::getInstance()->getMenuFX()->SetVisible(logoKoreanPath, true);
        MenuManager::getInstance()->getMenuFX()->SetVisible(logoJapanesePath, false);
    } else if (Application::GetInstance()->GetStringManager()->GetCurrentPack() == 5) {
        MenuManager::getInstance()->getMenuFX()->SetVisible(logoLatinPath, false);
        MenuManager::getInstance()->getMenuFX()->SetVisible(logoKoreanPath, false);
        MenuManager::getInstance()->getMenuFX()->SetVisible(logoJapanesePath, true);
    } else {
        MenuManager::getInstance()->getMenuFX()->SetVisible(logoLatinPath, true);
        MenuManager::getInstance()->getMenuFX()->SetVisible(logoKoreanPath, false);
        MenuManager::getInstance()->getMenuFX()->SetVisible(logoJapanesePath, false);
    }
}
