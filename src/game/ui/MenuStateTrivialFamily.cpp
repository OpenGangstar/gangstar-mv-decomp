// Reconstructed from Miami retail assembly.
// Miami MenuFX::State primary vtable: slots 9/10 are UpdateBackground()
// and UpdateBackground(int) (MenuFX::State::UpdateBackground(int) dispatches
// to +36), shifting OnEvent to +44 relative to WCH.

namespace RenderFX {
class Event;
}

class MenuWidget;

class MenuState {
public:
    virtual ~MenuState();
    virtual void Create();
    virtual void Show();
    virtual void Hide();
    virtual void GotFocus();
    virtual void LostFocus();
    virtual void Update();                    // slot 7 (+28)
    virtual void Update(int elapsed);         // slot 8
    virtual void UpdateBackground();          // slot 9 (+36)
    virtual void UpdateBackground(int elapsed);
};


class MenuFX {
public:
    class State {
    public:
        virtual ~State();
        virtual void Create();
        virtual void Show();
        virtual void Hide();
        virtual void GotFocus();
        virtual void LostFocus();
        virtual void Update();
        virtual void Update(int elapsed);
        virtual void UpdateBackground();          // slot 9 (+36)
        virtual void UpdateBackground(int elapsed);
    };
};

namespace Menus {
class Map : public MenuState {
public:
    void DisableConfirmation();

private:
    unsigned char unobserved4[108];
    bool confirmationEnabled;  // +112
};
}  // namespace Menus

void MenuFX::State::UpdateBackground()
{
}

void MenuFX::State::UpdateBackground(int)
{
    UpdateBackground();
}

void MenuState::Update(int)
{
    Update();
}

void Menus::Map::DisableConfirmation()
{
    confirmationEnabled = false;
}
