// MenuState::Hide. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami animates only when animations are enabled and s_isAnimatedHide is
// set, and walks 35 widget slots.

class MenuWidget {
public:
    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);  // 8

    bool IsVisible() const;
};

class MenuManager {
public:
    static MenuManager* getInstance();
    bool areAnimsEnabled() const;

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    unsigned char unknown0[488];
    MenuWidget** widgets;  // 488
    int widgetCount;       // 492
};

class MenuState {
public:
    virtual ~MenuState();
    void Hide();

    static bool s_isAnimatedHide;

private:
    unsigned char unknown4[104];
    int depth;  // 108
};

void MenuState::Hide()
{
    MenuManager* manager = MenuManager::getInstance();
    bool animate = manager->areAnimsEnabled() ? s_isAnimatedHide : false;
    if (depth == 1) {
        for (int index = 0; index < 35; ++index) {
            MenuWidget* widget = manager->getWidgetByIndex(index);
            if (widget && widget->IsVisible() && widget->AutoHide())
                widget->Hide(animate);
        }
    }
    depth = 0;
}
