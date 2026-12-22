// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSMainMenu.cpp (GSMainMenu::ctor). Its MIT notice is retained
// in WCH-LICENSE.txt. Miami does not load the save here: it freezes the
// running scripts, starts main-menu script 81, hides the HUD and title logos
// and moves the sound listener far away.

namespace glitch {
namespace core {
template<class T>
class vector3d {
public:
    vector3d(T nx, T ny, T nz) : X(nx), Y(ny), Z(nz) {}

    T X;
    T Y;
    T Z;
};
}
}

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void setListenerPos(const glitch::core::vector3d<float>& position,
                        const glitch::core::vector3d<float>& up,
                        const glitch::core::vector3d<float>& forward);
};

class RenderFX {
public:
    void SetVisible(const char* path, bool visible);
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void push(const char* name, bool keep);
    RenderFX* getMenuFX();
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
    void lock();
};

class CameraManager {
public:
    static CameraManager* getInstance();

    unsigned char unknown0[38];
    bool touchScreenInputs;
};

class Script {
public:
    enum eType {
        TypeDefault = 0
    };

    void run();
};

class Player {
public:
    enum eContext {
        ContextNone = -1
    };
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void freezeRunningScripts(const Script* except, Player::eContext context, int mission);
    Script* getScript(int id, Script::eType type) const;

    static bool s_isInMenu;
};

extern Script* pScriptMainMenu;

class GSMainMenu {
public:
    virtual ~GSMainMenu();
    void ctor(const StateMachine* machine);
};

static const char mainMenuName[] = "MainMenu";
static const char logoLatinPath[] = "LogoLatin";
static const char logoKoreanPath[] = "LogoKorean";
static const char logoJapanesePath[] = "LogoJapanese";

void GSMainMenu::ctor(const StateMachine*)
{
    Application::GetInstance();
    TouchScreenBase::s_touchScreenBase->clear();
    MenuManager::getInstance()->push(mainMenuName, true);
    Application::GetInstance()->SetDrawAll(false);
    Application::GetInstance()->SetDrawAll(true);
    ScriptManager::getInstance()->freezeRunningScripts(0, Player::ContextNone, -1);
    pScriptMainMenu = ScriptManager::getInstance()->getScript(81, Script::TypeDefault);
    if (pScriptMainMenu)
        pScriptMainMenu->run();
    ScriptManager::s_isInMenu = true;
    CHudManager* hud = CHudManager::s_hudManager;
    hud->hide();
    hud->lock();
    StateMachine::s_isInMainMenu = true;
    MenuManager::getInstance()->getMenuFX()->SetVisible(logoLatinPath, false);
    MenuManager::getInstance()->getMenuFX()->SetVisible(logoKoreanPath, false);
    MenuManager::getInstance()->getMenuFX()->SetVisible(logoJapanesePath, false);
    CameraManager::getInstance()->touchScreenInputs = false;
    const glitch::core::vector3d<float> position(-1000000.0f, 1000000.0f, 0.0f);
    const glitch::core::vector3d<float> up(0.0f, 1.0f, 0.0f);
    const glitch::core::vector3d<float> forward(0.0f, 0.0f, 1.0f);
    SoundManager::getInstance()->setListenerPos(position, up, forward);
}
