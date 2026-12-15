// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.h and MenuState.cpp. See src/game/world/WCH-LICENSE.txt.
// Default MenuFX::State/MenuState hooks. The inline header defaults are weak
// in retail; MenuState's out-of-line defaults are global. Only the depth
// field consumed here is laid out.

namespace RenderFX {
struct Event;
}

class MenuWidget;

class MenuFX {
public:
    class State {
    public:
        void Create();
        void Show();
        void Hide();
        void GotFocus();
        void LostFocus();
        void Update();
        void OnEvent(RenderFX::Event& event);
        void OnFSCommand(const char* command, const char* arguments);
        bool CanHandleEvent(RenderFX::Event& event);
    };
};

class MenuState : public MenuFX::State {
public:
    void Create();
    void LostFocus();
    bool Notify(const MenuWidget* widget, int event);
    bool IsModal() const;
    int GetDepth() const;

private:
    unsigned char unobserved0[108];
    int depth; // +108
};

namespace Menus {
class Confirm : public MenuState {
public:
    bool IsModal() const;
};
}

void __attribute__((weak)) MenuFX::State::Create() {}
void __attribute__((weak)) MenuFX::State::Show() {}
void __attribute__((weak)) MenuFX::State::Hide() {}
void __attribute__((weak)) MenuFX::State::GotFocus() {}
void __attribute__((weak)) MenuFX::State::LostFocus() {}
void __attribute__((weak)) MenuFX::State::Update() {}
void __attribute__((weak)) MenuFX::State::OnEvent(RenderFX::Event&) {}
void __attribute__((weak)) MenuFX::State::OnFSCommand(const char*, const char*) {}
bool __attribute__((weak)) MenuFX::State::CanHandleEvent(RenderFX::Event&) { return true; }
bool __attribute__((weak)) MenuState::IsModal() const { return false; }
bool __attribute__((weak)) Menus::Confirm::IsModal() const { return true; }

void MenuState::Create() {}
void MenuState::LostFocus() {}
bool MenuState::Notify(const MenuWidget*, int) { return false; }
int MenuState::GetDepth() const { return depth; }
