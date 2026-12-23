// MenuManager.cpp translation unit (Miami file symbol #14740).
//
// Adapted from OpenGangstar/gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuManager.cpp,
// MyMenuFX.cpp, MenuState.h, src/game/hud/MenuManager.h and
// src/game/rendering/RenderFX.h. Their MIT notice is retained in
// ../rendering/WCH-LICENSE.txt. Functions without a WCH counterpart are
// reconstructed from Miami retail assembly.
// The cheat getters and pop are folded in from the legacy-b pool worker, isChapterTexture
// and formatMenuFXText from ui-2 and StrToLower from misc-2.
//
// Miami differences: 23 text slots (WCH 17), 35 widget slots, menu sounds
// through SoundManager::fireAndForget, menu file callbacks through
// glitch::io::IReadFile instead of stdio, and RenderFX text buffering in draw.
// Only the storage these functions touch is named; other members keep their
// offsets as padding.

typedef __builtin_va_list va_list;
#define va_start(list, last) __builtin_va_start(list, last)
#define va_end(list) __builtin_va_end(list)

extern "C" int strcmp(const char* left, const char* right);
extern "C" void* memset(void*, int, __SIZE_TYPE__);
extern "C" __SIZE_TYPE__ strlen(const char* text);
extern "C" char* strcat(char* destination, const char* source);
extern "C" const short* _tolower_tab_;

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int, void* where) { return where; }

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace glitch {
namespace core {
template<class T> class vector3d;
}

class IReferenceCounted {
public:
    bool drop() const;
};

namespace io {
// Partial read-file interface. Only Miami-observed vtable offsets are named.
class IReadFile : public IReferenceCounted {
public:
    virtual ~IReadFile();
    virtual void slot08();
    virtual int read(void* destination, unsigned int size); // +12
    virtual void slot10();
    virtual void slot14();
    virtual bool seek(long offset, bool relative); // +24
    virtual void slot1c();
    virtual long getSize() const; // +32
    virtual long getPos() const;  // +36
};

class CGlfReadFile {
public:
    explicit CGlfReadFile(const char* name);

    unsigned char unknown0[44];
};
} // namespace io
} // namespace glitch

namespace gameswf {
struct render_state;
struct fn_call;
class player_context;

void free_internal(void* buffer, unsigned int size);

class root {
public:
    void flush_buffered_text();
};

class tu_string {
public:
    tu_string(const char* text);
    ~tu_string()
    {
        if (m_heap.m_all_ones == -1)
            free_internal(m_heap.m_buffer, m_heap.m_capacity);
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
    double to_number() const;
    void drop_refs();

private:
    unsigned char m_flags; // +0
    unsigned char m_type;  // +1
    // The double sits at +4, so it is copied in rather than assigned.
    unsigned int m_number[2]; // +4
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
    virtual bool get_member(const tu_string& name, as_value* value); // +32
};

template<class T> class array {
public:
    void resize(int new_size)
    {
        int old_size = m_size;
        if (new_size < old_size) {
            for (int i = new_size; i < old_size; i++)
                (m_buffer + i)->~T();
        }
        for (int i = old_size; i < new_size; i++)
            new (m_buffer + i) T();
        m_size = new_size;
    }

    int size() const { return m_size; }
    T& operator[](int index) { return m_buffer[index]; }

    T* m_buffer;
    int m_size;
    int m_buffer_size;
};

enum orientation_mode {
    ORIENTATION_0 = 0
};
} // namespace gameswf

extern bool bIsInCutScene;

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class DayTime {
public:
    static DayTime s_dayTime;

private:
    unsigned char before28[28];

public:
    bool paused; // +28, name provisional
};

class DataStream {
public:
    char* ReadAndAllocateString();
    int ReadInt();
};

namespace Structs {
struct CarRental {
    char* name;    // +0x00
    int fields[3]; // +0x04

