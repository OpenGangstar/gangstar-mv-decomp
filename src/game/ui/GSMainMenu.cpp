// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSMainMenu.cpp (update, ctor) and src/game/app/GSMainMenu.cpp
// (dtor). Its MIT notice is retained in src/game/world/WCH-LICENSE.txt.
// Reconstructed from Miami retail assembly.
//
// Translation unit Game/States/GSMainMenu.cpp (GSMainMenu.cpp#1844), in
// retail address order. GSMainMenu::ctor is GSMainMenu's key function, so
// this file emits _ZTV10GSMainMenu, as retail does; it justifies the
// header-inline IsKindOf (retail WEAK). State-kind identifier: GSMainMenu 3.
//
// ctor, dtor and update are defined in that order: GCC 4.4 assembles them
// in reverse, which gives retail's update, dtor, ctor order and pools the
// logo and menu names in .rodata.str1.4 as retail does (LogoLatin,
// LogoKorean, LogoJapanese, MainMenu). The names are plain string literals,
// as in WCH.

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

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void pause(const StateMachine* machine);
    virtual void resume(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
    virtual void draw2d(const StateMachine* machine);
    virtual void sleep(const StateMachine* machine);
    virtual void wakeup(const StateMachine* machine);
    virtual bool IsKindOf(int kind);
    virtual bool isDrawable();
};

class LevelObject {
private:
    unsigned int storage;
};

class PlayerPrimaryBase {
public:
    virtual void slot0();
};

class Player : public PlayerPrimaryBase, public LevelObject {
public:
    static Player* s_player;
    enum eContext { ContextNone = -1 };
};

class Script {
public:
    enum eType {
        TypeDefault = 0
    };

    void run();
};

extern Script* pScriptMainMenu;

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
    bool areAnimsEnabled() const;
    void enableAnims(bool enabled);
    RenderFX* getMenuFX();
    void push(const char* name, bool keep);
    void popAll(bool silent);
};

class StringManager {
public:
    int GetCurrentPack() const { return currentPack; }

private:
    int unknown0;
    int currentPack;
};

class CControlManager {
public:
    void unlock();
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }
    void SetDrawAll(bool drawAll);

private:
    unsigned char unknownPrefix[0x179e0];
    StringManager* stringManager;        // +0x179e0

public:
    CControlManager* controlManager;     // +0x179e4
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
    void unlock();
    void show();
};

class CameraManager {
public:
    static CameraManager* getInstance();
    static void clean();
    void setTarget(LevelObject* target);

    unsigned char unknown0[38];
    bool touchScreenInputs;              // +38
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void freezeRunningScripts(const Script* except, Player::eContext context, int mission);
    void unlockFrozenScripts();
    Script* getScript(int id, Script::eType type) const;

    static bool s_isInMenu;
    static int s_fadeTime;
    static int s_fadeIntensity;
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void missionResumeFadeOut();
};

class GS3DStuff {
public:
    static void streamingInit();
};

class GSMainMenu : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSMainMenu();
    virtual ~GSMainMenu();
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
    virtual void draw2d(const StateMachine* machine);
    virtual bool IsKindOf(int kind) { return kind == 3; }

private:
    int unknown4;
    int unknown8;
    int unknown12;
    int unknown16;
};

GSMainMenu::GSMainMenu() : unknown4(0), unknown8(0), unknown12(0), unknown16(0) {}

GSMainMenu::~GSMainMenu() {}

void GSMainMenu::draw(const StateMachine*) {}

void GSMainMenu::draw2d(const StateMachine*) {}

// Does not load the save here: freezes the running scripts, starts
// main-menu script 81, hides the HUD and title logos and moves the sound
// listener far away.
void GSMainMenu::ctor(const StateMachine*)
{
    Application::GetInstance();
    TouchScreenBase::s_touchScreenBase->clear();
    MenuManager::getInstance()->push("MainMenu", true);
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
    MenuManager::getInstance()->getMenuFX()->SetVisible("LogoLatin", false);
    MenuManager::getInstance()->getMenuFX()->SetVisible("LogoKorean", false);
    MenuManager::getInstance()->getMenuFX()->SetVisible("LogoJapanese", false);
    CameraManager::getInstance()->touchScreenInputs = false;
    const glitch::core::vector3d<float> position(-1000000.0f, 1000000.0f, 0.0f);
    const glitch::core::vector3d<float> up(0.0f, 1.0f, 0.0f);
    const glitch::core::vector3d<float> forward(0.0f, 0.0f, 1.0f);
    SoundManager::getInstance()->setListenerPos(position, up, forward);
}

// Restores the game state on leaving the main menu: camera target,
// drawing, scripts, fade values, controls and HUD. It also hides the three
// logo clips and sets CameraManager +38.
void GSMainMenu::dtor(const StateMachine*)
{
    MenuManager::getInstance()->popAll(true);
    CameraManager::clean();
    CameraManager::getInstance()->setTarget(Player::s_player);
    Application::GetInstance()->SetDrawAll(false);
    Application::GetInstance()->SetDrawAll(true);
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->freezeRunningScripts(0, Player::ContextNone, -1);
    ScriptManager::s_isInMenu = false;
    ScriptManager::getInstance()->unlockFrozenScripts();
    ScriptManager::s_fadeTime = -999;
    ScriptManager::s_fadeIntensity = -999;
    StoryManager::getInstance()->missionResumeFadeOut();
    Application::GetInstance()->controlManager->unlock();
    CHudManager* hud = CHudManager::s_hudManager;
    hud->unlock();
    hud->show();
    StateMachine::s_isInMainMenu = false;
    GS3DStuff::streamingInit();
    MenuManager::getInstance()->getMenuFX()->SetVisible("LogoLatin", false);
    MenuManager::getInstance()->getMenuFX()->SetVisible("LogoKorean", false);
    MenuManager::getInstance()->getMenuFX()->SetVisible("LogoJapanese", false);
    CameraManager::getInstance()->touchScreenInputs = true;
}

// Selects the title logo for the current string pack: 6 shows the Korean
// logo, 5 the Japanese one, and every other pack the Latin one.
void GSMainMenu::update(StateMachine*)
{
    if (!MenuManager::getInstance()->areAnimsEnabled())
        MenuManager::getInstance()->enableAnims(true);

    if (Application::GetInstance()->GetStringManager()->GetCurrentPack() == 6) {
        MenuManager::getInstance()->getMenuFX()->SetVisible("LogoLatin", false);
        MenuManager::getInstance()->getMenuFX()->SetVisible("LogoKorean", true);
        MenuManager::getInstance()->getMenuFX()->SetVisible("LogoJapanese", false);
    } else if (Application::GetInstance()->GetStringManager()->GetCurrentPack() == 5) {
        MenuManager::getInstance()->getMenuFX()->SetVisible("LogoLatin", false);
        MenuManager::getInstance()->getMenuFX()->SetVisible("LogoKorean", false);
        MenuManager::getInstance()->getMenuFX()->SetVisible("LogoJapanese", true);
    } else {
        MenuManager::getInstance()->getMenuFX()->SetVisible("LogoLatin", true);
        MenuManager::getInstance()->getMenuFX()->SetVisible("LogoKorean", false);
        MenuManager::getInstance()->getMenuFX()->SetVisible("LogoJapanese", false);
    }
}
