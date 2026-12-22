// Widgets::Shop constructor.
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp; see src/game/rendering/WCH-LICENSE.txt.
// Field offsets and initial values are from Miami retail assembly.

class RenderFX;
class MenuState;

namespace gameswf {
struct character;
}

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

static const char widgetShopName[] = "widgetShop";

class Shop : public MenuWidget {
public:
    Shop();
    virtual ~Shop();

private:
    struct Item {
        Item() : id(-1), price(0), state(0) {}

        int id;
        int price;
        int state;
    };

    Item items[4];         // +20
    int selectedItem;      // +68
    int availabilityText;  // +72
};

Shop::Shop() : MenuWidget(widgetShopName), selectedItem(-1), availabilityText(0x1040)
{
}

}  // namespace Widgets