    // Retail keeps this header-inline reader as a WEAK copy here. Its only
    // caller, MenuManager::setup, is not matched, so `used` emits it and the
    // unit lists it in kept_weak.
    __attribute__((used)) void Read(DataStream& stream)
    {
        name = stream.ReadAndAllocateString();
        fields[0] = stream.ReadInt();
        fields[1] = stream.ReadInt();
        fields[2] = stream.ReadInt();
    }
};
} // namespace Structs

class StringManager {
public:
    const char* getString(int id) const;
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

struct ViewportRect {
    int left;
    int top;
    int right;
    int bottom;
};

struct RenderTarget {
    unsigned char unknown0[20];
    ViewportRect viewport;
};

class VideoDriver {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void beginScene2D();
    virtual void endScene2D();

    const ViewportRect& getViewPort() const { return targetsEnd[-1]->viewport; }

private:
    unsigned char unknownFields[204 - 4];
    RenderTarget** targetsEnd;
};

class Device {
public:
    VideoDriver* getVideoDriver() const { return driver; }

private:
    unsigned char unknown0[16];
    VideoDriver* driver;
};

class Application {
public:
    static Application* GetInstance();
    Device* GetDevice() const { return device; }
    StringManager* GetStringManager() const { return stringManager; }

private:
    unsigned char unknown0[0x179bc];
    Device* device; // +0x179bc
    unsigned char unknown179c0[0x179e0 - 0x179c0];
    StringManager* stringManager; // +0x179e0
};

class Map {
public:
    static Map* getInstance();
    void draw();
};

class MenuWidget {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void UpdateLocalization(); // +24
    bool IsVisible() const;
};

namespace Widgets {
class Arrows {
public:
    void ResetCurrentPage();
};

class Volumes {
public:
    static int s_playlist;
};
} // namespace Widgets

class RenderFX {
public:
    struct Event;
    struct Cursor;

    virtual ~RenderFX();
    virtual bool Load(const char* file, gameswf::player_context* context);
    virtual void Unload();
    virtual void Update(int elapsed, bool force);
    virtual void UpdateCursor(Cursor& cursor, int elapsed);

    gameswf::character* Find(const char* name);
    void SetFocus(gameswf::character* character, int controller);
    void SetVisible(const char* characterName, bool visible);
    void InvokeASCallback(const char* target, const char* method, const gameswf::as_value* args, int argCount);
    void SetTextBufferingEnabled(bool enabled);
    void SetOrientation(gameswf::orientation_mode mode);
    void SetViewport(int x, int y, int width, int height);
    void Render();
    void FormatText(gameswf::character* character, const char* format, ...);
    void FormatHTML(gameswf::character* character, const char* format, ...);
};

class MenuState;

class MenuFX : public RenderFX {
public:
    // Miami State vtable through UpdateLocalization (slot 14, +56).
    class State {
    public:
        virtual ~State();
        virtual void Create();
        virtual void Show();
        virtual void Hide();
        virtual void GotFocus();
        virtual void LostFocus();
        virtual void Update();
        virtual void Update(int elapsed);
        virtual void UpdateBackground();
        virtual void UpdateBackground(int elapsed);
        virtual void OnEvent(Event& event);
        virtual void OnFSCommand(const char* command, const char* args);
        virtual bool CanHandleEvent(Event& event);
        virtual void UpdateLocalization();

        const char* getName() const { return name; }

    private:
        MenuFX* menu;  // +4
        char name[64]; // +8
    };

    virtual void OnEvent(Event& event);
    virtual void OnFSCommand(const char* command, const char* args);
    virtual bool CanHandleEvent(Event& event);
    virtual void SetFocusDefault();
    virtual void PushMenu(const char* name);
    virtual void SwitchMenu(const char* name);
    virtual void PopMenu();

    MenuState* GetState(const char* name);
    MenuState* GetCurrentState();

    unsigned char unknown4[256];
    gameswf::array<State*> m_registeredStates; // +260
    unsigned char unknown272[8];
    int depth; // +280
};

class MenuState : public MenuFX::State {
public:
    static bool s_isAnimatedHide;

