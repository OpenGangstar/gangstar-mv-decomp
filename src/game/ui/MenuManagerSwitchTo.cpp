// MenuManager::switchTo. Reconstructed from Miami retail assembly; MenuFX
// and MenuState shapes follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.h
// (see src/game/rendering/WCH-LICENSE.txt).

extern "C" int strcmp(const char* left, const char* right);

namespace glitch {
namespace core {
template <typename T>
class vector3d;
}
}  // namespace glitch

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

namespace gameswf {
class player_context;
}

class MenuWidget;

namespace Widgets {
class Arrows {
public:
    void ResetCurrentPage();
};
}  // namespace Widgets

class RenderFX {
public:
    struct Event;
    struct Cursor;

    virtual ~RenderFX();
    virtual bool Load(const char* file, gameswf::player_context* context);
    virtual void Unload();
    virtual void Update(int elapsed, bool force);
    virtual void UpdateCursor(Cursor& cursor, int elapsed);
};

class MenuFX : public RenderFX {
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
        virtual void UpdateBackground();
        virtual void UpdateBackground(int elapsed);
        virtual void OnEvent(Event& event);
        virtual void OnFSCommand(const char* command, const char* args);
        virtual bool CanHandleEvent(Event& event);
    };

    virtual void OnEvent(Event& event);
    virtual void OnFSCommand(const char* command, const char* args);
    virtual bool CanHandleEvent(Event& event);
    virtual void SetFocusDefault();
    virtual void PushMenu(const char* name);
    virtual void SwitchMenu(const char* name);
    virtual void PopMenu();

    State* GetCurrentState();
};

class MenuState : public MenuFX::State {
public:
    virtual void UpdateLocalization();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
    void switchTo(const char* name, bool silent);

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    unsigned char unobserved0[68];
    int mapDepth;              // +68
    unsigned char unobserved72[108];
    MenuFX* menuFX;            // +180
    int unknown184;            // +184
    bool unknown188;           // +188
    unsigned char unobserved189[299];
    MenuWidget** widgets;      // +488
    int widgetCount;           // +492
};

enum {
    SOUND_MENU_SWITCH = 97,
    WIDGET_ARROWS = 18,
};

void MenuManager::switchTo(const char* name, bool silent)
{
    if (getDepth() <= 0 && !silent)
        SoundManager::getInstance()->fireAndForget(SOUND_MENU_SWITCH, 0, false, 0);
    Widgets::Arrows* arrows =
        reinterpret_cast<Widgets::Arrows*>(MenuManager::getInstance()->getWidgetByIndex(WIDGET_ARROWS));
    if (arrows)
        arrows->ResetCurrentPage();
    menuFX->SwitchMenu(name);
    unknown188 = false;
    unknown184 = 0;
    if (strcmp(name, "Map") == 0)
        mapDepth = getDepth();
    static_cast<MenuState*>(menuFX->GetCurrentState())->UpdateLocalization();
}
