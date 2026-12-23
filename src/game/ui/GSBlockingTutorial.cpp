// GSBlockingTutorial.cpp: Miami translation unit (retail file symbol index 1521).
// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSBlockingTutorial.cpp and src/game/core/StateBase.h. Its MIT
// notice is retained in src/game/world/WCH-LICENSE.txt.
// Miami locks the HUD, closes an open tutorial and starts the cutscene sound
// mode before pushing the blocking tutorial; dtor undoes it. ctor is the key
// function, so the GSBlockingTutorial vtable is emitted here. StateBase's
// virtuals are declared out of line, so its vtable is not.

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
    void beginCutscene();
    void endCutscene();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    bool hasTutorialActive() const;
    void closeTutorial();
    void popAll(bool animate);
    int getDepth() const;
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
    void lock();
    void unlock();
};

class GSBlockingTutorial : public StateBase {
public:
    GSBlockingTutorial();
    virtual ~GSBlockingTutorial();
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);

private:
    int menuDepth;   // +4
};

GSBlockingTutorial::GSBlockingTutorial() : menuDepth(0) {}

GSBlockingTutorial::~GSBlockingTutorial() {}

void GSBlockingTutorial::update(StateMachine*)
{
    if (menuDepth >= MenuManager::getInstance()->getDepth())
        StateMachine::getInstance()->popState();
}

void GSBlockingTutorial::dtor(const StateMachine*)
{
    SoundManager::getInstance()->endCutscene();
    MenuManager::getInstance()->showTexts();
    CHudManager::s_hudManager->unlock();
    ScriptManager::getInstance()->resume();
}

void GSBlockingTutorial::ctor(const StateMachine*)
{
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::s_hudManager->lock();
    if (MenuManager::getInstance()->hasTutorialActive())
        MenuManager::getInstance()->closeTutorial();
    SoundManager::getInstance()->beginCutscene();
    MenuManager::getInstance()->popAll(false);
    menuDepth = MenuManager::getInstance()->getDepth();
    MenuManager::getInstance()->hideTexts();
    MenuManager::getInstance()->push("BlockingTutorial", false);
}
