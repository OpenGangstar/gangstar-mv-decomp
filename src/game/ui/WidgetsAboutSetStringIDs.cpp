// Reconstructed from Miami retail assembly.
// Widgets::About stores two string ids, resets its page and rewinds the clip.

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

class About : public MenuWidget {
public:
    void SetStringIDs(int titleId, int textId);

private:
    int page;                       // +20
    unsigned char unobserved24[12];
    int titleId;                    // +36
    int textId;                     // +40
    gameswf::character* animation;  // +44
};

}  // namespace Widgets

void Widgets::About::SetStringIDs(int title, int text)
{
    textId = text;
    titleId = title;
    page = 0;
    renderFX->GotoFrame(animation, 0, true);
}
