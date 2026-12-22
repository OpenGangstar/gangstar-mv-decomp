// Widgets::MapLegend constructor. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami's legend text ids are 0x1066, 0x1065, 0x105e and 0x1060-0x1064.

namespace gameswf {

struct character {
    unsigned char unknown0[171];
    bool visible;  // 171
};

}  // namespace gameswf

class RenderFX {
public:
    gameswf::character* Find(const char* name);
    void SetVisible(const char* name, bool visible);
    void GotoFrame(gameswf::character* character, int frame, bool play);
};

class MenuState;

class MenuManager {
public:
    static MenuManager* getInstance();

    unsigned char unknown0[180];
    RenderFX* renderFX;  // 180
};

class MenuWidget {
public:
    MenuWidget(const char* name);
    virtual ~MenuWidget();

protected:
    gameswf::character* character;  // 4
    RenderFX* renderFX;             // 8
    MenuState* listener;            // 12
    bool visible;                   // 16
    bool enabled;                   // 17
};

namespace Widgets {

class MapLegend : public MenuWidget {
public:
    MapLegend();
    virtual ~MapLegend();

private:
    int textIds[8];  // 20
    bool expanded;   // 52
};

static const char widgetMapLegendName[] = "widgetMapLegend";

MapLegend::MapLegend()
    : MenuWidget(widgetMapLegendName), expanded(false)
{
    textIds[0] = 0x1066;
    textIds[1] = 0x1065;
    textIds[2] = 0x105e;
    textIds[3] = 0x1060;
    textIds[4] = 0x1061;
    textIds[5] = 0x1064;
    textIds[6] = 0x1063;
    textIds[7] = 0x1062;
}

}  // namespace Widgets
