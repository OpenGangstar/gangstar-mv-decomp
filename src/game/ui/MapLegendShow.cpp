// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (Widgets::MapLegend::Show). Its MIT notice is
// retained in WCH-LICENSE.txt. Miami sends both the legend character and the
// legend button to the "open" or "close" frame.

namespace gameswf {
class character;
}

class RenderFX {
public:
    void GotoFrame(gameswf::character* character, const char* frame, bool play);
    void GotoFrame(const char* path, const char* frame, bool play);
};

class MenuWidget {
public:
    virtual ~MenuWidget();
    virtual void Show();

protected:
    gameswf::character* character;
    RenderFX* renderFX;
    void* listener;
    bool visible;
    bool enabled;
};

namespace Widgets {
class MapLegend : public MenuWidget {
public:
    virtual ~MapLegend();
    virtual void Show();

private:
    unsigned char unknown12[52 - 18];
    bool expanded;
};
}

static const char legendCloseFrame[] = "close";
static const char legendOpenFrame[] = "open";
static const char legendButtonPath[] = "widgetMapLegend.btnLegend";

void Widgets::MapLegend::Show()
{
    MenuWidget::Show();
    renderFX->GotoFrame(character, expanded ? legendOpenFrame : legendCloseFrame, false);
    renderFX->GotoFrame(legendButtonPath, expanded ? legendOpenFrame : legendCloseFrame, false);
}
