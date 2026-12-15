// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp:37. See src/game/world/WCH-LICENSE.txt.

namespace RenderFX {
class Event;
}

class MenuWidget;

// Miami MenuState primary vtable order; Notify is slot 15 (+60). Slots 9 and
// 10 are unidentified Miami additions.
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
    virtual void OnEvent(RenderFX::Event& event);
    virtual void OnFSCommand(const char* command, const char* args);
    virtual bool CanHandleEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class MenuWidget {
public:
    void SetListener(MenuState* state);

private:
    void* vtable;       // +0
    void* character;    // +4
    void* renderFX;     // +8
    MenuState* listener;  // +12
};

void MenuWidget::SetListener(MenuState* state)
{
    if (listener && listener != state)
        listener->Notify(this, 0);
    listener = state;
}
