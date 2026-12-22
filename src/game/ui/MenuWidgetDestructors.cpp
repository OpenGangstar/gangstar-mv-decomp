// Reconstructed from Miami retail assembly.
//
// MenuWidget's destructor is not virtual (its vtable has no destructor
// slots); Widgets::IGMenu adds a virtual destructor after the inherited
// slots. Both are defined out of line, so retail keeps global D2/D1 copies
// and IGMenu's D0. Neither class has members with destructors.

namespace RenderFX {
struct Event;
}

class MenuWidget {
public:
    ~MenuWidget();

    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
};

MenuWidget::~MenuWidget()
{
}

namespace Widgets {

class IGMenu : public MenuWidget {
public:
    virtual void Show();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    virtual ~IGMenu();
};

IGMenu::~IGMenu()
{
}

}  // namespace Widgets
