// Menus::MainMenu::Update, reconstructed from Miami retail assembly.

namespace glitch {
namespace core {
template <class T>
class vector3d;
}
}  // namespace glitch

class StateMachine {
public:
    static StateMachine* getInstance();
    void popState();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
    void stopLowFpsMusic();
};

class MenuWidget;
class MenuState;

class MenuManager {
public:
    static MenuManager* getInstance();
    MenuState* getState(const char* name) const;

    MenuWidget* getWidget(int id) const
    {
        if (id < widgetCount)
            return widgets[id];
        return 0;
    }

private:
    unsigned char unobserved0[488];
    MenuWidget** widgets;  // +488
    int widgetCount;       // +492
};

class MenuState {
public:
    void Update(int elapsed);

protected:
    unsigned char unobserved0[112];
};

namespace Menus {

class Confirm : public MenuState {
public:
    bool Confirmed() const;
};

void loadProgress();

class MainMenu : public MenuState {
public:
    void Update(int elapsed);

private:
    bool unknown112;    // +112
    bool confirmPending;  // +113
};

void MainMenu::Update(int elapsed)
{
    MenuState::Update(elapsed);
    if (confirmPending) {
        confirmPending = false;
        if (static_cast<Confirm*>(MenuManager::getInstance()->getState("Confirm"))->Confirmed()) {
            unknown112 = false;
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            loadProgress();
            SoundManager::getInstance()->stopLowFpsMusic();
            StateMachine::getInstance()->popState();
        } else {
            SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
        }
    }
}

}  // namespace Menus
