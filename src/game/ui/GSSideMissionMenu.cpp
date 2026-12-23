// GSSideMissionMenu.cpp: the side-mission confirmation game state.
// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSSideMissionMenu.cpp. Its MIT notice is retained in
// WCH-LICENSE.txt. Miami reaches the touch screen, HUD and player through
// their static instances, and plays sounds 96/93 through
// SoundManager::fireAndForget. update pops the state before confirming the
// side mission, or stops it (with a reset) before popping.
//
// StateBase's virtuals are declared here but defined in StateBase's own TU,
// so its vtable and inline helpers are not emitted in this file.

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

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

namespace glitch {
namespace core {
template<class T> class vector3d;
}
}

class StateMachine {
public:
    static StateMachine* getInstance();
    void popState();
};

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine*);
    virtual void dtor(const StateMachine*);
    virtual void pause(const StateMachine*);
    virtual void resume(const StateMachine*);
    virtual void update(StateMachine*);
    virtual void draw(const StateMachine*);
    virtual void draw2d(const StateMachine*);
    virtual void sleep(const StateMachine*);
    virtual void wakeup(const StateMachine*);
    virtual bool IsKindOf(int);
    virtual bool isDrawable();
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void pause();
    void resume();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

class MenuState;

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
    void hideTexts();
    void showTexts();
    MenuState* getState(const char* name) const;
    void push(const char* name, bool keep);
};

namespace Menus {
class Dialog {
public:
    void SetMessage(int id);
};

class Confirm {
public:
    bool Confirmed() const;
};
}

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

class Vehicle {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual void unknown17();
    virtual void unknown18();
    virtual void unknown19();
    virtual void unknown20();
    virtual void unknown21();
    virtual void unknown22();
    virtual void unknown23();
    virtual void unknown24();
    virtual void unknown25();
    virtual void unknown26();
    virtual void unknown27();
    virtual void unknown28();
    virtual void unknown29();
    virtual void unknown30();
    virtual void unknown31();
    virtual void unknown32();
    virtual void unknown33();
    virtual void unknown34();
    virtual void unknown35();
    virtual void unknown36();
    virtual void unknown37();
    virtual void unknown38();
    virtual void unknown39();
    virtual void unknown40();
    virtual void Stop();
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
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual Vehicle* getVehicle();
};

class SideMission {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual int getStartMessage();
};

class SideMissionManager {
public:
    static SideMission* s_currentMission;
    static void confirm();
    static void stop(bool reset);
};

class GSSideMissionMenu : public StateBase {
public:
    GSSideMissionMenu();
    virtual ~GSSideMissionMenu();
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
    virtual void draw2d(const StateMachine* machine);

private:
    int state;
    int fadeDuration;
    int timer;
    int menuDepth;
    Vehicle* stoppedVehicle;
};

GSSideMissionMenu::GSSideMissionMenu() : state(0), fadeDuration(0), timer(0), menuDepth(0), stoppedVehicle(0) {}

GSSideMissionMenu::~GSSideMissionMenu() {}

void GSSideMissionMenu::draw(const StateMachine*) {}

void GSSideMissionMenu::draw2d(const StateMachine*) {}

void GSSideMissionMenu::update(StateMachine*)
{
    if (menuDepth < MenuManager::getInstance()->getDepth())
        return;
    bool confirmed = reinterpret_cast<Menus::Confirm*>(MenuManager::getInstance()->getState("Confirm"))->Confirmed();
    if (!confirmed) {
        SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
        SideMissionManager::stop(true);
        StateMachine::getInstance()->popState();
    } else {
        SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
        StateMachine::getInstance()->popState();
        SideMissionManager::confirm();
    }
}

void GSSideMissionMenu::dtor(const StateMachine*)
{
    MenuManager::getInstance()->showTexts();
    CHudManager::s_hudManager->show();
    ScriptManager::getInstance()->resume();
}

void GSSideMissionMenu::ctor(const StateMachine*)
{
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::s_hudManager->hide();
    menuDepth = MenuManager::getInstance()->getDepth();
    MenuManager::getInstance()->hideTexts();
    Menus::Dialog* confirm = reinterpret_cast<Menus::Dialog*>(MenuManager::getInstance()->getState("Confirm"));
    confirm->SetMessage(SideMissionManager::s_currentMission->getStartMessage());
    MenuManager::getInstance()->push("Confirm", false);
    stoppedVehicle = Player::s_player->getVehicle();
    if (stoppedVehicle)
        stoppedVehicle->Stop();
}