    int GetDepth() const;
};

class MyMenuFX : public MenuFX {
public:
    void ClearStates();
    void ClearFocus();
};

class MenuManager {
public:
    // Underlying range left at int width; Miami uses 23 slots.
    enum eText { TextFirst = 0, TextForceInt = 0x7fffffff };
    enum { TextCount = 23 };

    MenuManager();
    virtual ~MenuManager();

    static MenuManager* getInstance();
    static void resetSwipe();

    void resetWidgetVisibility();
    void setTutorialIds(int id, int textId);
    bool getTutorialIds(int& id, int& textId) const;
    void setRepairCost(int cost);
    int getRepairCost() const;
    bool areCheatsUnlocked() const;
    void allowCheatsUnlock(bool allow);
    bool isCheatsUnlockAllowed() const;
    int getPlaylist() const;
    bool isClearingFocus() const;
    MyMenuFX* getMenuFX();
    int getDepth() const;
    int isInGameMenu() const;
    int consumedCursors() const;
    void consumeCursor();
    int getCharAutoLineFeed();
    int getTextId(eText slot) const;
    const char* getText(eText slot) const;
    bool enableAsianFont(bool enabled);
    void enableAnims(bool enable);
    bool areAnimsEnabled() const;
    bool hasTutorialActive() const;
    void resetHasTutorialActive();
    void hideChapterIntro();
    void formatMenuFXText(const char* name, const char* format, ...);
    void formatMenuFXText(gameswf::character* character, const char* format, ...);
    void setMenuFXText(gameswf::character* character, const char* text, bool html, bool resize);
    void setMenuFXText(const char* name, const char* text, bool html, bool resize);
    int getTextWidth(eText text) const;
    void showTexts();
    void hideTexts();
    void hideDialogArrow();
    void showDialogArrow();
    bool setText(eText slot, int textId, int* arguments);
    bool setText(eText slot, const char* text, int* arguments);
    const char* GetCurrentStateName() const;
    void UpdateLocalisationInt();
    bool isCurrentState(const char* name) const;
    MenuState* getState(const char* name) const;
    void pop(bool silent);
    void popTo(const char* name, bool popTarget, bool silent);
    void hideTutorial();
    void closeTutorial();
    void forceCloseTutorial();
    void push(const char* name, bool keep);
    void showTutorial();
    void popAll(bool silent);
    void updateLocalization();
    void draw(const StateMachine* machine);
    void _drawMap() const;
    void switchTo(const char* name, bool silent);
    void clearFocus();
    void swapTexture(bool restore);
    void showChapterIntro(int chapter, int part, int count, int titleId, int subtitleId, int style);

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgets.size ? widgets.elements[index] : 0;
    }

    friend void chapterIntroEndCallback(const gameswf::fn_call&);

