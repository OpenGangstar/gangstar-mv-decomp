// Widgets::BlackBox::SetState. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp.
// See src/game/rendering/WCH-LICENSE.txt.

namespace gameswf {
class character;
}

class RenderFX {
public:
    void PlayAnim(gameswf::character* character, const char* name, int flags);
};

class MenuWidget {
public:
    virtual bool AutoHide() const;
    bool IsVisible() const;

protected:
    gameswf::character* character;  // 4
    RenderFX* renderFX;             // 8
};

namespace Widgets {

class BlackBox : public MenuWidget {
public:
    enum eState { Thin, Wide };

    void SetState(eState next);

private:
    unsigned char unknown12[8];
    eState state;  // 20
};

static const char blackBoxThinAnimation[] = "thin";
static const char blackBoxWideAnimation[] = "wide";

void BlackBox::SetState(eState next)
{
    if (!IsVisible() || state == next)
        return;
    state = next;
    if (next != Wide)
        renderFX->PlayAnim(character, blackBoxThinAnimation, 0);
    else
        renderFX->PlayAnim(character, blackBoxWideAnimation, 0);
}

}  // namespace Widgets
