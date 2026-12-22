// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (Widgets::IGMenu::UpdateLocalization). Its MIT
// notice is retained in WCH-LICENSE.txt. Miami field offsets: buttons at +20
// (stride 8), title id at +60, back id at +64.

extern "C" int sprintf(char*, const char*, ...);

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
    StringManager* stringManager;
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void setMenuFXText(const char* path, const char* text, bool update, bool option);
    void clearFocus();
};

namespace gameswf {
class character;
}

class RenderFX {
public:
    struct Event;
};

class MenuState;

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
    gameswf::character* character;
    RenderFX* renderFX;
    MenuState* listener;

private:
    bool visible;
    bool enabled;
};

namespace Widgets {

class IGMenu : public MenuWidget {
public:
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

private:
    struct Button {
        int textId;
        int action;
    };

    Button buttons[5];
    int titleTextId;
    int backButtonTextId;
};

}

static const char igMenuTitleText[] = "widgetIGMenu.txtTitle.text";
static const char igMenuButtonTextFormat[] = "widgetIGMenu.groupBoutons.btnMenu%d.text";
static const char igMenuBackText[] = "widgetIGMenu.btnBack.text";
static const char igMenuEmptyText[] = "";

void Widgets::IGMenu::UpdateLocalization()
{
    char name[128];
    MenuWidget::UpdateLocalization();
    MenuManager* manager = MenuManager::getInstance();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    const char* title = titleTextId == -1 ? igMenuEmptyText : strings->getString(titleTextId);
    manager->setMenuFXText(igMenuTitleText, title, true, false);

    for (int i = 0; i < 5; ++i) {
        if (buttons[i].textId != -1) {
            sprintf(name, igMenuButtonTextFormat, i);
            const char* text = strings->getString(buttons[i].textId);
            manager->setMenuFXText(name, text, true, false);
        }
    }
    const char* backText = strings->getString(backButtonTextId);
    manager->setMenuFXText(igMenuBackText, backText, true, false);
    manager->clearFocus();
}
