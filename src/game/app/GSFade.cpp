// GSFade.cpp: one source for the retail translation unit GSFade.cpp (STT_FILE #1628,
// Game/States), verified in per-TU mode (miami_tu_v1). It merges the GSFade bodies of the
// former units GameStateStructors.cpp, GameStateHooks.cpp, GSFadeDraw2d.cpp and
// GSFadeUpdate.cpp, and the unintegrated legacy-b unit GSFadeStates.cpp, on one class view.
// Functions appear in retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/core/StateBase.h and src/game/app/GSFade.cpp. WCH MIT notice retained in
// src/game/world/WCH-LICENSE.txt. Miami's draw2d computes the fade alpha and queries the
// screen dimensions, but no rectangle draw call remains. Its StateMachine time stamp is a
// double, so the countdown (+12) is updated in double precision, and every phase other
// than 1 is the fade-in.
//
// The destructor is GSFade's key function, so this file emits _ZTV6GSFade (an uncredited
// data extra). Its StateBase slots (pause, resume, sleep, wakeup, IsKindOf,
// isDrawable) are defined elsewhere.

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

class StateMachine {
public:
    static StateMachine* getInstance();
    double getTimeStamp() const;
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
    virtual bool IsKindOf(int kind);
    virtual bool isDrawable();
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void show();
    void hide();
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void pause();
    void resume();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void showTexts();
    void hideTexts();
};

class Vehicle {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual void unknownSlot17();
    virtual void unknownSlot18();
    virtual void unknownSlot19();
    virtual void unknownSlot20();
    virtual void unknownSlot21();
    virtual void unknownSlot22();
    virtual void unknownSlot23();
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual void unknownSlot26();
    virtual void unknownSlot27();
    virtual void unknownSlot28();
    virtual void unknownSlot29();
    virtual void unknownSlot30();
    virtual void unknownSlot31();
    virtual void unknownSlot32();
    virtual void unknownSlot33();
    virtual void unknownSlot34();
    virtual void unknownSlot35();
    virtual void unknownSlot36();
    virtual void unknownSlot37();
    virtual void unknownSlot38();
    virtual void unknownSlot39();
    virtual void unknownSlot40();
    virtual void unknownSlot41();
    virtual void unknownSlot42();
    virtual void unknownSlot43();
    virtual void unknownSlot44();
    virtual void unknownSlot45();
    virtual void unknownSlot46();
    virtual void unknownSlot47();
    virtual void unknownSlot48();
    virtual void unknownSlot49();
    virtual void unknownSlot50();
    virtual void unknownSlot51();
    virtual void UpdateCarSounds();  // slot 52 (+208)

    void mobilize();
    void immobilize();
};

class Player {
public:
    static Player* s_player;
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16();
    virtual Vehicle* getVehicle(); // +0x44
};

class GSFade : public StateBase {
public:
    GSFade();
    virtual ~GSFade();
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
    virtual void draw2d(const StateMachine* machine);

private:
    int phase;         // +4
    int duration;      // +8
    int remaining;     // +12
    Vehicle* vehicle;  // +16
};

// ---------------------------------------------------------------------------
// Bodies, retail address order.

GSFade::GSFade() : duration(0), remaining(0) {}

GSFade::~GSFade() {}

void GSFade::draw(const StateMachine*)
{
}

void GSFade::draw2d(const StateMachine*)
{
    int alpha;
    if (phase == 1)
        alpha = remaining * 255 / duration;
    else
        alpha = 255 - remaining * 255 / duration;
    if (alpha > 0) {
        int width, height;
        Application::GetInstance()->GetScreenDimensions(width, height);
    }
}

void GSFade::update(StateMachine* machine)
{
    if (vehicle)
        vehicle->UpdateCarSounds();
    remaining -= machine->getTimeStamp();
    switch (phase) {
    default:
        if (remaining < 0) {
            phase = 1;
            remaining = 250;
            duration = 250;
        }
        break;
    case 1:
        if (remaining < 0) {
            if (vehicle)
                vehicle->mobilize();
            StateMachine::getInstance()->popState();
        }
        break;
    }
}

void GSFade::dtor(const StateMachine*)
{
    MenuManager::getInstance()->showTexts();
    CHudManager::s_hudManager->show();
    ScriptManager::getInstance()->resume();
}

void GSFade::ctor(const StateMachine*)
{
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::s_hudManager->hide();
    MenuManager::getInstance()->hideTexts();
    phase = 0;
    remaining = 250;
    duration = 250;
    vehicle = Player::s_player->getVehicle();
    if (vehicle)
        vehicle->immobilize();
}
