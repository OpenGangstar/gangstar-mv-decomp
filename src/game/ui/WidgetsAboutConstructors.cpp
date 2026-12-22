// Widgets::About constructors. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp:1470
// (see src/game/rendering/WCH-LICENSE.txt). Built with -fstack-protector.
// Miami adds a second 12-entry array (cleared with the credit lookups) and
// a field at +144; their meaning is not known yet.

extern "C" int sprintf(char* buffer, const char* format, ...);

namespace gameswf {
struct character;
}

class RenderFX {
public:
    gameswf::character* Find(const char* path);
};

class MenuState;

class MenuWidget {
public:
    MenuWidget(const char* name);
    virtual ~MenuWidget();

protected:
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    MenuState* listener;            // +12
    bool visible;                   // +16
    bool enabled;                   // +17
};

namespace Widgets {

static const char aboutWidgetName[] = "widgetAbout";
static const char aboutCreditFormat[] = "txtAbout%d";

class About : public MenuWidget {
public:
    About();
    virtual void Show();
    virtual ~About();

private:
    int page;                             // +20
    int unknown24;                        // +24
    int unknown28;                        // +28
    int unknown32;                        // +32
    int unknown36;                        // +36
    int unknown40;                        // +40
    gameswf::character* animation;        // +44
    gameswf::character* credits[12];      // +48
    int creditStates[12];                 // +96
    int unknown144;                       // +144
};

About::About()
    : MenuWidget(aboutWidgetName), page(0), unknown24(-1), unknown28(0), unknown32(0), animation(0)
{
    char name[64];
    for (int index = 0; index < 12; ++index) {
        sprintf(name, aboutCreditFormat, index);
        credits[index] = renderFX->Find(name);
        creditStates[index] = 0;
    }
    unknown144 = 0;
}

}  // namespace Widgets