    static int s_currentSequenceId;
    static int s_swipeDistance;
    static int s_swipeDistanceY;
    static int s_swipeCycles;
    static int s_swipeLastPosition;
    static int s_swipeLastPositionY;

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
    int mapMode;         // +60
    float unknown64;
    int mapDepth;        // +68, menu depth of the "Map" state (0 outside it)
    int tutorialId;      // +72
    int tutorialTextId;  // +76
    int repairCost;      // +80
    OwnedBuffer buffer;  // +84
    Entry entries[4];    // +96
    int unknown160[4];
    int unknown176;
    MyMenuFX* menuFX;    // +180
    int transitionTimer; // +184
    bool transitionPending; // +188, cleared by resetWidgetVisibility
    bool clearingFocus;  // +189
    int textIds[TextCount];                    // +192
    const char* texts[TextCount];              // +284
    gameswf::character* textClips[TextCount];  // +376
    int transitionStep;  // +468
    bool asianFont;      // +472
    bool animsEnabled;   // +473
    bool cheatsUnlocked; // +474
    bool cheatsUnlockAllowed; // +475
    bool tutorialActive; // +476
    unsigned int consumedCursorCount; // +480
    int unknown484;
    WidgetStorage widgets; // +488
    bool unknown500;
    unsigned char unknown501[3];
    bool unknown504;
    int chapter;           // +508
    int part;              // +512
    int chapterIntroState; // +516
};


enum {
    SOUND_MENU_SWITCH = 97,
    WIDGET_ARROWS = 18,
};

// The unit is built with -fno-data-sections, because retail reaches the chapter texture
// statics and the formatMenuFXText buffer from one section anchor. Retail scatters these
// strings, so each names the section that -fdata-sections would give it.
static const char menuMapStateName[]
    __attribute__((section(".rodata._ZL16menuMapStateName"))) = "Map";
static const char chapterIntroTarget[]
    __attribute__((section(".rodata._ZL18chapterIntroTarget"))) = "_root";
static const char chapterIntroMethod[]
    __attribute__((section(".rodata._ZL18chapterIntroMethod"))) = "showChapterIntro";
static const char hideChapterIntroMethod[]
    __attribute__((section(".rodata._ZL22hideChapterIntroMethod"))) = "hideChapterIntro";
static const char menuFXSmallFontOpen[]
    __attribute__((section(".rodata._ZL19menuFXSmallFontOpen"))) = "<font size=\"90%%\">";
static const char menuFXSmallFontClose[]
    __attribute__((section(".rodata._ZL20menuFXSmallFontClose"))) = "</font>";
static const char dialogArrowName[]
    __attribute__((section(".rodata._ZL15dialogArrowName"))) = "dialogArrow";
static const char textsName[]
    __attribute__((section(".rodata._ZL9textsName"))) = "Texts";
static const char textWidthMember[]
    __attribute__((section(".rodata._ZL15textWidthMember"))) = "textWidth";
static const char menuManagerSourcePath[]
    __attribute__((section(".rodata._ZL21menuManagerSourcePath"))) = "..\\..\\..\\project_vs2008/..\\sources\\Game\\Menus\\MenuManager.cpp";
static const char tutorialStateName[]
    __attribute__((section(".rodata._ZL17tutorialStateName"))) = "Tutorial";

void MenuManager::resetSwipe()
{
    s_swipeDistance = -1;
    s_swipeDistanceY = -1;
    s_swipeCycles = -1;
    s_swipeLastPosition = -1;
    s_swipeLastPositionY = -1;
}

void MenuManager::resetWidgetVisibility() { transitionPending = false; }

void MyMenuFX::ClearStates()
{
    for (int index = 0; index < m_registeredStates.size(); ++index)
        delete m_registeredStates[index];
    m_registeredStates.resize(0);
}

void MenuManager::setTutorialIds(int id, int textId)
{
    tutorialId = id;
    tutorialTextId = textId;
}

bool MenuManager::getTutorialIds(int& id, int& textId) const
{
    id = tutorialId;
    textId = tutorialTextId;
    return id != -1 && textId != -1;
}

void MenuManager::setRepairCost(int cost)
{
    repairCost = cost;
}

int MenuManager::getRepairCost() const
{
    return repairCost;
}

bool MenuManager::areCheatsUnlocked() const
{
    return cheatsUnlocked && !StateMachine::s_isInMainMenu;
}

void MenuManager::allowCheatsUnlock(bool allow)
{
    cheatsUnlockAllowed = allow;
    s_currentSequenceId = 0;
}

bool MenuManager::isCheatsUnlockAllowed() const { return cheatsUnlockAllowed; }

int MenuManager::getPlaylist() const
{
    return Widgets::Volumes::s_playlist;
}

bool MenuManager::isClearingFocus() const { return clearingFocus; }

MyMenuFX* MenuManager::getMenuFX() { return menuFX; }

int MenuManager::getDepth() const { return menuFX->depth; }

int MenuManager::isInGameMenu() const
{
    return mapDepth;
}

int MenuManager::consumedCursors() const { return consumedCursorCount; }

void MenuManager::consumeCursor() { ++consumedCursorCount; }

int MenuManager::getCharAutoLineFeed()
{
    return 17;
}

int MenuManager::getTextId(eText slot) const
{
    if (static_cast<unsigned int>(slot) < TextCount)
        return textIds[slot];
    return -1;
}

const char* MenuManager::getText(eText slot) const
{
    if (static_cast<unsigned int>(slot) < TextCount)
        return texts[slot];
    return 0;
}

bool MenuManager::enableAsianFont(bool enabled)
{
    if (asianFont == enabled)
        return false;
    asianFont = enabled;
    return true;
}

void MenuManager::enableAnims(bool enable) { animsEnabled = enable; }

bool MenuManager::areAnimsEnabled() const { return animsEnabled; }

int fs_read_func(void* destination, int length, void* handle)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    return file->read(destination, length);
}

