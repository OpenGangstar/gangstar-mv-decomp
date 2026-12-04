// Adapted from OpenGangstar/gangstar-wch-decomp at
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuManager.cpp
// and src/game/hud/MenuManager.h. See src/game/rendering/WCH-LICENSE.txt.

extern "C" void* memset(void*, int, __SIZE_TYPE__);

class MenuFX;
class MenuWidget;

// Isolated view for constructor research. Member names at unresolved offsets
// describe their storage. Existing accessor declarations need ABI reconciliation
// before combining these translation units in a C++ library.
class MenuManager {
public:
    MenuManager();
    virtual ~MenuManager();

private:
    struct OwnedBuffer {
        OwnedBuffer();

        void* data;
        int unknown4;
        int unknown8;
    };

    struct Entry {
        Entry();

        float unknown0;
        float unknown4;
        float unknown8;
        int unknown12;
    };

    struct WidgetStorage {
        WidgetStorage();

        MenuWidget** elements;
        int size;
        int capacity;
    };

    int unknown4;
    int unknown8;
    int unknown12;
    int unknown16;
    int unknown20;
    int unknown24;
    unsigned char unknown28[12];
    float unknown40;
    int unknown44;
    int unknown48;
    int unknown52;
    int unknown56;
    int mapMode;
    float unknown64;
    int inGameMenu;
    int tutorialId;
    int tutorialTextId;
    int repairCost;
    OwnedBuffer buffer;
    Entry entries[4];
    int unknown160[4];
    int unknown176;
    MenuFX* menuFX;
    int unknown184;
    bool widgetVisibility;
    bool clearingFocus;
    int textIds[23];
    const char* texts[23];
    int unknown376[23];
    int unknown468;
    bool asianFont;
    bool animsEnabled;
    bool cheatsUnlocked;
    bool cheatsUnlockAllowed;
    bool unknown476;
    unsigned int consumedCursorCount;
    int unknown484;
    WidgetStorage widgets;
    bool unknown500;
    unsigned char unknown501[3];
    bool unknown504;
    int unknown508;
    unsigned char unknown512[8];
};

inline MenuManager::OwnedBuffer::OwnedBuffer()
    : data(0), unknown4(0), unknown8(0)
{
}

inline MenuManager::WidgetStorage::WidgetStorage()
    : elements(0), size(0), capacity(0)
{
}

inline MenuManager::Entry::Entry()
{
    unknown4 = 0.0f;
    unknown0 = 0.0f;
    unknown8 = 0.0f;
    unknown12 = 0;
}

MenuManager::MenuManager()
    : unknown4(0), unknown8(0), unknown12(0), unknown16(0), unknown20(0), unknown24(0),
      unknown40(5e-1f), unknown44(0), unknown48(0), unknown52(0), unknown56(0),
      mapMode(0), unknown64(1e-2f), inGameMenu(0), tutorialId(-1), tutorialTextId(-1),
      repairCost(0), unknown176(0), menuFX(0), unknown184(0), widgetVisibility(false),
      clearingFocus(false), unknown468(23), asianFont(false), animsEnabled(true),
      cheatsUnlocked(true), cheatsUnlockAllowed(true), unknown476(false),
      consumedCursorCount(0), unknown484(-1), unknown500(false), unknown504(false),
      unknown508(0)
{
    memset(unknown376, 0, sizeof(unknown376));
    memset(textIds, -2, sizeof(textIds));
    memset(texts, 0, sizeof(texts));
    memset(unknown160, -1, sizeof(unknown160));
}
