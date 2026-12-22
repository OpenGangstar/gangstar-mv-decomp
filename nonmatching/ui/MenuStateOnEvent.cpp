// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp (MenuState::OnEvent). Its MIT notice is retained
// in WCH-LICENSE.txt. Miami offsets: menu RenderFX at state+4, widget ids at
// state+92/+96 and the manager widget table at +0x1e8/+0x1ec.

extern "C" char* strstr(const char*, const char*);

class RenderFX {
public:
    struct Event {
        int unknown0;
        const char* characterName;
        int type;
        unsigned char unknown0c[36 - 12];
        bool consumed;

        const char* GetCharacterPath();
    };

    void SetFocus(const char* path, int controller);
};

class MenuWidget {
public:
    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

    bool IsVisible() const;
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void consumeCursor();

    MenuWidget* getWidget(int id) const { return id >= 0 && id < widgetCount ? widgets[id] : 0; }

    unsigned char prefix[0x1e8];
    MenuWidget** widgets;
    int widgetCount;
};

class MenuState {
public:
    virtual ~MenuState();
    void OnEvent(RenderFX::Event& event);

private:
    RenderFX* menu;
    unsigned char unknown08[92 - 8];
    int* widgetIds;
    int widgetCount;
};

static const char widgetButtonPrefix[] = "btn";

void MenuState::OnEvent(RenderFX::Event& event)
{
    const int count = widgetCount;
    MenuManager* manager = MenuManager::getInstance();
    bool focusedButton = false;
    if (event.type == 8 && strstr(event.characterName, widgetButtonPrefix) == event.characterName) {
        menu->SetFocus(event.GetCharacterPath(), 0);
        focusedButton = true;
    }
    for (int index = 0; index < count && !event.consumed; ++index) {
        const int id = widgetIds[index];
        MenuWidget* widget;
        if (id < 0 || id >= manager->widgetCount)
            widget = 0;
        else
            widget = manager->widgets[id];
        if (widget->IsVisible())
            widget->OnEvent(event);
    }
    if (!event.consumed && !focusedButton)
        return;
    if (event.consumed) {
        manager->consumeCursor();
        return;
    }
    event.consumed = true;
    manager->consumeCursor();
}