int fs_write_func(const void*, int, void*)
{
    return 0;
}

int fs_seek_func(int offset, void* handle)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    file->seek(offset, false);
    return file->getPos() == file->getSize() ? -1 : 0;
}

int fs_seek_to_end_func(void* handle)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    file->seek(file->getSize(), false);
    return -1;
}

int fs_tell_func(const void* handle)
{
    return static_cast<const glitch::io::IReadFile*>(handle)->getPos();
}

int fs_get_eof_func(void* handle)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    return file->getPos() == file->getSize();
}

int fs_close_func(void* handle)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    long position = file->getPos();
    long size = file->getSize();
    file->drop();
    return position == size ? -1 : 0;
}

bool MenuManager::hasTutorialActive() const
{
    return tutorialActive;
}

void MenuManager::resetHasTutorialActive()
{
    tutorialActive = false;
}

void MenuManager::hideChapterIntro()
{
    chapterIntroState = 2;
    menuFX->InvokeASCallback(chapterIntroTarget, hideChapterIntroMethod, 0, 0);
}

// Set by code that is not matched yet, so `used` keeps GCC from folding them to zero.
static int s_chapterTexturesCount __attribute__((used));
static const char** s_chapterTexturesNames __attribute__((used));

bool isChapterTexture(const char* name)
{
    for (int i = 0; i < s_chapterTexturesCount; ++i) {
        if (strcmp(name, s_chapterTexturesNames[i]) == 0)
            return true;
    }
    return false;
}

// In-place lower-casing through bionic's tolower table.
static inline int ToLower(int c)
{
    return ((unsigned int)c > 255) ? c : _tolower_tab_[c + 1];
}

char* StrToLower(char* text)
{
    const int length = strlen(text);
    for (int i = 0; i < length; ++i)
        text[i] = ToLower((signed char)text[i]);
    return text;
}

void MenuManager::formatMenuFXText(gameswf::character* character, const char* format, ...)
{
    static char buffer[1024];
    va_list args;
    va_start(args, format);
    if (asianFont) {
        buffer[0] = 0;
        strcat(buffer, menuFXSmallFontOpen);
        strcat(buffer, format);
        strcat(buffer, menuFXSmallFontClose);
        menuFX->FormatHTML(character, buffer, args);
    } else {
        menuFX->FormatText(character, format, args);
    }
    va_end(args);
}

void MenuManager::formatMenuFXText(const char* name, const char* format, ...)
{
    va_list arguments;
    va_start(arguments, format);
    formatMenuFXText(menuFX->Find(name), format, arguments);
    va_end(arguments);
}

void MenuManager::setMenuFXText(const char* name, const char* text, bool html, bool resize)
{
    setMenuFXText(menuFX->Find(name), text, html, resize);
}

// Reads the "textWidth" member of the chosen text clip and returns it as an
// int, or -1 when there is no clip. Retail builds it with -fstack-protector.
int MenuManager::getTextWidth(eText text) const
{
    gameswf::character* clip = textClips[text];
    if (!clip)
        return -1;
    gameswf::as_value value;
    clip->get_member(gameswf::tu_string(textWidthMember), &value);
    return static_cast<int>(value.to_number());
}

void MenuManager::showTexts()
{
    menuFX->SetVisible(textsName, true);
}

void MenuManager::hideTexts()
{
    menuFX->SetVisible(textsName, false);
}

void MenuManager::hideDialogArrow()
{
    menuFX->SetVisible(dialogArrowName, false);
}

