// Adapted from OpenGangstar/gangstar-wch-decomp, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp,
// src/game/ui/MenuState.h and src/game/rendering/RenderFX.h.
// WCH original contributions are under the MIT terms in ../rendering/WCH-LICENSE.txt.
// Miami Menus::InfoAchievements::OnFSCommand.
// One retail string per translation unit keeps the local read-only data
// identical to retail.

extern "C" int strcmp(const char* a, const char* b);
extern "C" char* strstr(const char* haystack, const char* needle);

namespace gameswf {
class character;
}

class RenderFX {
public:
    struct Event {
        int unknown0;
        const char* name;  // +4
        int type;          // +8
        unsigned char unobserved12[24];
        bool handled;      // +36
    };
};

class MenuWidget;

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
    virtual bool Notify(const MenuWidget* widget, int event);  // +60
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

protected:
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    MenuState* listener;            // +12

private:
    bool visible;  // +16
    bool enabled;  // +17
};

class MenuManager {
public:
    static MenuManager* getInstance();

    MenuWidget* getWidget(int id) const
    {
        if (id < widgetCount)
            return widgets[id];
        return 0;
    }

private:
    unsigned char unobserved0[488];
    MenuWidget** widgets;  // +488
    int widgetCount;       // +492
};

namespace Widgets {
class Achievements : public MenuWidget {
public:
    void Update(bool refresh);
};
}  // namespace Widgets

namespace Menus {

class InfoAchievements : public MenuState {
public:
    virtual void Update(int elapsed);
    virtual void OnFSCommand(const char* command, const char* args);

private:
    unsigned char unobserved4[109];
    bool refresh;  // +113
};

void InfoAchievements::OnFSCommand(const char* command, const char* args)
{
    if (strcmp(command, "UpdateAchievements") == 0) {
        Widgets::Achievements* widget = static_cast<Widgets::Achievements*>(MenuManager::getInstance()->getWidget(11));
        widget->Update(refresh);
        refresh = false;
    }
}

}  // namespace Menus
