// The GSInGameMenu.cpp translation unit (file symbol 1748), reconstructed from
// Miami retail assembly. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/GSInGameMenu.cpp; its
// MIT notice is retained in src/game/rendering/WCH-LICENSE.txt.
// draw2d uses altered excerpts of the Irrlicht 1.4.2 color and rectangle
// interfaces, Copyright (C) 2002-2008 Nikolaus Gebhardt:
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be clearly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.
//
// Merged from gs-in-game-menu-ctor, -dtor, -update, -draw2d, -switch-fadein and
// the GSInGameMenu parts of game-menu-state-structors, gs-menu-is-kind-of and
// ui-gs-menu-stubs. skipFadeIn comes from the legacy-b pool worker.
//
// The in-game menu fades the world out (state 0), waits while the map menu is
// open (state 1) and fades back in (state 2). Miami loops sound 12, deactivates
// the HUD screen and parks the visible mission objective texts while it is open.
// IsKindOf is defined in the class (retail WEAK, emitted with the vtable).
// The static members and mission objective globals are defined elsewhere in this
// TU's data and are referenced as externals.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

namespace glitch {
namespace core {

template<class T> class vector3d;

template<class T> class position2d {
public:
    position2d(T x, T y) : X(x), Y(y) {}

    T X, Y;
};

template<class T> class rect {
public:
    rect(T left, T top, T right, T bottom)
        : UpperLeftCorner(left, top), LowerRightCorner(right, bottom) {}

    position2d<T> UpperLeftCorner;
    position2d<T> LowerRightCorner;
};

}  // namespace core

namespace video {

class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : b(blue), g(green), r(red), a(alpha) {}

    unsigned char b, g, r, a;
};

class C2DDriver {
public:
    void draw2DRectangle(SColor color, const core::rect<int>& rectangle,
                         const core::rect<int>* clip);
};

}  // namespace video

class IDevice;

}  // namespace glitch

class StateMachine {
public:
    double getTimeStamp() const;
    void popState();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    int playEx(int id, const glitch::core::vector3d<float>* position, bool loop, float volume, int channel,
               bool fade, float pitch, void (*callback)());
    void stop(int sound, int channel, float fade);
    void resumeAllSounds();

private:
    unsigned char unknown0[636];

public:
    bool forcePlay;  // +636
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void pause();
    void resume();
};

class Application {
public:
    static Application* GetInstance();
    void SetDrawAll(bool drawAll);
    void GetScreenDimensions(int& width, int& height) const;
};

class MenuManager {
public:
    enum eText {
        TextUnknown = 0
    };

    static MenuManager* getInstance();
    int getDepth() const;
    void hideTexts();
    void showTexts();
    void setText(eText text, int id, int* arguments);
    int getTextId(eText text) const;
    bool isCurrentState(const char* name) const;
    void push(const char* name, bool keep);
    void topSetVisible(bool visible);

    unsigned char unknown0[504];
    bool keepWorldHidden;  // +504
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
    void unlock();
    void activateScreen();
    void deactivateScreen();
    void hide();
    void show();
};

class Character {
public:
    bool isInAVehicle() const;

private:
    void* vtable;
};

class PlayerBase {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void refresh();
};

class Player : public PlayerBase, public Character {
public:
    static Player* s_player;

    unsigned char unknownFields[0x459 - 8];
    bool hidden;
    bool frozen;
};

// Mission objective texts to show again after the menu closes. An id of -1 means none.
bool missionObjectiveDrawn;
bool newMissionObjectiveDrawn;
int missionObjectiveTextID = -1;
int newMissionObjectiveTextID = -1;

// Adapted from WCH src/game/core/StateBase.h. The inline destructor's vtable
// store is all that survives of the empty state destructors.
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

class GSInGameMenu : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSInGameMenu();
    virtual ~GSInGameMenu();
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
    virtual void draw2d(const StateMachine* machine);
    virtual bool IsKindOf(int kind) { return kind == 4; }

    static void skipFadeIn();
    static void switchFadein(bool fadeIn);

    static bool s_skipFadeIn;
    static bool s_switchFadeIn;

private:
    int state;         // +4
    int timer;         // +8
    int fadeDuration;  // +12
    int menuDepth;     // +16
};

static const char blockingTutorialMenuName[] = "BlockingTutorial";
static const char inGameMenuMapName[] = "Map";

