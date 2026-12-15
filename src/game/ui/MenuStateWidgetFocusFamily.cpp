// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp (GotFocus/LostFocus/GetWidget families, e.g.
// :863, :1062, :1306). See src/game/world/WCH-LICENSE.txt.
// Miami widget indices differ from WCH (e.g. ConfirmPayment 30 vs 28).
// InGameMenu::LostFocus overrides live in MenuInGameLostFocusFamily.cpp so
// their base call stays an external Thumb call.

class MenuState;

class MenuWidget {
public:
    void SetListener(MenuState* listener);
};

namespace Widgets {

class IGMenu : public MenuWidget {
public:
    enum eButton { Invalid = -1, First, Second, Third, Fourth, Fifth };
    void SetActiveButton(eButton button, bool refresh);
};

class Confirm : public MenuWidget {};

class ConfirmPayment : public Confirm {
public:
    void SetPrice(int amount);
};

}  // namespace Widgets

// Partial storage view shared with MenuFocusFamily.cpp.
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

// Direct-call ABI declarations only; the primary vtables establish these
// methods as virtual in retail.
class MenuState {
public:
    void GotFocus();
    void LostFocus();
};

namespace Menus {

class MainMenu : public MenuState {
public:
    void LostFocus();
};

class ServiceMissions : public MenuState {
public:
    void LostFocus();
};

class InGameMenu : public MenuState {
public:
    void LostFocus();
};

class Achievement : public MenuState {
public:
    void GotFocus();
    void LostFocus();
};

class BlockingTutorial : public MenuState {
public:
    void GotFocus();
    void LostFocus();
};

class Tutorial : public MenuState {
public:
    void GotFocus();
    void LostFocus();
};

class Infos : public InGameMenu {
public:
    void GotFocus();
};

class InfoStatistics : public Infos {
public:
    void GotFocus();
};

class Options : public InGameMenu {
public:
    void GotFocus();
};

class OptionControls : public Options {
public:
    void GotFocus();
};

class OptionVolumes : public Options {
public:
    void LostFocus();
};

class Dialog : public MenuState {};

class Confirm : public Dialog {
public:
    Widgets::Confirm* GetWidget();
};

class ConfirmPayment : public Confirm {
public:
    Widgets::ConfirmPayment* GetWidget();
    void SetPrice(int amount);
};

}  // namespace Menus

void Menus::MainMenu::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(0)->SetListener(0);
}

void Menus::ServiceMissions::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(18)->SetListener(0);
}

void Menus::InGameMenu::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(1)->SetListener(0);
}

void Menus::Achievement::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(10)->SetListener(0);
}

void Menus::BlockingTutorial::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(24)->SetListener(0);
}

void Menus::Tutorial::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(23)->SetListener(0);
}

// Retail calls Options::GotFocus here (same in WCH).
void Menus::OptionVolumes::LostFocus()
{
    Options::GotFocus();
    getWidgetByIndex(7)->SetListener(0);
}

void Menus::InfoStatistics::GotFocus()
{
    Infos::GotFocus();
    static_cast<Widgets::IGMenu*>(getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Second, true);
}

void Menus::OptionControls::GotFocus()
{
    Options::GotFocus();
    static_cast<Widgets::IGMenu*>(getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Second, true);
}

void Menus::Achievement::GotFocus()
{
    MenuState::GotFocus();
    getWidgetByIndex(10)->SetListener(this);
}

void Menus::BlockingTutorial::GotFocus()
{
    MenuState::GotFocus();
    getWidgetByIndex(24)->SetListener(this);
}

void Menus::Tutorial::GotFocus()
{
    MenuState::GotFocus();
    getWidgetByIndex(23)->SetListener(this);
}

Widgets::ConfirmPayment* Menus::ConfirmPayment::GetWidget()
{
    return static_cast<Widgets::ConfirmPayment*>(getWidgetByIndex(30));
}

Widgets::Confirm* Menus::Confirm::GetWidget()
{
    return static_cast<Widgets::Confirm*>(getWidgetByIndex(21));
}

void Menus::ConfirmPayment::SetPrice(int amount)
{
    static_cast<Widgets::ConfirmPayment*>(getWidgetByIndex(30))->SetPrice(amount);
}
