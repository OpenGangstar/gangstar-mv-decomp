// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (Widgets::MainMenu::SetButtonInfo). Its MIT
// notice is retained in WCH-LICENSE.txt.

extern "C" int sprintf(char* buffer, const char* format, ...);

class RenderFX {
public:
    void SetEnabled(const char* path, bool enabled);
    void SetVisible(const char* path, bool visible);
    void GotoFrame(const char* path, const char* frame, bool play);
};

class MenuWidget {
public:
    virtual ~MenuWidget();

protected:
    void* character;
    RenderFX* renderFX;
    void* listener;
    bool visible;
    bool enabled;
};

namespace Widgets {
class MainMenu : public MenuWidget {
public:
    enum eButton {
        ButtonNone = -1
    };

    void SetButtonInfo(eButton button, int id, bool enabled, bool show);

private:
    struct Button {
        int textId;
        bool enabled;
    };

    Button buttons[4];
    int pressedButton;
};
}

static const char mainMenuButtonFormat[] = "widgetMainMenu.btnMain%d";

void Widgets::MainMenu::SetButtonInfo(eButton button, int id, bool enabled, bool show)
{
    buttons[button].textId = id;
    buttons[button].enabled = enabled;
    char name[64];
    sprintf(name, mainMenuButtonFormat, button);
    renderFX->SetEnabled(name, enabled);
    renderFX->SetVisible(name, show);
}
