// Widgets::MapLegend::UpdateLocalization. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp:1618
// (see src/game/rendering/WCH-LICENSE.txt). Built with -fstack-protector.
// Miami's legend button text id is 0x105c.

extern "C" int sprintf(char* buffer, const char* format, ...);

class StringManager {
public:
    const char* getString(int id) const;
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

private:
    unsigned char unknownPrefix[0x179e0];
    StringManager* stringManager;  // +0x179e0
};

class RenderFX {
public:
    void SetText(const char* path, const char* text, bool html);
};

class MenuState;

namespace gameswf {
struct character;
}

class MenuWidget {
public:
    virtual ~MenuWidget();
    virtual void UpdateLocalization();

protected:
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    MenuState* listener;            // +12
    bool visible;                   // +16
    bool enabled;                   // +17
};

class MenuManager {
public:
    static MenuManager* getInstance();
};

namespace Widgets {

static const char mapLegendRowLabelFormat[] = "widgetMapLegend.group.txt%d";
static const char mapLegendButtonText[] = "widgetMapLegend.btnLegend.text";

enum { TEXT_LEGEND = 0x105c };

class MapLegend : public MenuWidget {
public:
    virtual ~MapLegend();
    virtual void UpdateLocalization();

private:
    int textIds[8];  // +20
};

void MapLegend::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    MenuManager::getInstance();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    for (int row = 0; row < 8; ++row) {
        if (textIds[row] != -1) {
            char name[128];
            sprintf(name, mapLegendRowLabelFormat, row);
            renderFX->SetText(name, strings->getString(textIds[row]), true);
        }
    }
    renderFX->SetText(mapLegendButtonText, strings->getString(TEXT_LEGEND), true);
}

}  // namespace Widgets
