// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp:146, :506, :1020 and WidgetDialog.h.
// See src/game/world/WCH-LICENSE.txt.

namespace gameswf {
class character;
}

namespace RenderFX {
class Event;
}

class MenuState;

// Isolated MenuWidget prefix and primary virtual order (no virtual destructor).
class MenuWidget {
public:
    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();  // +24

protected:
    gameswf::character* character;  // +4
    void* renderFX;                 // +8
    MenuState* listener;            // +12

private:
    bool visible;  // +16
    bool enabled;  // +17
};

namespace Widgets {

class Dialog : public MenuWidget {
public:
    virtual void Show();

private:
    int messageId;      // +20
    int pressedButton;  // +24
};

class IGMenu : public MenuWidget {
public:
    virtual void Show();
    void ShowButtons();
};

class Controls : public MenuWidget {
public:
    virtual void Show();
};

}  // namespace Widgets

void Widgets::Dialog::Show()
{
    MenuWidget::Show();
    pressedButton = -1;
}

void Widgets::IGMenu::Show()
{
    MenuWidget::Show();
    ShowButtons();
}

void Widgets::Controls::Show()
{
    MenuWidget::Show();
    UpdateLocalization();
}
