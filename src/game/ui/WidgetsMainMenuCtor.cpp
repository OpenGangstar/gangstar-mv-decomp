// Widgets::MainMenu constructor. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami hides only the Twitter button.

namespace gameswf {

struct character {
    unsigned char unknown0[171];
    bool visible;  // 171
};

}  // namespace gameswf

class RenderFX {
public:
    gameswf::character* Find(const char* name);
    void SetVisible(const char* name, bool visible);
    void GotoFrame(gameswf::character* character, int frame, bool play);
};

class MenuState;

class MenuManager {
public:
    static MenuManager* getInstance();

    unsigned char unknown0[180];
    RenderFX* renderFX;  // 180
};

class MenuWidget {
public:
    MenuWidget(const char* name);
    virtual ~MenuWidget();

protected:
    gameswf::character* character;  // 4
    RenderFX* renderFX;             // 8
    MenuState* listener;            // 12
    bool visible;                   // 16
    bool enabled;                   // 17
};

namespace Widgets {

class MainMenu : public MenuWidget {
public:
    enum eButton { Button0, Button1, Button2, Button3, None };

    MainMenu();
    virtual ~MainMenu();

private:
    struct ButtonInfo {
        int textId;
        bool enabled;
    };

    ButtonInfo buttons[4];  // 20
    eButton pressedButton;  // 52
};

static const char widgetMainMenuName[] = "widgetMainMenu";
static const char widgetMainMenuTwitterName[] = "widgetMainMenu.btnTwitter";

MainMenu::MainMenu()
    : MenuWidget(widgetMainMenuName), pressedButton(None)
{
    for (int i = 0; i < 4; ++i) {
        buttons[i].textId = -1;
        buttons[i].enabled = true;
    }
    renderFX->SetVisible(widgetMainMenuTwitterName, false);
}

}  // namespace Widgets
