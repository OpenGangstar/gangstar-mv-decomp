// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuFX.cpp and MenuState.h. See src/game/world/WCH-LICENSE.txt.
// MenuFX menu-stack forwarders, the weak State::Update(int) default and the
// sprite mouse-event callback.

namespace gameswf {
class character;
}

bool CanHandleMouseEvent(gameswf::character* character);

class MenuFX {
public:
    class State {
    public:
        virtual ~State();
        virtual void Create();
        virtual void Show();
        virtual void Hide();
        virtual void GotFocus();
        virtual void LostFocus();
        virtual void Update();
        void Update(int elapsed);
    };

    void SetMenu(const char* name, bool push);
    void SwitchMenu(const char* name);
    void PushMenu(const char* name);
};

void __attribute__((weak)) MenuFX::State::Update(int) { Update(); }

bool sprite_can_handle_mouse_event_callback(gameswf::character* character)
{
    return CanHandleMouseEvent(character);
}

void MenuFX::SwitchMenu(const char* name) { SetMenu(name, false); }

void MenuFX::PushMenu(const char* name) { SetMenu(name, true); }
