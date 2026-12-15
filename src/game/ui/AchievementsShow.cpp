// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (Widgets::Achievements::Show).
// See src/game/world/WCH-LICENSE.txt.

namespace gameswf {
class character;
}


class RenderFX {
public:
    class Event;
    void GotoFrame(gameswf::character* character, int frame, bool play);
};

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
    RenderFX* renderFX;             // +8
    unsigned char unobserved12[8];
};

namespace Widgets {

class Achievements : public MenuWidget {
public:
    virtual void Show();

private:
    int unknown20;                  // +20
    unsigned char unobserved24[16];
    gameswf::character* animation;  // +40
    unsigned char unobserved44[96];
    int unknown140;                 // +140
};

}  // namespace Widgets

void Widgets::Achievements::Show()
{
    MenuWidget::Show();
    unknown20 = unknown140;
    UpdateLocalization();
    unknown20 = unknown140 ? (unknown20 + 1) % (unknown140 + 2) : 0;
    renderFX->GotoFrame(animation, 0, true);
}
