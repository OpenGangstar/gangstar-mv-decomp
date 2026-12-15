// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp:1001. See src/game/world/WCH-LICENSE.txt.
// Miami Application keeps the StringManager pointer at +0x179e0.

struct StringManager {
    int unknown0;
    int language;  // +4
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

private:
    unsigned char unobserved0[0x179e0];
    StringManager* stringManager;  // +0x179e0
};

namespace RenderFX {
class Event;
}

class MenuWidget {
public:
    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();  // +24

private:
    unsigned char unobserved4[16];
};

namespace Widgets {
class Language : public MenuWidget {
public:
    virtual void Show();

private:
    int selection;  // +20
};
}  // namespace Widgets

void Widgets::Language::Show()
{
    MenuWidget::Show();
    selection = Application::GetInstance()->GetStringManager()->language;
    UpdateLocalization();
}
