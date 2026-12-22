// Widgets::Shop::UpdateLocalization. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp:1400
// (see src/game/rendering/WCH-LICENSE.txt). Built with -fstack-protector.
// The empty text is a plain literal that the linker merged into another string.

extern "C" int sprintf(char* buffer, const char* format, ...);

class StringManager {
public:
    const char* getString(int id) const;
    const char* formatAmount(int amount, bool currency, bool separators) const;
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
    void SetVisible(const char* path, bool visible);
    void SetEnabled(const char* path, bool enabled);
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

static const char shopButtonPath[] = "widgetShop.btnItem%d";
static const char shopNamePath[] = "widgetShop.btnItem%d.txtName";
static const char shopPricePath[] = "widgetShop.btnItem%d.txtPrice";
static const char shopAvailabilityPath[] = "widgetShop.btnItem%d.txtAvailability";

class Shop : public MenuWidget {
public:
    virtual ~Shop();
    virtual void UpdateLocalization();

private:
    struct Item {
        int textId;          // +0
        int value;           // +4
        unsigned int flags;  // +8: 1 enabled, 2 owned, 4 shown
    };

    Item items[4];            // +20
    int unknown68;            // +68
    int availabilityTextId;   // +72
};

void Shop::UpdateLocalization()
{
    char name[128];
    StringManager* strings = Application::GetInstance()->GetStringManager();
    for (int i = 0; i < 4; ++i) {
        Item& item = items[i];
        sprintf(name, shopButtonPath, i);
        renderFX->SetVisible(name, item.flags & 4);
        if (item.flags & 4) {
            sprintf(name, shopNamePath, i);
            renderFX->SetText(name, item.textId == -1 ? "" : strings->getString(item.textId), true);
            sprintf(name, shopPricePath, i);
            renderFX->SetText(name, strings->formatAmount(item.value, true, true), true);
            sprintf(name, shopButtonPath, i);
            renderFX->SetEnabled(name, item.flags & 1);
            sprintf(name, shopAvailabilityPath, i);
            renderFX->SetText(name, availabilityTextId == -1 || (item.flags & 2)
                ? "" : strings->getString(availabilityTextId), true);
        }
    }
}

}  // namespace Widgets
