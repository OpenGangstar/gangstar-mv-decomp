// Widgets::IGMenu::SetButtonInfo. Reconstructed from Miami retail assembly
// (built with -fstack-protector); class shape follows gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp
// (see src/game/rendering/WCH-LICENSE.txt).

extern "C" int sprintf(char* buffer, const char* format, ...);

class RenderFX {
public:
    void SetEnabled(const char* path, bool enabled);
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

class IGMenu : public MenuWidget {
public:
    enum eButton {
    };

    virtual ~IGMenu();
    void SetButtonInfo(eButton button, int textId, bool enabled);

private:
    struct ButtonInfo {
        int textId;
        bool enabled;
    };

    ButtonInfo buttons[5];  // +20
    int backButtonText;     // +60 (+64 read by Disable)
};

void IGMenu::SetButtonInfo(eButton button, int textId, bool enabled)
{
    buttons[button].textId = textId;
    buttons[button].enabled = enabled;
    char path[64];
    sprintf(path, buttonPathFormat, button);
    renderFX->SetEnabled(path, enabled);
}

}  // namespace Widgets
