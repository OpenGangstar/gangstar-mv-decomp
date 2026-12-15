// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp:729. See src/game/world/WCH-LICENSE.txt.
// Miami Achievements stores the reset value at +140 and the clip at +40.

namespace gameswf {
class character;
}

class RenderFX {
public:
    void GotoFrame(gameswf::character* character, int frame, bool play);
};

class MenuWidget {
protected:
    void* vtable;                   // +0
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    unsigned char unobserved12[8];
};

namespace Widgets {

class Achievements : public MenuWidget {
public:
    void Reset();

private:
    int unknown20;                  // +20
    unsigned char unobserved24[16];
    gameswf::character* animation;  // +40
    unsigned char unobserved44[96];
    int unknown140;                 // +140
};

}  // namespace Widgets

void Widgets::Achievements::Reset()
{
    unknown20 = unknown140;
    renderFX->GotoFrame(animation, 0, true);
}
