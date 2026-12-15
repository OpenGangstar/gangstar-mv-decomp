// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp:650, :1316, :1341, :1347, :1429, :1441 and
// MenuDialogs.h.
// See src/game/world/WCH-LICENSE.txt.

// Partial event view: Menus::Map::OnEvent sets the byte at +36.
namespace RenderFX {
class Event {
public:
    unsigned char unobserved0[36];
    bool consumed;  // +36
};
}  // namespace RenderFX

class MenuState;

class MenuWidget {
public:
    void SetListener(MenuState* listener);
};

class StateMachine {
public:
    static StateMachine* getInstance();
    void popState();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
};

namespace Widgets {
class Dialog : public MenuWidget {
public:
    void SetMessage(int id);
};
}  // namespace Widgets

// Partial MenuFX::State/MenuState view. Retail Menus::Dialog::SetMessage loads
// GetWidget from vtable slot 17 (+68); WCH has it at slot 15. MenuFX dispatch
// reaches State::OnEvent/OnFSCommand/CanHandleEvent at +44/+48/+52 (WCH
// +36/+40/+44), so Miami's two unidentified virtuals precede OnEvent.
// Only selected storage is declared.
class MenuState {
public:
    virtual ~MenuState();
    virtual void Create();
    virtual void Show();
    virtual void Hide();
    virtual void GotFocus();
    virtual void LostFocus();
    virtual void Update();
    virtual void Update(int elapsed);
    virtual void UnknownSlot9();
    virtual void UnknownSlot10();
    virtual void OnEvent(RenderFX::Event& event);  // slot 11
    virtual void OnFSCommand(const char* command, const char* args);
    virtual bool CanHandleEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    virtual bool Notify(const MenuWidget* widget, int event);  // slot 15
    virtual bool IsModal() const;

private:
    unsigned char unobserved4[104];
    int depth;  // +108
};

namespace Menus {

class Dialog : public MenuState {
public:
    void SetMessage(int id);
    virtual void GotFocus();
    virtual void LostFocus();
    virtual Widgets::Dialog* GetWidget() = 0;  // slot 17
};

class Confirm : public Dialog {
public:
    virtual void GotFocus();

private:
    unsigned char unobserved112[4];
    bool confirmed;  // +116
};

class Map : public MenuState {
public:
    virtual void OnEvent(RenderFX::Event& event);

private:
    unsigned char unobserved112[4];
    int inputDelay;  // +116
};

class InGameCarRental : public MenuState {
public:
    virtual void Hide();
};

class InGameWeaponShop : public MenuState {
public:
    virtual void Hide();
};

}  // namespace Menus

void MenuState::Show()
{
    depth = MenuManager::getInstance()->getDepth();
}

void Menus::Dialog::SetMessage(int id)
{
    GetWidget()->SetMessage(id);
}

void Menus::Confirm::GotFocus()
{
    Dialog::GotFocus();
    confirmed = false;
}

void Menus::InGameCarRental::Hide()
{
    MenuState::Hide();
    StateMachine::getInstance()->popState();
}

void Menus::InGameWeaponShop::Hide()
{
    MenuState::Hide();
    StateMachine::getInstance()->popState();
}

void Menus::Dialog::LostFocus()
{
    MenuState::LostFocus();
    GetWidget()->SetListener(0);
}

void Menus::Map::OnEvent(RenderFX::Event& event)
{
    if (inputDelay > 0)
        event.consumed = true;
    else
        MenuState::OnEvent(event);
}
