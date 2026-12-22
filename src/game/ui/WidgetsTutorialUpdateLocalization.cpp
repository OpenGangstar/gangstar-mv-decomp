// Widgets::Tutorial::UpdateLocalization. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp:2460
// (see src/game/rendering/WCH-LICENSE.txt). Built with -fstack-protector.
// Miami compares the measured text height (+40) with a per-widget limit
// (+32) instead of WCH's constant 75.

extern "C" int sprintf(char* buffer, const char* format, ...);

namespace gameswf {

void free_internal(void* buffer, unsigned int size);

class tu_string {
public:
    tu_string(const char* text);
    ~tu_string()
    {
        if (m_heap.m_all_ones == -1)
            free_internal(m_heap.m_buffer, m_heap.m_capacity);
    }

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

class as_value {
public:
    as_value() : m_type(0), m_flags(0) {}
    ~as_value() { drop_refs(); }
    double to_number() const;
    void drop_refs();

private:
    unsigned char m_type;
    unsigned char m_flags;
    int unknown4;
    int unknown8;
};

class character {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual bool get_member(const tu_string& name, as_value* value);  // +32

    const tu_string& get_name() const { return m_name; }

private:
    unsigned char unknown4[64];
    tu_string m_name;  // +68
};

}  // namespace gameswf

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

class MenuManager {
public:
    static MenuManager* getInstance();
    void getTutorialIds(int& title, int& body) const;
};

class RenderFX {
public:
    gameswf::character* Find(const char* path);
    void SetText(const char* path, const char* text, bool html);
    void SetText(gameswf::character* character, const char* text, bool html);
    void SetVisible(const char* path, bool visible);
    void GotoFrame(const char* path, int frame, bool play);
};

class MenuState;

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

static const char tutorialPartFormat[] = "%s%s";
static const char tutorialTitleSuffix[] = ".group.txtTitle";
static const char tutorialContentSuffix[] = ".group.btnScroll.txtContent";
static const char tutorialTextHeightName[] = "textHeight";
static const char tutorialScrollPart[] = ".group.btnScroll";
static const char tutorialArrowUpPart[] = ".group.arrowUp";
static const char tutorialArrowDownPart[] = ".group.arrowDown";

class Tutorial : public MenuWidget {
public:
    virtual ~Tutorial();
    virtual void UpdateLocalization();

private:
    unsigned char unknown20[12];
    int visibleHeight;  // +32
    int unknown36;      // +36
    int textHeight;     // +40
};

void Tutorial::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    int title;
    int body;
    MenuManager::getInstance()->getTutorialIds(title, body);
    char name[128];
    sprintf(name, tutorialPartFormat, character->get_name().c_str(), tutorialTitleSuffix);
    renderFX->SetText(name, strings->getString(title), true);
    sprintf(name, tutorialPartFormat, character->get_name().c_str(), tutorialContentSuffix);
    gameswf::character* content = renderFX->Find(name);
    renderFX->SetText(content, strings->getString(body), true);
    gameswf::as_value height;
    content->get_member(gameswf::tu_string(tutorialTextHeightName), &height);
    textHeight = static_cast<int>(height.to_number());
    sprintf(name, tutorialPartFormat, character->get_name().c_str(), tutorialScrollPart);
    renderFX->GotoFrame(name, 0, false);
    sprintf(name, tutorialPartFormat, character->get_name().c_str(), tutorialArrowUpPart);
    renderFX->SetVisible(name, false);
    sprintf(name, tutorialPartFormat, character->get_name().c_str(), tutorialArrowDownPart);
    renderFX->SetVisible(name, textHeight > visibleHeight);
}

}  // namespace Widgets
