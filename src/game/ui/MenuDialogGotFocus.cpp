// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp:1334. See src/game/world/WCH-LICENSE.txt.

namespace RenderFX {
class Event;
}

class MenuState;

class MenuWidget {
public:
    void SetListener(MenuState* listener);
};

namespace Widgets {
class Dialog : public MenuWidget {};
}

class MenuManager {
public:
    static MenuManager* getInstance();
    void clearFocus();
};

// Miami MenuState primary vtable order (slots 9/10 unidentified additions).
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
    virtual bool IsModal() const;
};

namespace Menus {
class Dialog : public MenuState {
public:
    virtual void GotFocus();
    virtual Widgets::Dialog* GetWidget() = 0;  // slot 17
};
}  // namespace Menus

void Menus::Dialog::GotFocus()
{
    MenuState::GotFocus();
    GetWidget()->SetListener(this);
    MenuManager::getInstance()->clearFocus();
}
