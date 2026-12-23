// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuFX.cpp and MenuState.h. See src/game/world/WCH-LICENSE.txt.
// The weak MenuFX::State::Update(int) default (MenuState.cpp); the menu-stack
// forwarders and the sprite mouse-event callback moved to the menufx.cpp TU unit.

namespace gameswf {
class character;
}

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
};

void __attribute__((weak)) MenuFX::State::Update(int) { Update(); }
