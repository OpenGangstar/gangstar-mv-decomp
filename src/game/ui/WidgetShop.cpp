// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp. License in ../rendering/WCH-LICENSE.txt.
namespace Widgets {

// Partial storage view. Base-constructor stores establish pointer words
// at 0/4/8/12 and byte flags at 16/17. Native alignment places items at 20.
// Full inheritance, virtual slots and complete class size remain provisional.
class Shop {
    const void* vtable;
    void* character;
    void* renderFX;
    void* listener;
    bool visible;
    bool enabled;
    struct Item {
        int textId;
        int value;
        int flags;
    };
    Item items[4];
public:
    void Reset();
};

void Shop::Reset()
{
    for (int index = 0; index < 4; ++index) {
        items[index].flags = 0;
        items[index].value = 0;
        items[index].textId = -1;
    }
}

}
