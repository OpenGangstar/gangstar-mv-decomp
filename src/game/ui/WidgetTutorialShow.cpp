// Adapted from OpenGangstar/gangstar-wch-decomp, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp.
// WCH original contributions are under the MIT terms in ../rendering/WCH-LICENSE.txt.
// Miami widget setters and Show overrides; clip names are the retail strings.
// OnEvent is declared ahead of Show so the widget vtables stay external.

namespace gameswf {
class character;
}

class RenderFX {
public:
    struct Event;
    void SetVisible(const char* characterName, bool visible);
    void SetText(const char* characterName, const char* text, bool option);
    void GotoFrame(const char* characterName, const char* label, bool play);
    void GotoFrame(const char* characterName, int frame, bool play);
    void PlayAnim(gameswf::character* character, const char* label, int option);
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
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    MenuState* listener;            // +12

private:
    bool visible;  // +16
    bool enabled;  // +17
};

namespace Widgets {

class Tutorial : public MenuWidget {
public:
    virtual void OnEvent(RenderFX::Event& event);
    virtual void Show();

private:
    unsigned char unobserved18[2];
    int step;          // +20
    int elapsed;       // +24
    int unknown28;     // +28
    unsigned char unobserved32[4];
    bool closing;      // +36
};

void Tutorial::Show()
{
    MenuWidget::Show();
    renderFX->PlayAnim(character, "show", 0);
    closing = false;
    step = -1;
    elapsed = 0;
    unknown28 = 0;
}

}  // namespace Widgets
