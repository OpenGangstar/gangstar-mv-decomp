// GSMinisave.cpp: one source for the retail translation unit GSMinisave.cpp
// (STT_FILE #1871, Game/States), verified in per-TU mode (miami_tu_v1). It merges the
// GSMinisave bodies of the former units GameStateStructors.cpp and GameStateStubs.cpp, and
// legacy-b's unintegrated GSMinisaveUpdate.cpp, on one class view. Functions appear in
// retail address order.
//
// GSMinisave is Miami only (Gangstar WCH has no minisave state); the StateBase view is
// adapted from gangstar-wch-decomp 69988911, src/game/core/StateBase.h (see
// src/game/world/WCH-LICENSE.txt). update: while the state's menu is on top, the timer
// counts down by the state machine's time stamp. State 0 waits for the "Minisave"
// confirmation: on yes it plays sound 96 and loads the minisave, on no it plays sound 93
// and pops the state. States 1 and 2 move on once the timer goes negative, and state 2
// pops. ctor clears the touches, pauses the scripts, hides the HUD and pushes the
// "Minisave" confirmation with message 0x30a7; dtor undoes the first three. Names describe
// observed use only.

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

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int id, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

namespace Menus {
class Dialog {
public:
    void SetMessage(int textId);
};

class Confirm : public Dialog {
public:
    bool Confirmed() const;
};
}

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
    void* getState(const char* name) const;
    void push(const char* name, bool immediate);
    void showTexts();
    void hideTexts();
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void pause();
    void resume();
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void show();
    void hide();
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    void MiniSaveLoad();

private:
    unsigned int storage[2];
};

class GS3DStuff {
public:
    static void streamingInit();
};

class GSMinisave : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSMinisave();
    virtual ~GSMinisave();
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
    virtual void draw2d(const StateMachine* machine);

private:
    int state;                   // +4
    int unknown8;                // +8
    int timer;                   // +12
    int depth;                   // +16
};

// ---------------------------------------------------------------------------
// Bodies, retail address order.

GSMinisave::GSMinisave() : state(0), unknown8(0), timer(0), depth(0) {}

GSMinisave::~GSMinisave() {}

void GSMinisave::draw(const StateMachine*)
{
}

void GSMinisave::draw2d(const StateMachine*)
{
}

void GSMinisave::update(StateMachine* machine)
{
    if (depth < MenuManager::getInstance()->getDepth())
        return;
    timer = static_cast<int>(timer - machine->getTimeStamp());
    switch (state) {
    case 2:
        if (timer < 0) {
            state = 3;
            timer = 0;
            unknown8 = 0;
            StateMachine::getInstance()->popState();
        }
        break;
    case 3:
        break;
    case 1:
        if (timer < 0) {
            state = 2;
            timer = 0;
            unknown8 = 0;
        }
        break;
    default:
        if (static_cast<Menus::Confirm*>(MenuManager::getInstance()->getState("Minisave"))->Confirmed()) {
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            {
                SaveGame save;
                save.MiniSaveLoad();
                GS3DStuff::streamingInit();
            }
            state = 1;
            timer = 0;
            unknown8 = 0;
        } else {
            SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
            StateMachine::getInstance()->popState();
        }
        break;
    }
}

void GSMinisave::dtor(const StateMachine*)
{
    MenuManager::getInstance()->showTexts();
    CHudManager::s_hudManager->show();
    ScriptManager::getInstance()->resume();
}

void GSMinisave::ctor(const StateMachine*)
{
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::s_hudManager->hide();
    depth = MenuManager::getInstance()->getDepth();
    MenuManager::getInstance()->hideTexts();
    static_cast<Menus::Confirm*>(MenuManager::getInstance()->getState("Minisave"))->SetMessage(0x30a7);
    MenuManager::getInstance()->push("Minisave", false);
}