GSInGameMenu::GSInGameMenu() : state(0), timer(0), fadeDuration(0), menuDepth(0) {}

GSInGameMenu::~GSInGameMenu() {}

void GSInGameMenu::draw(const StateMachine*) {}

bool GSInGameMenu::s_skipFadeIn;
bool GSInGameMenu::s_switchFadeIn;

void GSInGameMenu::skipFadeIn()
{
    s_skipFadeIn = true;
}

void GSInGameMenu::switchFadein(bool fadeIn)
{
    s_switchFadeIn = fadeIn;
}

void GSInGameMenu::draw2d(const StateMachine*)
{
    int alpha;
    if (state == 0)
        alpha = 255 - timer * 255 / fadeDuration;
    else if (state == 2)
        alpha = timer * 255 / fadeDuration;
    else
        return;
    if (alpha > 0) {
        Application* application = Application::GetInstance();
        glitch::IDevice* device = *reinterpret_cast<glitch::IDevice* const*>(
            reinterpret_cast<const unsigned char*>(application) + 0x179bc);
        glitch::video::C2DDriver* driver = *reinterpret_cast<glitch::video::C2DDriver* const*>(
            reinterpret_cast<const unsigned char*>(device) + 20);
        int width, height;
        application->GetScreenDimensions(width, height);
        driver->draw2DRectangle(glitch::video::SColor(alpha, 0, 0, 0),
                               glitch::core::rect<int>(0, 0, width, height), 0);
    }
}

// Keeps the world hidden while a menu overlay flag is set, honours both
// s_skipFadeIn and s_switchFadeIn, and only resumes sounds (no ambient restart)
// when the fade-in finishes.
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

// Refreshes an on-foot player, stops sound 12, reactivates the HUD screen and
// restores the pending mission objective texts.
void GSInGameMenu::dtor(const StateMachine*)
{
    if (!Player::s_player->isInAVehicle() && !Player::s_player->hidden && !Player::s_player->frozen)
        Player::s_player->refresh();
    SoundManager::getInstance()->stop(12, -1, 0.0f);

    MenuManager* menuManager = MenuManager::getInstance();
    menuManager->showTexts();
    Application::GetInstance();
    ScriptManager::getInstance()->resume();
    CHudManager* hud;
    if (!menuManager->isCurrentState(blockingTutorialMenuName)) {
        hud = CHudManager::s_hudManager;
        hud->unlock();
    } else {
        hud = CHudManager::s_hudManager;
    }
    TouchScreenBase::s_touchScreenBase->clear();
    hud->activateScreen();

    if (missionObjectiveDrawn) {
        MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(9), missionObjectiveTextID, 0);
        missionObjectiveTextID = -1;
        missionObjectiveDrawn = false;
    }
    if (newMissionObjectiveDrawn) {
        MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(10), newMissionObjectiveTextID, 0);
        newMissionObjectiveTextID = -1;
        newMissionObjectiveDrawn = false;
    }
}

void GSInGameMenu::ctor(const StateMachine*)
{
    menuDepth = MenuManager::getInstance()->getDepth();
    timer = fadeDuration = 150;
    state = 0;
    Application::GetInstance();
    ScriptManager::getInstance()->pause();
    MenuManager::getInstance()->hideTexts();
    SoundManager* sound = SoundManager::getInstance();
    sound->forcePlay = true;
    sound->playEx(12, 0, true, 1.0f, 0, true, 1.0f, 0);
    sound->forcePlay = false;
    CHudManager* hud = CHudManager::s_hudManager;
    hud->lock();
    TouchScreenBase::s_touchScreenBase->clear();
    hud->deactivateScreen();

    MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(0), -1, 0);
    if (MenuManager::getInstance()->getTextId(static_cast<MenuManager::eText>(9)) != -1) {
        missionObjectiveTextID = MenuManager::getInstance()->getTextId(static_cast<MenuManager::eText>(9));
        MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(9), -1, 0);
        missionObjectiveDrawn = true;
    }
    if (MenuManager::getInstance()->getTextId(static_cast<MenuManager::eText>(10)) != -1) {
        newMissionObjectiveTextID = MenuManager::getInstance()->getTextId(static_cast<MenuManager::eText>(10));
        MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(10), -1, 0);
        newMissionObjectiveDrawn = true;
    }
}