void MenuManager::showDialogArrow()
{
    menuFX->SetVisible(dialogArrowName, true);
}

bool MenuManager::setText(eText slot, int textId, int* arguments)
{
    if (static_cast<unsigned int>(slot) < TextCount && getTextId(slot) != textId) {
        const char* text = textId == -1 ? 0
            : Application::GetInstance()->GetStringManager()->getString(textId);
        if (setText(slot, text, arguments)) {
            textIds[slot] = textId;
            return true;
        }
        return false;
    }
    if (textId == -1) {
        setText(slot, static_cast<const char*>(0), arguments);
        return true;
    }
    return false;
}

const char* MenuManager::GetCurrentStateName() const
{
    if (!menuFX->GetCurrentState())
        return 0;
    return menuFX->GetCurrentState()->getName();
}

void MenuManager::UpdateLocalisationInt()
{
    menuFX->GetCurrentState()->UpdateLocalization();
}

bool MenuManager::isCurrentState(const char* name) const
{
    MenuState* state = menuFX->GetState(name);
    return state == menuFX->GetCurrentState();
}

MenuState* MenuManager::getState(const char* name) const { return menuFX->GetState(name); }

void MenuManager::pop(bool silent)
{
    bool poppedMap = false;
    if (getDepth() > 0 && strcmp(menuFX->GetCurrentState()->getName(), menuMapStateName) == 0) {
        mapDepth = 0;
        DayTime::s_dayTime.paused = false;
        poppedMap = true;
    }

    transitionTimer = 0;
    if (getDepth() > 0)
        menuFX->PopMenu();
    if (getDepth() > 0)
        menuFX->GetCurrentState()->UpdateLocalization();

    if (poppedMap && !silent)
        SoundManager::getInstance()->fireAndForget(100, 0, false, 0);
}

void MenuManager::popTo(const char* name, bool popTarget, bool silent)
{
    while (getDepth() > 0 && strcmp(menuFX->GetCurrentState()->getName(), name) != 0)
        pop(silent);
    if (__builtin_expect(!popTarget, true))
        return;
    pop(silent);
}

void MenuManager::hideTutorial() { popTo(tutorialStateName, true, true); }

void MenuManager::closeTutorial()
{
    tutorialActive = false;
    hideTutorial();
}

// Closes the tutorial menu without its hide animation.
void MenuManager::forceCloseTutorial()
{
    MenuState::s_isAnimatedHide = false;
    hideTutorial();
    MenuState::s_isAnimatedHide = true;
}

// Miami plays sound 99 (or 97 at depth 0) when the push does not keep the
// current menu.
void MenuManager::push(const char* name, bool keep)
{
    if (!keep) {
        SoundManager* sound = SoundManager::getInstance();
        int id = 97;
        if (getDepth() > 0)
            id = 99;
        sound->fireAndForget(id, 0, false, 0);
    }
    menuFX->PushMenu(name);
    transitionPending = false;
    transitionTimer = 0;
    if (strcmp(name, menuMapStateName) == 0)
        mapDepth = getDepth();
    menuFX->GetCurrentState()->UpdateLocalization();
}

void MenuManager::showTutorial()
{
    tutorialActive = true;
    push(tutorialStateName, true);
}

void MenuManager::popAll(bool silent)
{
    while (menuFX->depth > 0)
        pop(true);
    if (!silent)
        SoundManager::getInstance()->fireAndForget(100, 0, false, 0);
}

void MenuManager::updateLocalization()
{
    Application::GetInstance();
    for (int index = 0; index < 35; ++index) {
        MenuWidget* widget = getWidgetByIndex(index);
        if (widget->IsVisible())
            widget->UpdateLocalization();
    }
    for (int index = 0; index < TextCount; ++index) {
        const eText slot = static_cast<eText>(index);
        const int previousId = textIds[index];
        setText(slot, -1, 0);
        setText(slot, previousId, 0);
    }
}

