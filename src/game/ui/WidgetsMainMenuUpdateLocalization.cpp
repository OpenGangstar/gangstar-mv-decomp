// Widgets::MainMenu::UpdateLocalization. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp:655
// (see src/game/rendering/WCH-LICENSE.txt). Built with -fstack-protector.
// Miami has no Twitter button; its "more" text id is 0x1016.

extern "C" int sprintf(char* buffer, const char* format, ...);

class StringManager {
public:
    const char* getString(int id) const;
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

private:
    unsigned char unknownPrefix[0x179e0];
    StringManager* stringManager;  // +0x179e0
};

class RenderFX {
public:
    void SetText(const char* path, const char* text, bool html);
};

class MenuState;

namespace gameswf {
struct character;
}

class MenuWidget {
public:
    virtual ~MenuWidget();
    virtual void UpdateLocalization();

protected:
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    MenuState* listener;            // +12
    bool visible;                   // +16
    bool enabled;                   // +17
};

struct MenuButtonInfo {
    int textId;
    bool enabled;
};

namespace Widgets {

static const char mainMenuButtonTextFormat[] = "widgetMainMenu.btnMain%d.text";
static const char mainMenuMoreText[] = "widgetMainMenu.btnMore.text";

enum { TEXT_MORE = 0x1016 };

class MainMenu : public MenuWidget {
public:
    virtual ~MainMenu();
    virtual void UpdateLocalization();

private:
    MenuButtonInfo buttons[4];  // +20
    int pressedButton;          // +52
};

void MainMenu::UpdateLocalization()
{
    char name[64];
    StringManager* strings = Application::GetInstance()->GetStringManager();
    for (int i = 0; i < 4; ++i) {
        if (buttons[i].textId != -1) {
            sprintf(name, mainMenuButtonTextFormat, i);
            renderFX->SetText(name, strings->getString(buttons[i].textId), true);
        }
    }
    renderFX->SetText(mainMenuMoreText, strings->getString(TEXT_MORE), true);
}

}  // namespace Widgets
