// GSUpsell.cpp: one source for the retail translation unit GSUpsell.cpp
// (STT_FILE #1986), verified in miami_tu_v1. It merges the bodies of the former
// per-function units (the GSUpsell parts of GameMenuStateStructors.cpp and
// GSMenuDepthUpdates.cpp) and pool work (the ctor and dtor state hooks, from
// GSUpsellStates.cpp) on one class view. Functions appear in retail address order.
// The GSUpsell vtable is emitted here, as in retail; the StateBase virtual list
// follows the retail _ZTV8GSUpsell and its destructor is inline, so each GSUpsell
// destructor body keeps only the StateBase vtable store.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSUpsell.cpp and src/game/core/StateBase.h. MIT notice retained in
// src/game/rendering/WCH-LICENSE.txt. The "DemoBuy" menu name is a plain literal,
// as in WCH: retail pooled it into another TU's string data.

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

class GSMainMenu;

class StateMachine {
public:
    static StateMachine* getInstance();
    template <class T>
    T* switchState();
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
    void showTexts();
    void push(const char* name, bool animate);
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

class GSUpsell : public StateBase {
public:
    GSUpsell();
    virtual ~GSUpsell();
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);

private:
    int menuDepth;  // +4
};

GSUpsell::GSUpsell() {}

GSUpsell::~GSUpsell() {}

void GSUpsell::update(StateMachine*)
{
    if (menuDepth >= MenuManager::getInstance()->getDepth())
        StateMachine::getInstance()->switchState<GSMainMenu>();
}

void GSUpsell::dtor(const StateMachine*)
{
    TouchScreenBase::s_touchScreenBase->clear();
}

void GSUpsell::ctor(const StateMachine*)
{
    TouchScreenBase::s_touchScreenBase->clear();
    menuDepth = MenuManager::getInstance()->getDepth();
    MenuManager::getInstance()->showTexts();
    MenuManager::getInstance()->push("DemoBuy", true);
}
