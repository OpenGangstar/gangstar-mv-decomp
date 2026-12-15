// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSBlockingTutorial.cpp:40 and GSUpsell.cpp:51.
// See src/game/world/WCH-LICENSE.txt.

class GSMainMenu;

class StateMachine {
public:
    static StateMachine* getInstance();
    void popState();
    template <class T>
    T* switchState();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
};

class GSBlockingTutorial {
public:
    void update(StateMachine*);

private:
    void* vtable;    // +0
    int menuDepth;   // +4
};

class GSUpsell {
public:
    void update(StateMachine*);

private:
    void* vtable;    // +0
    int menuDepth;   // +4
};

void GSBlockingTutorial::update(StateMachine*)
{
    if (menuDepth >= MenuManager::getInstance()->getDepth())
        StateMachine::getInstance()->popState();
}

void GSUpsell::update(StateMachine*)
{
    if (menuDepth >= MenuManager::getInstance()->getDepth())
        StateMachine::getInstance()->switchState<GSMainMenu>();
}
