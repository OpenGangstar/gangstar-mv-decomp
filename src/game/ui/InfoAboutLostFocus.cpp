// Menus::InfoAbout::LostFocus, written from the Miami retail Thumb code.
// It hides the Korean rating chart and detaches the About arrows (widget 18)
// and the About text widget (14) from this state.

class MenuState;

class RenderFX {
public:
    void SetVisible(const char* path, bool visible);
};

class MenuWidget {
public:
    void SetListener(MenuState* listener);
};

class MenuManager {
public:
    static MenuManager* getInstance();
    RenderFX* getMenuFX();

    MenuWidget* getWidget(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    unsigned char unknown0[0x1e8];
    MenuWidget** widgets;
    int widgetCount;
};

class MenuState {
public:
    virtual ~MenuState();
};

namespace Menus {
class InfoAbout : public MenuState {
public:
    void LostFocus();
};
}

static const char koreanChartPath[] = "KoreanChart";

void Menus::InfoAbout::LostFocus()
{
    MenuManager::getInstance()->getMenuFX()->SetVisible(koreanChartPath, false);
    MenuManager::getInstance()->getWidget(18)->SetListener(0);
    MenuManager::getInstance()->getWidget(14)->SetListener(0);
}
