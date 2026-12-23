// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSUpsell.cpp:51. GSBlockingTutorial::update is in
// GSBlockingTutorial.cpp.
// See src/game/world/WCH-LICENSE.txt.



class StateMachine {
public:
    static StateMachine* getInstance();
    template <class T>
    T* switchState();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
};

// GSUpsell::update is defined in GSUpsell.cpp (its retail TU).
