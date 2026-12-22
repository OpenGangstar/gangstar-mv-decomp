// Widgets::Language::UpdateLocalization. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp:1009
// (see src/game/rendering/WCH-LICENSE.txt). Miami uses its own text ids and a
// file-local language table, and re-selects the third in-game menu button.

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
class MenuWidget;

class MenuManager {
public:
    static MenuManager* getInstance();

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    unsigned char unobservedPrefix[488];
    MenuWidget** widgets;  // +488
    int widgetCount;       // +492
};

static inline MenuWidget* getWidgetByIndex(int index)
{
    return MenuManager::getInstance()->getWidgetByIndex(index);
}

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

namespace Widgets {

static const char languageTitlePath[] = "widgetLanguage.txtTitle";
static const char languageValuePath[] = "widgetLanguage.txtValue";
static const char languageOkPath[] = "widgetLanguage.btnOk.text";
static const int s_languageIds[8] = {
    0x1006, 0x1007, 0x1008, 0x1009, 0x100a, 0x100b, 0x100c, 0x100d,
};

enum {
    TEXT_LANGUAGE = 0x1005,
    TEXT_OK = 0x1030,
};

enum { WIDGET_IGMENU = 1 };

class IGMenu : public MenuWidget {
public:
    enum eButton { Invalid = -1, First, Second, Third, Fourth, Fifth, ButtonForceWidth = 0x7fffffff };

    void SetActiveButton(eButton button, bool refresh);
};

class Language : public MenuWidget {
public:
    virtual ~Language();
    virtual void UpdateLocalization();

private:
    int selection;  // +20
};

void Language::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->SetText(languageTitlePath, strings->getString(TEXT_LANGUAGE), true);
    renderFX->SetText(languageValuePath, strings->getString(s_languageIds[selection]), true);
    renderFX->SetText(languageOkPath, strings->getString(TEXT_OK), true);
    static_cast<IGMenu*>(getWidgetByIndex(WIDGET_IGMENU))->SetActiveButton(IGMenu::Third, true);
}

}  // namespace Widgets
