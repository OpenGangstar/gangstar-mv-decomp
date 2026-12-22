// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (Widgets::Shop::SetItem). Its MIT notice is
// retained in WCH-LICENSE.txt. Miami stores three values per item and sends
// the item icon to the named frame.

extern "C" int sprintf(char* buffer, const char* format, ...);

class RenderFX {
public:
    void SetEnabled(const char* path, bool enabled);
    void SetVisible(const char* path, bool visible);
    void GotoFrame(const char* path, const char* frame, bool play);
};

class MenuWidget {
public:
    virtual ~MenuWidget();

protected:
    void* character;
    RenderFX* renderFX;
    void* listener;
    bool visible;
    bool enabled;
};

namespace Widgets {
class Shop : public MenuWidget {
public:
    void SetItem(int index, int textId, int price, const char* icon, int state);

private:
    struct Item {
        int textId;
        int price;
        int state;
    };

    Item items[4];
};
}

static const char shopItemIconFormat[] = "widgetShop.btnItem%d.icon";

void Widgets::Shop::SetItem(int index, int textId, int price, const char* icon, int state)
{
    if (static_cast<unsigned int>(index) < 4) {
        items[index].textId = textId;
        items[index].price = price;
        items[index].state = state;
        if (icon) {
            char name[64];
            sprintf(name, shopItemIconFormat, index);
            renderFX->GotoFrame(name, icon, false);
        }
    }
}
