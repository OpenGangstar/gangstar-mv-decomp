// Reconstructed from Miami retail assembly, WCH-style untyped widget calls.
// ServiceMissions::Show attaches the arrows widget (index 18), resets its page
// and notifies the listener (MenuState::Notify, vtable slot 15) of event 1.

class MenuState;

extern "C" void _ZN10MenuWidget11SetListenerEP9MenuState(void* widget, MenuState* listener);
extern "C" void _ZN7Widgets6Arrows16ResetCurrentPageEv(void* arrows);
extern "C" MenuState* _ZN10MenuWidget11GetListenerEv(void* widget);

class MenuWidget;

namespace RenderFX {
class Event;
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
    virtual void UpdateBackground();
    virtual void UpdateBackground(int elapsed);
    virtual void OnEvent(RenderFX::Event& event);
    virtual void OnFSCommand(const char* command, const char* args);
    virtual bool CanHandleEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    virtual bool Notify(const MenuWidget* widget, int event);  // slot 15
};

class MenuManager {
public:
    static MenuManager* getInstance();

    void* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    unsigned char unobservedPrefix[488];
    void** widgets;   // +488
    int widgetCount;  // +492
};

namespace Menus {
class ServiceMissions : public MenuState {
public:
    virtual void Show();
};
}  // namespace Menus

void Menus::ServiceMissions::Show()
{
    void* arrows = MenuManager::getInstance()->getWidgetByIndex(18);
    _ZN10MenuWidget11SetListenerEP9MenuState(arrows, this);
    _ZN7Widgets6Arrows16ResetCurrentPageEv(arrows);
    _ZN10MenuWidget11GetListenerEv(arrows)->Notify(static_cast<const MenuWidget*>(arrows), 1);
}
