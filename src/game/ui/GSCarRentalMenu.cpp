// The GSCarRentalMenu.cpp translation unit (file symbol 1570,
// Game/States/GSCarRentalMenu.cpp), reconstructed from Miami retail assembly.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSCarRentalMenu.cpp and src/game/core/StateBase.h; MIT notice
// retained in src/game/rendering/WCH-LICENSE.txt.
//
// Merged from gs-car-rental-menu-ctor and the GSCarRentalMenu parts of
// game-menu-state-structors and ui-gs-menu-stubs. dtor comes from the legacy-b
// pool worker. Miami reaches the player, touch screen and HUD through their
// static instances and deactivates the HUD screen instead of touching the camera
// inputs.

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

class StateMachine;

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void pause();
    void resume();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void hideTexts();
    void showTexts();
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
    void hide();
    void show();
    void activateScreen();
    void deactivateScreen();
};

class Player {
public:
    static Player* s_player;

    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void Stop();
};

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

class GSCarRentalMenu : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSCarRentalMenu();
    virtual ~GSCarRentalMenu();
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
};

GSCarRentalMenu::GSCarRentalMenu() {}

GSCarRentalMenu::~GSCarRentalMenu() {}

void GSCarRentalMenu::update(StateMachine*) {}

void GSCarRentalMenu::draw(const StateMachine*) {}

void GSCarRentalMenu::dtor(const StateMachine*)
{
    MenuManager::getInstance()->showTexts();
    CHudManager* hud = CHudManager::s_hudManager;
    hud->show();
    ScriptManager::getInstance()->resume();
    hud->activateScreen();
}

void GSCarRentalMenu::ctor(const StateMachine*)
{
    Player::s_player->Stop();
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager* hud = CHudManager::s_hudManager;
    hud->hide();
    MenuManager::getInstance()->hideTexts();
    MenuManager::getInstance()->push("InGameCarRental", false);
    hud->deactivateScreen();
}
