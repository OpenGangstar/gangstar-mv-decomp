// Small Menus::* members: OptionGameSettings::GetOrientation, Map::LostFocus
// and Menus::loadProgress. Reconstructed from Miami retail assembly; class
// shapes follow gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp (see src/game/rendering/WCH-LICENSE.txt).

class GS3DStuff {
public:
    static bool b_isAutoOri;
    static int s_orientation;
};

class Application {
public:
    static bool s_isInIGMFirst;
};

class MenuState {
public:
    virtual ~MenuState();
    virtual void LostFocus();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void cleanupMap();
    MenuState* getState(const char* name) const;
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void gameLoad(bool newGame);
};

namespace Menus {

class InGameMenu : public MenuState {
public:
    virtual ~InGameMenu();
};

class OptionGameSettings : public InGameMenu {
public:
    virtual ~OptionGameSettings();
    int GetOrientation();
};

int OptionGameSettings::GetOrientation()
{
    if (GS3DStuff::b_isAutoOri)
        return 2;
    return GS3DStuff::s_orientation != 3;
}

class Map : public InGameMenu {
public:
    virtual ~Map();
    virtual void LostFocus();
};

void Map::LostFocus()
{
    MenuState::LostFocus();
    MenuManager::getInstance()->cleanupMap();
    Application::s_isInIGMFirst = false;
}

class MainMenu : public MenuState {
public:
    virtual ~MainMenu();
    bool GameContinue() const;
};

static const char mainMenuName[] = "MainMenu";

void loadProgress()
{
    bool resume = static_cast<MainMenu*>(MenuManager::getInstance()->getState(mainMenuName))->GameContinue();
    StoryManager::getInstance()->gameLoad(!resume);
}

}  // namespace Menus
