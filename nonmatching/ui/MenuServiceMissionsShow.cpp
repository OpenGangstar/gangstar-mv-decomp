// Reconstructed from Miami retail assembly.
// ServiceMissions::Show attaches the arrows widget (index 18), resets its page
// and notifies the listener (MenuState::Notify, vtable slot 15) of event 1.

namespace RenderFX {
class Event;
}

class MenuWidget;
namespace Widgets {
class Arrows;
}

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
    virtual bool Notify(const MenuWidget* widget, int event);  // slot 15
};

class MenuWidget {
public:
    void SetListener(MenuState* listener);
    MenuState* GetListener();
};

namespace Widgets {
class Arrows : public MenuWidget {
public:
    void ResetCurrentPage();
};
}  // namespace Widgets

class MenuManager {
public:
    static MenuManager* getInstance();

    template <class T>
    T* getWidget(int index) const
    {
        T* widget = 0;
        if (index < widgetCount)
            widget = static_cast<T*>(widgets[index]);
        return widget;
    }

private:
    unsigned char unobservedPrefix[488];
    MenuWidget** widgets;  // +488
    int widgetCount;       // +492
};

namespace Menus {
class ServiceMissions : public MenuState {
public:
    virtual void Show();
};
}  // namespace Menus

void Menus::ServiceMissions::Show()
{
    Widgets::Arrows* arrows = MenuManager::getInstance()->getWidget<Widgets::Arrows>(18);
    arrows->SetListener(this);
    arrows->ResetCurrentPage();
    arrows->GetListener()->Notify(arrows, 1);
}
