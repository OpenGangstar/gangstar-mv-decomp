// Widgets::About::Show. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami also resets the scroll state: +36 = 0, +40 = 361 and the flag at +148.

namespace gameswf {
class character;
}

class RenderFX {
public:
    gameswf::character* Find(const char* name);
    void GotoFrame(gameswf::character* character, int frame, bool play);
};

class MenuWidget {
public:
    virtual bool AutoHide() const;
    virtual void Show();

protected:
    gameswf::character* character;  // 4
    RenderFX* renderFX;             // 8
    void* listener;                 // 12
    bool visible;                   // 16
    bool enabled;                   // 17
};

namespace Widgets {

class About : public MenuWidget {
public:
    virtual ~About();
    virtual void Show();

private:
    int page;                       // 20
    unsigned char unknown24[12];
    int scrollOffset;               // 36
    int scrollLimit;                // 40
    gameswf::character* animation;  // 44
    unsigned char unknown48[100];
    bool scrolling;                 // 148
};

static const char aboutAnimationName[] = "widgetAbout.anim";

void About::Show()
{
    MenuWidget::Show();
    page = 0;
    if (!animation)
        animation = renderFX->Find(aboutAnimationName);
    renderFX->GotoFrame(animation, 0, true);
    scrollOffset = 0;
    scrollLimit = 361;
    scrolling = false;
}

}  // namespace Widgets
