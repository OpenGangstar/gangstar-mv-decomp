/* Adapted from OpenGangstar/gangstar-wch-decomp, src/game/ui/MenuState.cpp,
 * commit 69988911f45f44aa0abe5305ed57be7161e1d984.
 * Copyright (c) 2026 the Gangstar: West Coast Hustle decompilation contributors.
 * WCH MIT notice retained at src/game/rendering/WCH-LICENSE.txt.
 */

class MenuState {
public:
    int GetDepth() const;
};

class MenuWidget {};

// Partial storage view confirmed by MenuManager::setup and the focus routines.
class MenuManager {
public:
    static MenuManager* getInstance();
    MenuState* getState(const char* name) const;

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    unsigned char unobservedPrefix[488];
    MenuWidget** widgets;
    int widgetCount;
};

namespace Widgets {

class IGMenu : public MenuWidget {
public:
    enum eButton { Button0, Button1, Button2, Button3 };

    void SetButtonInfo(eButton button, int textId, bool enabled);
    void SetTitleText(int textId);
    void SetBackButtonText(int textId);
    void GoToFrame(const char* name);
};

class BlackBox : public MenuWidget {
public:
    enum eState { StateZero = 0 };

    void SetState(eState state);
};

}  // namespace Widgets

namespace Menus {

// The primary vtables establish these virtual methods. This study declares
// their direct-call ABI only. Base GotFocus receives the same object pointer.
class InGameMenu {
public:
    void GotFocus();
};

class Infos : public InGameMenu {
public:
    void GotFocus();
};

class Options : public InGameMenu {
public:
    void GotFocus();
};

class Services : public InGameMenu {
public:
    void GotFocus();
};

}  // namespace Menus

static const char mapName[] = "Map";
static const char fourButtonMenuFrame[] = "Show4";
static const char infosMenuFrame[] = "Show5";

namespace {

template <int first, int second, int third, int fourth, int title, bool showFifthSlot>
inline void configureFourButtonMenu(MenuManager* manager)
{
    Widgets::IGMenu* menu = static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1));
    menu->SetButtonInfo(Widgets::IGMenu::Button0, first, true);
    menu->SetButtonInfo(Widgets::IGMenu::Button1, second, true);
    menu->SetButtonInfo(Widgets::IGMenu::Button2, third, true);
    menu->SetButtonInfo(Widgets::IGMenu::Button3, fourth, true);
    menu->SetTitleText(title);
    menu->SetBackButtonText(4140);
    menu->GoToFrame(showFifthSlot ? infosMenuFrame : fourButtonMenuFrame);

    static_cast<Widgets::BlackBox*>(manager->getWidgetByIndex(29))
        ->SetState(Widgets::BlackBox::StateZero);
}

}  // namespace

void Menus::Infos::GotFocus()
{
    InGameMenu::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    manager->getState(mapName)->GetDepth();
    configureFourButtonMenu<4200, 4201, 4202, 4116, 4156, true>(manager);
}

void Menus::Options::GotFocus()
{
    InGameMenu::GotFocus();
    configureFourButtonMenu<4119, 4115, 4100, 4126, 4155, false>(MenuManager::getInstance());
}

void Menus::Services::GotFocus()
{
    InGameMenu::GotFocus();
    configureFourButtonMenu<4162, 4158, 4159, 4161, 4154, false>(MenuManager::getInstance());
}
