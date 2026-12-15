// Reconstructed from Miami retail assembly.
// Miami MenuManager: menuFX +180, tutorial-active flag +476.

class MenuFX {
public:
    class State;
    State* GetCurrentState();
};

namespace RenderFX {
class Event;
}

class MenuWidget;

// Miami State vtable through UpdateLocalization (slot 14, +56).
class MenuFX::State {
public:
    virtual ~State();
    virtual void Create();
    virtual void Show();
    virtual void Hide();
    virtual void GotFocus();
    virtual void LostFocus();
    virtual void Update();
    virtual void Update(int elapsed);
    virtual void UpdateBackground();
    virtual void UpdateBackground(int elapsed);
    virtual void OnEvent(RenderFX::Event& event);
    virtual void OnFSCommand(const char* command, const char* args);
    virtual bool CanHandleEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
};

class MenuManager {
public:
    bool hasTutorialActive() const;
    void resetHasTutorialActive();
    void closeTutorial();
    void hideTutorial();
    void UpdateLocalisationInt();

private:
    unsigned char unobserved0[180];
    MenuFX* menuFX;  // +180
    unsigned char unobserved184[292];
    bool tutorialActive;  // +476
};

bool MenuManager::hasTutorialActive() const
{
    return tutorialActive;
}

void MenuManager::resetHasTutorialActive()
{
    tutorialActive = false;
}

void MenuManager::closeTutorial()
{
    tutorialActive = false;
    hideTutorial();
}

void MenuManager::UpdateLocalisationInt()
{
    menuFX->GetCurrentState()->UpdateLocalization();
}
