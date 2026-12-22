// Widgets::IGMenu constructor. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Same five-button layout as West Coast Hustle.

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

class IGMenu : public MenuWidget {
public:
    IGMenu();
    virtual ~IGMenu();

private:
    struct ButtonInfo {
        int textId;
        bool enabled;
    };

    ButtonInfo buttons[5];  // 20
    int titleTextId;        // 60
    int backButtonTextId;   // 64
    int activeButton;       // 68
};

static const char widgetIGMenuName[] = "widgetIGMenu";

IGMenu::IGMenu()
    : MenuWidget(widgetIGMenuName), titleTextId(-1), backButtonTextId(-1), activeButton(5)
{
    for (int i = 0; i < 5; ++i) {
        buttons[i].textId = -1;
        buttons[i].enabled = true;
    }
}

}  // namespace Widgets
