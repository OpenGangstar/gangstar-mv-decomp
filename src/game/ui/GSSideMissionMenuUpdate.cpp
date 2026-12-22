// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSSideMissionMenu.cpp (GSSideMissionMenu::update). Its MIT
// notice is retained in WCH-LICENSE.txt. Miami plays sounds 96/93 through
// SoundManager::fireAndForget and pops the state before confirming the side
// mission, or stops it (with a reset) before popping.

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
    MenuState* getState(const char* name) const;
};

namespace Menus {
class Confirm {
public:
    bool Confirmed() const;
};
}

class SideMissionManager {
public:
    static void confirm();
    static void stop(bool reset);
};

class GSSideMissionMenu {
public:
    virtual ~GSSideMissionMenu();
    void update(StateMachine* machine);

private:
    int state;
    int fadeDuration;
    int timer;
    int menuDepth;
};

static const char sideMissionConfirmName[] = "Confirm";

void GSSideMissionMenu::update(StateMachine*)
{
    if (menuDepth < MenuManager::getInstance()->getDepth())
        return;
    bool confirmed = reinterpret_cast<Menus::Confirm*>(MenuManager::getInstance()->getState(sideMissionConfirmName))->Confirmed();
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
