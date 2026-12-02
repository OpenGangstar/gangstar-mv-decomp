// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp. License in ../../src/game/rendering/WCH-LICENSE.txt.
// Candidate only. Not configured for match credit. The include-free
// declarations below model only the interfaces consumed by localization.
extern "C" int sprintf(char*, const char*, ...);

class StringManager {
public:
    const char* getString(int) const;
    const char* formatAmount(int, bool, bool) const;
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const
    {
        // Miami's inline accessor loads the pointer at Application+0x179e0.
        // This explicit recovered access avoids inventing a full class layout.
        return *reinterpret_cast<StringManager* const*>(
            reinterpret_cast<const char*>(this) + 0x179e0);
    }
};

class RenderFX {
public:
    void SetVisible(const char*, bool);
    void SetEnabled(const char*, bool);
    void SetText(const char*, const char*, bool);
};

namespace {
const char shopButtonPath[] __attribute__((section(".rodata.shop_button_path"))) =
    "widgetShop.btnItem%d";
const char shopNamePath[] __attribute__((section(".rodata.shop_name_path"))) =
    "widgetShop.btnItem%d.txtName";
const char shopPricePath[] __attribute__((section(".rodata.shop_price_path"))) =
    "widgetShop.btnItem%d.txtPrice";
const char shopAvailabilityPath[] __attribute__((section(".rodata.shop_availability_path"))) =
    "widgetShop.btnItem%d.txtAvailability";
const char shopEmptyText[] __attribute__((section(".rodata.shop_empty_text"))) = "";
}

namespace Widgets {

// Partial storage view. Base-constructor stores establish pointer words
// at 0/4/8/12 and byte flags at 16/17. Native alignment places items at 20.
// Full inheritance, virtual slots and complete class size remain provisional.
class Shop {
    const void* vtable;
    void* character;
    RenderFX* renderFX;
    void* listener;
    bool visible;
    bool enabled;
    struct Item {
        int textId;
        int value;
        int flags;
    };
    Item items[4];
    int selectedItem;
    int availabilityTextId;
public:
    void Reset();
    void UpdateLocalization();
};

void Shop::Reset()
{
    for (int index = 0; index < 4; ++index) {
        items[index].flags = 0;
        items[index].value = 0;
        items[index].textId = -1;
    }
}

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
            renderFX->SetText(name, item.textId == -1 ? shopEmptyText
                : strings->getString(item.textId), true);
            sprintf(name, shopPricePath, i);
            renderFX->SetText(name, strings->formatAmount(item.value, true, true), true);
            sprintf(name, shopButtonPath, i);
            renderFX->SetEnabled(name, item.flags & 1);
            sprintf(name, shopAvailabilityPath, i);
            renderFX->SetText(name, availabilityTextId == -1 || (item.flags & 2)
                ? shopEmptyText : strings->getString(availabilityTextId), true);
        }
    }
}

}
