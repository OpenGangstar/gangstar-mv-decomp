// Widgets::DemoBuy::UpdateLocalization. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp:1725
// (see src/game/rendering/WCH-LICENSE.txt). Text ids are from Miami retail assembly.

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

namespace Widgets {

static const char demoBuyConfirmText[] = "widgetBuy.btnBuy.text";
static const char demoBuyBackText[] = "widgetBuy.btnBack.text";
static const char demoBuyDescription0[] = "widgetBuy.groupTxt.txtBuy0";
static const char demoBuyDescription1[] = "widgetBuy.groupTxt.txtBuy1";

class DemoBuy : public MenuWidget {
public:
    virtual ~DemoBuy();
    virtual void UpdateLocalization();
};

void DemoBuy::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->SetText(demoBuyConfirmText, strings->getString(0x1089), true);
    renderFX->SetText(demoBuyBackText, strings->getString(0x102c), true);
    renderFX->SetText(demoBuyDescription0, strings->getString(0x108b), true);
    renderFX->SetText(demoBuyDescription1, strings->getString(0x108c), true);
}

}  // namespace Widgets