// Miami enables RenderFX text buffering, skips drawing while a pending
// transition flag is set, uses orientation mode 3 and does not call glFlush
// after the map pass.
void MenuManager::draw(const StateMachine*)
{
    if (transitionPending && transitionStep == 0 && chapter == 0)
        return;
    menuFX->SetTextBufferingEnabled(true);
    Application* application = Application::GetInstance();
    if (mapDepth != 0) {
        application->GetDevice()->getVideoDriver()->beginScene2D();
        Map::getInstance()->draw();
        MenuState* state = menuFX->GetState(menuMapStateName);
        if (getDepth() == state->GetDepth())
            _drawMap();
        application->GetDevice()->getVideoDriver()->endScene2D();
    }
    menuFX->SetOrientation(static_cast<gameswf::orientation_mode>(3));
    const ViewportRect& widthViewport = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort();
    const int width = widthViewport.right - widthViewport.left;
    const ViewportRect& heightViewport = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort();
    const int height = heightViewport.bottom - heightViewport.top;
    menuFX->SetViewport(0, 0, width, height);
    menuFX->Render();
}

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
      mapMode(0), unknown64(1e-2f), mapDepth(0), tutorialId(-1), tutorialTextId(-1),
      repairCost(0), unknown176(0), menuFX(0), transitionTimer(0), transitionPending(false),
      clearingFocus(false), transitionStep(23), asianFont(false), animsEnabled(true),
      cheatsUnlocked(true), cheatsUnlockAllowed(true), tutorialActive(false),
      consumedCursorCount(0), unknown484(-1), unknown500(false), unknown504(false),
      chapter(0)
{
    memset(textClips, 0, sizeof(textClips));
    memset(textIds, -2, sizeof(textIds));
    memset(texts, 0, sizeof(texts));
    memset(unknown160, -1, sizeof(unknown160));
}

void MenuManager::switchTo(const char* name, bool silent)
{
    if (getDepth() <= 0 && !silent)
        SoundManager::getInstance()->fireAndForget(SOUND_MENU_SWITCH, 0, false, 0);
    Widgets::Arrows* arrows =
        reinterpret_cast<Widgets::Arrows*>(MenuManager::getInstance()->getWidgetByIndex(WIDGET_ARROWS));
    if (arrows)
        arrows->ResetCurrentPage();
    menuFX->SwitchMenu(name);
    transitionPending = false;
    transitionTimer = 0;
    if (strcmp(name, menuMapStateName) == 0)
        mapDepth = getDepth();
    menuFX->GetCurrentState()->UpdateLocalization();
}

void FlushTextCallback(gameswf::render_state&, void* user)
{
    static_cast<gameswf::root*>(user)->flush_buffered_text();
}

void MyMenuFX::ClearFocus() { SetFocus(0, 0); }

void MenuManager::clearFocus()
{
    clearingFocus = true;
    menuFX->ClearFocus();
    clearingFocus = false;
}

// Passes the chapter numbers and two localized lines to the SWF
// "_root.showChapterIntro" callback, after switching to the chapter texture
// and setting bIsInCutScene.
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
    menuFX->InvokeASCallback(chapterIntroTarget, chapterIntroMethod, args, 6);
    chapterIntroState = 0;
}

// chapterIntroEndCallback advances the chapter-intro state: 0 -> 1, 1 -> 2,
// 2 -> 3 (and swaps the intro texture back).
void chapterIntroEndCallback(const gameswf::fn_call&)
{
    if (MenuManager::getInstance()->chapterIntroState == 2) {
        MenuManager::getInstance()->chapterIntroState = 3;
        MenuManager::getInstance()->swapTexture(true);
    } else if (MenuManager::getInstance()->chapterIntroState == 1) {
        MenuManager::getInstance()->chapterIntroState = 2;
    } else {
        MenuManager::getInstance()->chapterIntroState = 1;
    }
}

// Opens a glitch CGlfReadFile on the name; the mode argument is unused. The
// allocation is tagged with MenuManager.cpp's path and line 1436.
glitch::io::CGlfReadFile* fs_open_func(const char* name, const char*)
{
    return new (menuManagerSourcePath, 1436, 1)
        glitch::io::CGlfReadFile(name);
}
