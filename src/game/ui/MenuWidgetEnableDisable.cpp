// Adapted from OpenGangstar/gangstar-wch-decomp, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp.
// WCH original contributions are under the MIT terms in ../rendering/WCH-LICENSE.txt.
// Miami MenuWidget::Enable/Disable toggle every "btn" character of the widget.

namespace gameswf {
class character {
    unsigned char unobserved0[171];

public:
    bool visible;  // +171
};

template <class T>
struct array {
    T* elements;
    int size;
    int capacity;

    int Size() const { return size; }
    const T& operator[](int index) const { return elements[index]; }
};
}  // namespace gameswf

class RenderFX {
public:
    struct Event;
    const gameswf::array<gameswf::character*>& FindCharacters(gameswf::character* parent, const char* name, int flags);
    void SetEnabled(gameswf::character* character, bool enabled);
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

void MenuWidget::Disable()
{
    const gameswf::array<gameswf::character*>& buttons = renderFX->FindCharacters(character, "btn", 2);
    for (int i = 0; i < buttons.Size(); ++i) {
        if (buttons[i]->visible)
            renderFX->SetEnabled(buttons[i], false);
    }
    enabled = false;
}

void MenuWidget::Enable()
{
    const gameswf::array<gameswf::character*>& buttons = renderFX->FindCharacters(character, "btn", 1);
    for (int i = 0; i < buttons.Size(); ++i)
        renderFX->SetEnabled(buttons[i], true);
    enabled = true;
}
