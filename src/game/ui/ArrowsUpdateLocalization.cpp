// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp:1160-1169. MIT notice retained in
// src/game/rendering/WCH-LICENSE.txt. Storage projection follows
// src/game/ui/ArrowsSetPageCount.cpp.
//
// The two names are separate file-scope arrays, as in WCH. With
// -fdata-sections each array is its own input section, so the generic GOT
// profile can place each at its own non-adjacent retail .rodata address.

namespace gameswf { class character; }
class MenuState;

class RenderFX {
public:
    class Event;
    void FormatText(const char* name, const char* format, ...);
};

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
    gameswf::character* character;
    RenderFX* renderFX;
    MenuState* listener;

private:
    bool visible;
    bool enabled;
};

namespace Widgets {
class Arrows : public MenuWidget {
public:
    // Retail Arrows overrides; Show is the key function and lives elsewhere.
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

private:
    int pageCount;
    int currentPage;
};

static const char widgetArrowsText[] = "widgetArrows.text";
static const char widgetArrowsPageFormat[] = "%d/%d";

void Arrows::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    renderFX->FormatText(widgetArrowsText, widgetArrowsPageFormat, currentPage + 1, pageCount);
}
}
