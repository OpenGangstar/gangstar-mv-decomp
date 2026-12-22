// MenuManager::forceCloseTutorial. Reconstructed from Miami retail assembly:
// closes the tutorial menu without its hide animation.

class MenuState {
public:
    static bool s_isAnimatedHide;
};

class MenuManager {
public:
    void hideTutorial();
    void forceCloseTutorial();
};

void MenuManager::forceCloseTutorial()
{
    MenuState::s_isAnimatedHide = false;
    hideTutorial();
    MenuState::s_isAnimatedHide = true;
}
