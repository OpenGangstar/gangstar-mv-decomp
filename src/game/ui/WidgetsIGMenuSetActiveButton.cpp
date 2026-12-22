// Widgets::IGMenu::SetActiveButton. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp:574
// (see src/game/rendering/WCH-LICENSE.txt). Built with -fstack-protector.
// Miami keeps the frame labels as file-local arrays, one .rodata section each.

extern "C" int sprintf(char* buffer, const char* format, ...);

class RenderFX {
public:
    void SetFocus(const char* path, int controller);
    void GotoFrame(const char* path, const char* frame, bool play);
};

class MenuState;

namespace gameswf {
struct character;
}

class MenuWidget {
public:
    virtual ~MenuWidget();

protected:
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    MenuState* listener;            // +12
    bool visible;                   // +16
    bool enabled;                   // +17
};

namespace Widgets {

static const char buttonPathFormat[] = "widgetIGMenu.groupBoutons.btnMenu%d";
static const char disabledAnimation[] = "disabled";
static const char activateAnimation[] = "activated";
static const char selectedAnimation[] = "selected";

class IGMenu : public MenuWidget {
public:
    enum eButton { Invalid = -1, First, Second, Third, Fourth, Fifth, ButtonForceWidth = 0x7fffffff };

    virtual ~IGMenu();
    void SetActiveButton(eButton button, bool refresh);

private:
    struct ButtonInfo {
        int textId;
        bool enabled;
    };

    ButtonInfo buttons[5];  // +20
    int backButtonText;     // +60
    int unknown64;          // +64
    eButton activeButton;   // +68
};

void IGMenu::SetActiveButton(eButton button, bool refresh)
{
    char name[128];
    if (!refresh && activeButton == button)
        return;
    if (activeButton < 5) {
        sprintf(name, buttonPathFormat, activeButton);
        renderFX->GotoFrame(name, buttons[activeButton].enabled ? activateAnimation : disabledAnimation, false);
    }
    activeButton = button;
    if (button <= Fifth) {
        sprintf(name, buttonPathFormat, button);
        renderFX->SetFocus(name, 0);
        renderFX->GotoFrame(name, selectedAnimation, false);
    }
}

}  // namespace Widgets
