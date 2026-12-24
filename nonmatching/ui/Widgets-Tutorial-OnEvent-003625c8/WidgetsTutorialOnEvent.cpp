// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp. WCH MIT notice retained in
// src/game/ui/WCH-LICENSE.txt.
// Miami gates scrolling on two widget fields and reads the world matrix by
// reference.

extern "C" {
int sprintf(char* buffer, const char* format, ...);
char* strstr(const char* haystack, const char* needle);
int strcmp(const char* left, const char* right);
}

namespace gameswf {
class tu_string {
public:
    const char* c_str() const
    {
        return m_heap.m_all_ones == -1 ? m_heap.m_buffer : m_local.m_buffer;
    }

private:
    struct Local {
        signed char m_size;
        char m_buffer[19];
    };
    struct Heap {
        signed char m_all_ones;
        int m_size;
        int m_capacity;
        char* m_buffer;
        unsigned int m_flags;
    };
    union {
        Local m_local;
        Heap m_heap;
    };
};

struct point {
    point(float x = 0.0f, float y = 0.0f) : x(x), y(y) {}
    float x, y;
};

struct matrix {
    float m[2][3];
    void transform(point* result, const point& p) const
    {
        result->x = m[0][0] * p.x + m[0][1] * p.y + m[0][2];
        result->y = m[1][0] * p.x + m[1][1] * p.y + m[1][2];
    }
};

class character {
public:
    const matrix& get_world_matrix();

    unsigned char unknown0[68];
    tu_string m_name; // +0x44
    const tu_string& get_name() const { return m_name; }
};
}

class RenderFX {
public:
    struct Event {
        gameswf::character* character; // +0x0
        const char* characterName;     // +0x4
        int type;                      // +0x8
        gameswf::point position;       // +0xc
        unsigned char unknown20[16];
        bool consumed;                 // +0x24
    };

    void GotoFrame(const char* name, int frame, bool play);
    void SetVisible(const char* name, bool visible);
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void consumeCursor();
};

class MenuWidget;

class MenuWidgetListener {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void Notify(const MenuWidget* widget, int message); // +0x3c
};

class MenuWidget {
public:
    virtual ~MenuWidget();
    virtual void OnEvent(RenderFX::Event& event);

protected:
    gameswf::character* character; // +0x4
    RenderFX* renderFX;            // +0x8
    MenuWidgetListener* listener;  // +0xc
    unsigned char unknown16[4];
};

namespace Widgets {
class Tutorial : public MenuWidget {
public:
    virtual ~Tutorial();
    virtual void OnEvent(RenderFX::Event& event);

private:
    int grabOffset;      // +0x14
    int scrollPosition;  // +0x18
    int grabPosition;    // +0x1c
    int visibleHeight;   // +0x20
    bool cursorPressed;  // +0x24
    int contentHeight;   // +0x28
};
}

static const char tutorialPartFormat[] = "%s%s";
static const char widgetButtonPrefix[] = "btn";
static const char tutorialCloseButtonLabel[] = "btnClose";
static const char tutorialScrollButtonLabel[] = "btnScroll";
static const char tutorialScrollPart[] = ".group.btnScroll";
static const char tutorialArrowUpPart[] = ".group.arrowUp";
static const char tutorialArrowDownPart[] = ".group.arrowDown";

static inline const char* tutorialCharacterName(gameswf::character* character)
{
    return character->get_name().c_str();
}

void Widgets::Tutorial::OnEvent(RenderFX::Event& event)
{
    switch (event.type) {
    case 1:
        if (grabOffset != -1 && strstr(event.characterName, widgetButtonPrefix) == event.characterName) {
            grabOffset = -1;
            cursorPressed = false;
            MenuManager::getInstance()->consumeCursor();
        }
        event.consumed = true;
        break;
    case 4:
        cursorPressed = true;
        MenuManager::getInstance()->consumeCursor();
        event.consumed = true;
        break;
    case 5:
        if (contentHeight > visibleHeight && cursorPressed
            && strcmp(tutorialScrollButtonLabel, event.characterName) == 0) {
            const gameswf::matrix matrix = event.character->get_world_matrix();
            const float x = event.position.x;
            const float y = event.position.y;
            const gameswf::point input(x, y);
            gameswf::point point;
            matrix.transform(&point, input);

            if (grabOffset == -1) {
                grabOffset = static_cast<int>(point.y / 20.0f);
                grabPosition = scrollPosition;
            }
            scrollPosition = grabPosition + static_cast<int>(grabOffset + point.y / -20.0f) / 3;
            if (scrollPosition < 0)
                scrollPosition = 0;
            if (scrollPosition > 24)
                scrollPosition = 24;

            char name[64];
            sprintf(name, tutorialPartFormat, tutorialCharacterName(character), tutorialScrollPart);
            renderFX->GotoFrame(name, scrollPosition, false);
            sprintf(name, tutorialPartFormat, tutorialCharacterName(character), tutorialArrowUpPart);
            renderFX->SetVisible(name, scrollPosition > 0);
            sprintf(name, tutorialPartFormat, tutorialCharacterName(character), tutorialArrowDownPart);
            renderFX->SetVisible(name, scrollPosition < 24);
            MenuManager::getInstance()->consumeCursor();
        }
        event.consumed = true;
        break;
    case 6:
        if (strcmp(tutorialCloseButtonLabel, event.characterName) != 0) {
            grabOffset = -1;
            cursorPressed = false;
            MenuManager::getInstance()->consumeCursor();
            break;
        }
        if (listener)
            listener->Notify(this, 1);
        event.consumed = true;
        break;
    }
}
