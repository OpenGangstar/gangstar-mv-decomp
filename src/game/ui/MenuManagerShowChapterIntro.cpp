// MenuManager::showChapterIntro. Reconstructed from Miami retail assembly; no
// WCH counterpart. Passes the chapter numbers and two localized lines to the
// SWF "_root.showChapterIntro" callback, after switching to the chapter
// texture and setting bIsInCutScene.

namespace gameswf {

class as_value {
public:
    enum type { UNDEFINED = 0, NUMBER = 2 };

    as_value() : m_flags(0), m_type(UNDEFINED) {}
    as_value(int value)
    {
        m_type = NUMBER;
        m_flags = 0;
        const double number = value;
        __builtin_memcpy(m_number, &number, sizeof(number));
    }
    as_value(const char* text) : m_flags(0), m_type(UNDEFINED) { set_string(text); }
    ~as_value() { drop_refs(); }

    as_value& operator=(const as_value& other);
    void set_string(const char* text);
    void drop_refs();

private:
    unsigned char m_flags;  // +0
    unsigned char m_type;   // +1
    // The double sits at +4, so it is copied in rather than assigned.
    unsigned int m_number[2];  // +4
};

}  // namespace gameswf

extern bool bIsInCutScene;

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
    void InvokeASCallback(const char* target, const char* method, const gameswf::as_value* args, int argCount);
};

static const char chapterIntroTarget[] = "_root";
static const char chapterIntroMethod[] = "showChapterIntro";

class MenuManager {
public:
    void showChapterIntro(int chapter, int part, int count, int titleId, int subtitleId, int style);
    void swapTexture(bool restore);

private:
    unsigned char unobserved0[180];
    RenderFX* renderFX;  // +180
    unsigned char unobserved184[324];
    int chapter;            // +508
    int part;               // +512
    int chapterIntroState;  // +516
};

void MenuManager::showChapterIntro(int chapter, int part, int count, int titleId, int subtitleId, int style)
{
    gameswf::as_value args[6];
    args[0] = gameswf::as_value(chapter);
    args[1] = gameswf::as_value(part);
    args[2] = gameswf::as_value(count);
    args[3] = gameswf::as_value(Application::GetInstance()->GetStringManager()->getString(titleId));
    args[4] = gameswf::as_value(Application::GetInstance()->GetStringManager()->getString(subtitleId));
    args[5] = gameswf::as_value(style);
    this->chapter = chapter;
    this->part = part;
    bIsInCutScene = true;
    swapTexture(false);
    renderFX->InvokeASCallback(chapterIntroTarget, chapterIntroMethod, args, 6);
    chapterIntroState = 0;
}
