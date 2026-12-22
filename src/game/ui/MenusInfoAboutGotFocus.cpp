// Menus::InfoAbout::GotFocus. Reconstructed from Miami retail assembly.
//
// Shows the Korean rating chart when the language is Korean (6), then resets
// the two-page arrows and listens to the arrows and widget 14.

class RenderFX {
public:
    void SetVisible(const char* name, bool visible);
};

class StringManager {
public:
    unsigned char unknown0[4];
    int language;  // 4
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

private:
    unsigned char unknown0[0x179e0];
    StringManager* stringManager;  // 0x179e0
};

class MenuState;

class MenuWidget {
public:
    void SetListener(MenuState* listener);
};

class MenuManager {
public:
    static MenuManager* getInstance();
    RenderFX* getMenuFX();

    MenuWidget* getWidgetByIndex(int index) const
    {
        return __builtin_expect(index < widgetCount, 1) ? widgets[index] : 0;
    }

private:
    unsigned char unknown0[488];
    MenuWidget** widgets;  // 488
    int widgetCount;       // 492
};

class MenuState {
public:
    virtual ~MenuState();
};

namespace Widgets {

class IGMenu : public MenuWidget {
public:
    enum eButton { Button0, Button1, Button2, Button3 };
    void SetActiveButton(eButton button, bool active);
};

class Arrows : public MenuWidget {
public:
    void ResetCurrentPage();
    void SetPageCount(int count, int page, bool enabled);
};

}  // namespace Widgets

namespace Menus {

class Infos : public MenuState {
public:
    void GotFocus();
};

class InfoAbout : public Infos {
public:
    void GotFocus();
};

void InfoAbout::GotFocus()
{
    Infos::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button3, true);
    if (__builtin_expect(Application::GetInstance()->GetStringManager()->language == 6, 0))
        manager->getMenuFX()->SetVisible("KoreanChart", true);
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->ResetCurrentPage();
    arrows->SetPageCount(2, 0, true);
    arrows->SetListener(this);
    MenuManager::getInstance()->getWidgetByIndex(14)->SetListener(this);
}

}  // namespace Menus
