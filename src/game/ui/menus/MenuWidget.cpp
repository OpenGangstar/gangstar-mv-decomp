// MenuWidget.cpp: one source for the retail translation unit MenuWidget.cpp (STT_FILE #15409,
// retail path Game/Menus/MenuWidget.cpp), verified in got-tools-v3.7 per-TU mode (miami_tu_v1).
// It merges the bodies of the former per-function units (AchievementsReset.cpp ...
// WidgetsVolumesShowHide.cpp under src/game/ui/) on one class view. Functions appear in retail
// address order, except MapLegend::OnEvent and Show.
//
// Reconstructed from Miami retail assembly. Class shapes and names follow
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984 (src/game/ui/MenuWidget.cpp
// and Widgets*.cpp) where an operation matches; the WCH MIT notice is retained at
// src/game/world/WCH-LICENSE.txt. Offsets are those of the retail loads and stores; gaps are
// unobserved padding and no complete object size is claimed.
//
// Virtual slots follow the retail vtables: MenuWidget has seven (AutoHide, Show, Hide, Enable,
// Disable, OnEvent, UpdateLocalization) and no virtual destructor; Widgets::IGMenu adds its
// destructor (D1, D0) after them. Every string is a named array so that each one gets its
// own read-only section at its retail address: retail keeps several of them in other
// translation units' merged string blocks.
// The exceptions are the MapLegend and Objective button paths, their "btnLegend" and
// "btnObjective" tails and the MapLegend arrow: literals, so that ld merges the tails as in retail.

extern "C" {
int sprintf(char* buffer, const char* format, ...);
int strcmp(const char* left, const char* right);
char* strstr(const char* haystack, const char* needle);
char* strcpy(char* destination, const char* source);
unsigned int strlen(const char* text);
char* strcat(char* destination, const char* source);
void* memset(void* destination, int value, unsigned int count);
}

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}

// Header static of every TU that includes the engine's particle headers. Its constructor
// makes up the static initializer.
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}  // namespace ps
}  // namespace glitch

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
    int size() const
    {
        return m_heap.m_all_ones == -1 ? m_heap.m_size - 1 : m_local.m_size - 1;
    }
    int utf8_length() const { return utf8_char_count(c_str(), size()); }
    tu_string utf8_substring(int start, int end) const;
    static int utf8_char_count(const char* text, int length);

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

struct point {
    point(float x = 0.0f, float y = 0.0f) : x(x), y(y) {}
    float x, y;
};

struct rect {
    float xMin, xMax, yMin, yMax;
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
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual bool get_member(const tu_string& name, as_value* value);  // +0x20
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37();
    virtual int get_play_state();  // +0x98
    virtual void slot39(); virtual void slot40(); virtual void slot41(); virtual void slot42();
    virtual void slot43(); virtual void slot44(); virtual void slot45(); virtual void slot46();
    virtual void slot47(); virtual void slot48(); virtual void slot49(); virtual void slot50();
    virtual void slot51(); virtual void slot52(); virtual void slot53(); virtual void slot54();
    virtual void slot55(); virtual void slot56(); virtual void slot57(); virtual void slot58();
    virtual void slot59(); virtual void slot60(); virtual void slot61(); virtual void slot62();
    virtual void slot63(); virtual void slot64(); virtual void slot65(); virtual void slot66();
    virtual void slot67(); virtual void slot68(); virtual void slot69(); virtual void slot70();
    virtual void slot71(); virtual void slot72(); virtual void slot73(); virtual void slot74();
    virtual void get_bound(rect* bound);  // +0x12c
    virtual void slot76(); virtual void slot77();
    virtual int get_current_frame();  // +0x138

    const matrix& get_world_matrix();
    const tu_string& get_name() const { return m_name; }
    void set_visible(bool value) { m_visible = value; }

    unsigned char unknown4[64];
    tu_string m_name;  // +68
    unsigned char unknown88[171 - 88];
    bool m_visible;  // +171
};

}  // namespace gameswf

// Read view of character::m_name used by Widgets::Confirm (+68 size byte, +69 local
// buffer, +80 heap buffer).
struct CharacterNameView {
    unsigned char opaque[68];
    signed char localSize;
    char localBuffer[11];
    char* heapBuffer;
    const char* c_str() const { return localSize != -1 ? localBuffer : heapBuffer; }
};

template <class T>
struct SwfArray {
    T* elements;
    int size;
    int capacity;
    int Size() const { return size; }
    const T& operator[](int index) const { return elements[index]; }
};

class RenderFX {
public:
    struct Event {
        const char* GetCharacterPath();

        gameswf::character* character;  // +0
        const char* characterName;      // +4
        int type;                       // +8
        gameswf::point position;        // +12
        unsigned char unknown20[16];
        bool consumed;                  // +36
    };

    gameswf::character* Find(const char* name);
    const SwfArray<gameswf::character*>& FindCharacters(gameswf::character* parent, const char* name,
                                                        int flags);
    void SetVisible(const char* name, bool visible);
    void SetEnabled(const char* name, bool enabled);
    void SetEnabled(gameswf::character* character, bool enabled);
    void SetText(const char* name, const char* text, bool html);
    void SetText(gameswf::character* character, const char* text, bool html);
    const char* GetText(gameswf::character* character);
    void FormatText(const char* name, const char* format, ...);
    void SetFocus(const char* name, int controller);
    void GotoFrame(gameswf::character* character, int frame, bool play);
    void GotoFrame(gameswf::character* character, const char* frame, bool play);
    void GotoFrame(const char* name, int frame, bool play);
    void GotoFrame(const char* name, const char* frame, bool play);
    bool PlayAnim(gameswf::character* character, const char* name, int flags);
    void InvokeASCallback(const char* name, const char* function, const gameswf::as_value* arguments,
                          int count);
};

class MenuWidget;

class MenuState {
public:
    virtual ~MenuState();
    virtual void Create();
    virtual void Show();
    virtual void Hide();
    virtual void GotFocus();
    virtual void LostFocus();
    virtual void Update();
    virtual void Update(int elapsed);
    virtual void UpdateBackground();
    virtual void UpdateBackground(int elapsed);
    virtual void OnEvent(RenderFX::Event& event);
    virtual void OnFSCommand(const char* command, const char* args);
    virtual bool CanHandleEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    virtual bool Notify(const MenuWidget* widget, int event);  // +60
};

class MenuManager {
public:
    static MenuManager* getInstance();
    MenuState* getState(const char* name) const;
    void push(const char* name, bool keep);
    void pop(bool animate);
    void updateLocalization();
    void setMenuFXText(const char* name, const char* text, bool localize, bool html);
    void setMenuFXText(gameswf::character* character, const char* text, bool html, bool fit);
    void getTutorialIds(int& title, int& body) const;
    void clearFocus();
    bool isClearingFocus() const;
    void enableAsianFont(bool enable);
    void preloadGlyphs(bool all);
    void consumeCursor();

    static bool s_swipeAction;
    static bool s_canRelease;
    static bool s_waitForRelease;

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

    unsigned char unknown0[180];
    RenderFX* renderFX;  // +180
    unsigned char unknown184[488 - 184];
    MenuWidget** widgets;  // +488
    int widgetCount;       // +492
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
    bool canUseIPod() const;
    void useIPodRadio();
    void useBuiltInRadio();
    void setPlaylist(int playlist);
    float getSfxVolume() const;
    float getVfxVolume() const;
    float getMusicVolume() const;
    void getPlaylistName(int playlist, char* name) const;
    int playEx(int sound, const glitch::core::vector3d<float>* position, bool loop, float volume, int flags,
               bool stream, float pitch, void (*callback)());
    // A user-interface sound; unknown636 is set only while playEx runs.
    void play(int sound, bool loop, int flags, bool stream)
    {
        unknown636 = true;
        playEx(sound, 0, loop, 1.0f, flags, stream, 1.0f, 0);
        unknown636 = false;
    }
    void stop(int sound, int instance, float fade);
    void setSfxVolume(float volume);
    void setVfxVolume(float volume);
    void setMusicVolume(float volume);

private:
    unsigned char unknown0[636];
    bool unknown636;
};

class StringManager {
public:
    const char* getString(int id) const;
    static bool isURL(const char* text);
    const char* formatAmount(int amount, bool currency, bool separators) const;
    int loadPack(unsigned int pack);
    bool switchPack(unsigned int pack);
    static bool isAsian(int pack);

    int unknown0;
    int language;  // +4
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

private:
    unsigned char unknownPrefix[0x179e0];
    StringManager* stringManager;  // +0x179e0
};

class CHudManager {
public:
    enum SteeringMode {
        SteeringUnknown = 0
    };
    enum ThrottleMode {
        ThrottleUnknown = 0
    };

    static CHudManager* s_hudManager;
    void setSteeringMode(SteeringMode mode);
    void setThrottleMode(ThrottleMode mode);

private:
    unsigned char unknown0[28];

public:
    int steeringMode;  // +28
    int throttleMode;  // +32
};

class LevelObject;

class Player {
public:
    static Player* s_player;
    bool isRichAsCroesus() const;

    virtual void unknown0(); virtual void unknown1(); virtual void unknown2();
    virtual void unknown3(); virtual void unknown4(); virtual void unknown5();
    virtual void unknown6(); virtual void unknown7(); virtual void unknown8();
    virtual void unknown9(); virtual void unknown10(); virtual void unknown11();
    virtual void unknown12(); virtual void unknown13(); virtual void unknown14();
    virtual void unknown15(); virtual void unknown16(); virtual void unknown17();
    virtual void unknown18(); virtual void unknown19(); virtual void unknown20();
    virtual void unknown21(); virtual void unknown22(); virtual void unknown23();
    virtual void unknown24();
    virtual void teleportTo(LevelObject* object);  // +100

    unsigned char unknownData4[0x74c - 4];
    int cash;  // +0x74c
};

class AchievementManager {
public:
    class Stat {
    public:
        const char* formatString(char* buffer) const;
        unsigned int flags;
        int value;
        int nameId;  // +8
    };
    struct Achievement {
        int category;
        unsigned char unknown4[8];
        int descriptionId;   // +12
        int titleId;         // +16
        unsigned int flags;  // +20: 2 completed
        unsigned char unknown24[4];
    };
    const Stat* getStatFromID(int id) const;
    const Achievement* getAchievementFromID(int id) const;
    static int getStatCount() { return s_statCount; }
    static int getAchievementCount() { return s_achievementCount; }
    // Retail loads this pointer once before the loops of SetCategory and Statistics::Show.
    static AchievementManager* const s_achievementManager;
    static int s_statCount;
    static int s_achievementCount;
};

class Script;

// Partial view: only the script of the saved mission is used here.
struct MiniSave {
    unsigned char unknown0[28];
    Script* script;  // +28
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    bool MiniSaveExists() const;
    MiniSave* GetMiniSave();

private:
    // Opaque 8 bytes; not a char array, which -fstack-protector would guard (retail
    // Mission::OnEvent has no stack guard).
    int storage[2];
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char* GetDefaultFilename();
    void SampleAndSave(const char* filename);

private:
    // Opaque 8 bytes; not a char array, for the same reason as in SaveGame.
    int storage[2];
};

class ScriptCommand {
public:
    virtual void unknown0(); virtual void unknown1(); virtual void unknown2();
    virtual void unknown3(); virtual void unknown4(); virtual void unknown5();
    virtual void unknown6();
    virtual int getType() const;
};

namespace ScriptCommands {
class StoryWaitCheckpoint : public ScriptCommand {
public:
    const char* getCheckpointName() const;
};
}  // namespace ScriptCommands

class Script {
public:
    ScriptCommand* peekCommand(int index) const;
    int getMissionID() const;
};

class ScriptManager {
public:
    static LevelObject* findObject(const char* name);
};

namespace Structs {
struct Mission {
    int cashReward;        // +0
    unsigned char unknown4[8];
    const char* npcIcon;   // +12
    int unknown16;
    int locationId;        // +20
    unsigned char unknown24[12];
    int objectiveId;       // +36
    int typeId;            // +40
};
}  // namespace Structs

class Mission {
public:
    Structs::Mission* mission(int index) const;
    int getState() const;
    int failureCount() const;
    void setFailureCount(int count);
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void missionSkipFadeOut();
    void missionAbort();

    int unknown0;
    Mission* currentMission;  // +4
};

class GSInGameMenu {
public:
    static void skipFadeIn();
};

namespace Menus {
class Dialog {
public:
    void SetMessage(int id);
};
// Field views of menu states reached through MenuManager::getState.
struct ServiceMissionsFlags {
    unsigned char unknown0[112];
    bool confirmStart;      // +112
    bool confirmAbort;      // +113
    bool confirmReplay;     // +114
    bool confirmOverwrite;  // +115
};
struct ConfirmFlags {
    unsigned char unknown0[117];
    bool exitOnConfirm;  // +117
};
}  // namespace Menus

class MenuWidget {
public:
    MenuWidget(const char* name);
    ~MenuWidget();

    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

    bool IsVisible() const;
    bool IsEnabled() const;
    void SetListener(MenuState* state);
    MenuState* GetListener();

protected:
    const char* GetName() const { return reinterpret_cast<const CharacterNameView*>(character)->c_str(); }

    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    MenuState* listener;            // +12
    bool visible;                   // +16
    bool enabled;                   // +17
};

namespace Widgets {

class Title : public MenuWidget {
public:
    Title();
    virtual void Show();
    virtual void UpdateLocalization();
    void SetTextId(int id);
    void SetIcon(const char* icon);

private:
    int textId;  // +20
};

class Tutorial : public MenuWidget {
public:
    explicit Tutorial(const char* name);
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    bool IsCursorPressed() const;

protected:
    int step;            // +20
    int elapsed;         // +24
    int unknown28;       // +28
    int frame;           // +32 (visible text height)
    bool cursorPressed;  // +36
    int textHeight;      // +40
};

class BlockingTutorial : public Tutorial {
public:
    BlockingTutorial();
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
};

class Achievement : public MenuWidget {
public:
    Achievement();
    virtual bool AutoHide() const;
    virtual void UpdateLocalization();
    void SetTitle(int id);
    void SetIcon(const char* icon);

private:
    int titleId;  // +20
};

class Dialog : public MenuWidget {
public:
    explicit Dialog(const char* name);
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    void SetMessage(int id);
    int GetPressedButton() const;

protected:
    int messageId;      // +20
    int pressedButton;  // +24
};

class Confirm : public Dialog {
public:
    explicit Confirm(const char* name);
    virtual void UpdateLocalization();
    int GetMessageId() const { return messageId; }
};

class ConfirmPayment : public Confirm {
public:
    ConfirmPayment();
    virtual void UpdateLocalization();
    void SetPrice(int price);

private:
    int price;  // +28
};

class IGMenu : public MenuWidget {
public:
    enum eButton { Invalid = -1, First, Second, Third, Fourth, Fifth, ButtonForceWidth = 0x7fffffff };

    IGMenu();
    virtual void Show();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    virtual ~IGMenu();

    void SetTitleText(int id);
    void SetBackButtonText(int id);
    int GetLastPressedButton() const;
    void SetButtonInfo(eButton button, int textId, bool enabled);
    void HideButtons();
    void ShowButtons();
    void SetActiveButton(eButton button, bool refresh);
    void GoToFrame(const char* label);

private:
    struct ButtonInfo {
        int textId;
        bool enabled;
    };
    ButtonInfo buttons[5];  // +20
    int titleTextId;        // +60
    int backButtonTextId;   // +64
    int activeButton;       // +68
    int pressedButton;      // +72
};

class Objective : public MenuWidget {
public:
    Objective();
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    void SetObjectiveText(int id);

private:
    int objectiveText;  // +20
    bool opened;        // +24
};

class Arrows : public MenuWidget {
public:
    Arrows();
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    void ResetCurrentPage();
    void SetPageCount(int count, int page, bool reset);
    int GetCurrentPage() const;
    void SetCurrentPage(bool previous);

private:
    int pageCount;    // +20
    int currentPage;  // +24
};

class Mission : public MenuWidget {
public:
    Mission();
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    bool Available() const;
    void Abort();
    void Start();

private:
    Script* script;         // +20
    Script* startedScript;  // +24
    bool available;         // +28
};

class Shop : public MenuWidget {
public:
    Shop();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    void SetAvailabilityText(int id);
    int GetSelectedItem() const;
    void Reset();
    void SetItem(int index, int textId, int price, const char* icon, int state);

private:
    struct Item {
        Item() : textId(-1), price(0), flags(0) {}
        int textId;          // +0
        int price;           // +4
        unsigned int flags;  // +8: 1 enabled, 2 owned, 4 shown
    };
    Item items[4];         // +20
    int selectedItem;      // +68
    int availabilityText;  // +72
};

class Volumes : public MenuWidget {
public:
    Volumes();
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    void SetPlaylist(int playlist);

    static int s_playlist;

private:
    int playlist;  // +20
};

class Corruption : public MenuWidget {
public:
    Corruption();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    void SetWantedLevel(int level);

private:
    int wantedLevel;  // +20
};

class GameSetting : public MenuWidget {
public:
    GameSetting();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    void SetTitleId(int id);
    void SetValueId(int id);
    void SetValue(const char* value);
    void SetTitle(const char* title);
    void HideButtonOk();
    void ShowButtonOk();
    void HideSelection();
    void ShowSelection();

private:
    int titleId;  // +20
    int valueId;  // +24
};

class Help : public MenuWidget {
public:
    Help();
    virtual void UpdateLocalization();
    void SetTextId(int id);
    void SetIcon(const char* icon);

private:
    int textId;  // +20
};

class About : public MenuWidget {
public:
    About();
    virtual void Show();
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    void Update(bool advanceFirst);
    const char* GetURL() const;
    void SetStringIDs(int titleId, int textId);

private:
    int page;                        // +20
    int dragFrame;                   // +24
    int dragPage;                    // +28
    int frame;                       // +32
    int firstPage;                   // +36
    int endPage;                     // +40
    gameswf::character* animation;   // +44
    gameswf::character* texts[12];   // +48
    const char* textValues[12];      // +96
    const char* selectedValue;       // +144
    bool dragging;                   // +148
};

class Achievements : public MenuWidget {
public:
    Achievements();
    virtual void Show();
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    void Update(bool advanceFirst);
    void Reset();
    void SetCategory(int category);

private:
    int page;                       // +20
    int dragFrame;                  // +24
    int dragPage;                   // +28
    int frame;                      // +32
    int category;                   // +36
    gameswf::character* animation;  // +40
    int achievementIds[24];         // +44
    int count;                      // +140
};

class Statistics : public MenuWidget {
public:
    Statistics();
    virtual void Show();
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    void Update(bool advanceFirst);

private:
    int firstRow;                   // +20
    int dragFrame;                  // +24
    int dragRow;                    // +28
    int frame;                      // +32
    gameswf::character* animation;  // +36
    unsigned char unknown40[56];
    int statisticCount;             // +96
    int statisticIds[64];           // +100
};

class MainMenu : public MenuWidget {
public:
    enum eButton { ButtonNone = -1, Button0, Button1, Button2, Button3, None };

    MainMenu();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    int GetPressedButton() const;
    void SetButtonInfo(eButton button, int id, bool enabled, bool show);

private:
    struct ButtonInfo {
        int textId;
        bool enabled;
    };
    ButtonInfo buttons[4];  // +20
    int pressedButton;      // +52
};

class MapLegend : public MenuWidget {
public:
    MapLegend();
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

private:
    int textIds[8];  // +20
    bool expanded;   // +52
};

struct ControlChoice {
    int value;
    int textId;
};

class Controls : public MenuWidget {
public:
    Controls();
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

    static const ControlChoice s_choiceSteerings[3];
    static const ControlChoice s_choiceThrottles[2];

private:
    int selectedSteering;  // +20, index into s_choiceSteerings
    int selectedThrottle;  // +24, index into s_choiceThrottles
};

class Language : public MenuWidget {
public:
    Language();
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

private:
    int selected;  // +20
};

class Money : public MenuWidget {
public:
    Money();
    virtual void Show();
    virtual void UpdateLocalization();
};

class DemoBuy : public MenuWidget {
public:
    DemoBuy();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
};

class BlackBox : public MenuWidget {
public:
    enum eState { Thin, Wide };
    BlackBox();
    void SetState(eState next);

private:
    eState state;  // +20
};

class ContentBox : public MenuWidget {
public:
    ContentBox();
    virtual void Show();
};

class BlackTopBar : public MenuWidget {
public:
    BlackTopBar();
    virtual void Show();
};

class BackgroundInGame : public MenuWidget {
public:
    BackgroundInGame();
    virtual void Show();
};

class BackgroundMainMenu : public MenuWidget {
public:
    BackgroundMainMenu();
};

class BackgroundDemoBuy : public MenuWidget {
public:
    BackgroundDemoBuy();
};

}  // namespace Widgets

// Language::UpdateLocalization text ids, one per language (0x5c3b74, retail symbol
// _ZN7WidgetsL13s_languageIdsE).
namespace Widgets {
static const int s_languageIds[8] = {
    0x1006, 0x1007, 0x1008, 0x1009, 0x100a, 0x100b, 0x100c, 0x100d,
};
}  // namespace Widgets

// Strings, by retail address.
static const char confirmMenuName[] = "Confirm";                                          // 0x5b8f44
static const char arrowsPageFormat[] = "%d/%d";                                           // 0x5bc4b8
static const char frameDown[] = "down";                                                   // 0x5c1210
static const char tutorialTextHeightName[] = "textHeight";                                // 0x5c32c4
static const char widgetConfirmName[] = "widgetConfirm";                                  // 0x5c33b8
static const char partFormat[] = "%s%s";                                                  // 0x5c34b8
static const char serviceMissionsMenuName[] = "ServiceMissions";                          // 0x5c3934
static const char buttonPrefix[] = "btn";                                                 // 0x5c3a74
static const char mainMenuButtonTextFormat[] = "widgetMainMenu.btnMain%d.text";           // 0x5c3bbc
static const char mainMenuMoreText[] = "widgetMainMenu.btnMore.text";                     // 0x5c3bdc
static const char helpTextPath[] = "widgetHelp.text";                                     // 0x5c3bf8
static const char gameSettingTitlePath[] = "widgetGameSetting.txtTitle";                  // 0x5c3c08
static const char gameSettingValuePath[] = "widgetGameSetting.txtValue";                  // 0x5c3c24
static const char controlsSteeringTitle[] = "widgetControls.steering.txtTitle";            // 0x5c3c40
static const char controlsSteeringValue[] = "widgetControls.steering.txtValue";            // 0x5c3c64
static const char controlsThrottleTitle[] = "widgetControls.throttle.txtTitle";            // 0x5c3c88
static const char controlsThrottleValue[] = "widgetControls.throttle.txtValue";            // 0x5c3cac
static const char demoBuyConfirmText[] = "widgetBuy.btnBuy.text";                         // 0x5c3cd0
static const char demoBuyBackText[] = "widgetBuy.btnBack.text";                           // 0x5c3ce8
static const char demoBuyDescription0[] = "widgetBuy.groupTxt.txtBuy0";                   // 0x5c3d00
static const char demoBuyDescription1[] = "widgetBuy.groupTxt.txtBuy1";                   // 0x5c3d1c
static const char confirmMessageFormat[] = "%s.txtMessage";                               // 0x5c3d38
static const char confirmYesFormat[] = "%s.btnYes.text";                                  // 0x5c3d48
static const char confirmNoFormat[] = "%s.btnNo.text";                                    // 0x5c3d58
static const char achievementLabelPath[] = "widgetAchievement.anim.txtAchievement";       // 0x5c3d68
static const char achievementNamePath[] = "widgetAchievement.anim.txtName";               // 0x5c3d90
static const char titleTextPath[] = "widgetTitle.text";                                   // 0x5c3db0
static const char mapLegendRowLabelFormat[] = "widgetMapLegend.group.txt%d";              // 0x5c3dc4
static const char mapLegendButtonText[] = "widgetMapLegend.btnLegend.text";               // 0x5c3de0
static const char objectiveTextPath[] = "widgetObjective.text";                           // 0x5c3e00
static const char objectiveButtonText[] = "widgetObjective.btnObjective.text";            // 0x5c3e18
static const char shopItemButtonName[] = "btnItem";                                       // 0x5c3e3c
static const char corruptButtonName[] = "btnCorrupt";                                     // 0x5c3e44
static const char mainButtonPrefix[] = "btnMain";                                         // 0x5c3e50
static const char mainGLLiveButton[] = "btnGLLive";                                       // 0x5c3e58
static const char mainMoreButton[] = "btnMore";                                           // 0x5c3e64
static const char mainExitButton[] = "btnExit";                                           // 0x5c3e6c
static const char arrowLeftLabel[] = "btnArrowLeft";                                      // 0x5c3e74
static const char arrowRightLabel[] = "btnArrowRight";                                    // 0x5c3e84
static const char igMenuButtonPathFormat[] = "widgetIGMenu.groupBoutons.btnMenu%d";       // 0x5c3e94
static const char mainMenuButtonFormat[] = "widgetMainMenu.btnMain%d";                    // 0x5c3eb8
static const char gameSettingOkPath[] = "widgetGameSetting.btnOk";                        // 0x5c3ed4
static const char gameSettingOkTextPath[] = "widgetGameSetting.btnOk.text";               // 0x5c3eec
static const char gameSettingLeftButton[] = "widgetGameSetting.btnLeft";                  // 0x5c3f0c
static const char gameSettingRightButton[] = "widgetGameSetting.btnRight";                // 0x5c3f28
static const char gameSettingSelectionBackground[] = "widgetGameSetting.selectionBackground";  // 0x5c3f44
static const char statisticsEntryFormat[] = "widgetStatistics.anim.btnScroll.entry%d";    // 0x5c3f6c
static const char scrollButtonName[] = "btnScroll";                                       // 0x5c3f94
static const char igMenuTitleText[] = "widgetIGMenu.txtTitle.text";                      // 0x5c357c
static const char igMenuButtonTextFormat[] = "widgetIGMenu.groupBoutons.btnMenu%d.text";  // 0x5c3fa0
static const char igMenuBackTextPath[] = "widgetIGMenu.btnBack.text";                     // 0x5c3fcc
static const char widgetMainMenuName[] = "widgetMainMenu";                                // 0x5c3fe8
static const char widgetMainMenuTwitterName[] = "widgetMainMenu.btnTwitter";              // 0x5c3ff8
static const char widgetHelpName[] = "widgetHelp";                                        // 0x5c4014
static const char widgetGameSettingName[] = "widgetGameSetting";                          // 0x5c4020
static const char widgetLanguageName[] = "widgetLanguage";                                // 0x5c4034
static const char widgetCorruptionName[] = "widgetCorruption";                            // 0x5c4044
static const char widgetControlsName[] = "widgetControls";                                // 0x5c4058
static const char widgetVolumesName[] = "widgetVolumes";                                  // 0x5c4068
static const char widgetShopName[] = "widgetShop";                                        // 0x5c4078
static const char widgetBGMainName[] = "widgetBGMain";                                    // 0x5c4084
static const char widgetBuyName[] = "widgetBuy";                                          // 0x5c4094
static const char widgetMissionName[] = "widgetMission";                                  // 0x5c40a0
static const char widgetMoneyName[] = "widgetMoney";                                      // 0x5c40b0
static const char widgetArrowsName[] = "widgetArrows";                                    // 0x5c40bc
static const char widgetMapLegendName[] = "widgetMapLegend";                              // 0x5c40cc
static const char widgetObjectiveName[] = "widgetObjective";                              // 0x5c40dc
static const char widgetIGMenuName[] = "widgetIGMenu";                                    // 0x5c40ec
static const char widgetBlackBoxName[] = "widgetBlackBox";                                // 0x5c40fc
static const char widgetAchievementName[] = "widgetAchievement";                          // 0x5c410c
static const char widgetTutoBlockName[] = "widgetTutoBlock";                              // 0x5c4120
static const char widgetContentBoxName[] = "widgetContentBox";                            // 0x5c4130
static const char widgetTitleName[] = "widgetTitle";                                      // 0x5c4144
static const char topBarName[] = "topBar";                                                // 0x5c4150
static const char widgetBGName[] = "widgetBG";                                            // 0x5c4158
static const char widgetStatisticsName[] = "widgetStatistics";                            // 0x5c4164
static const char widgetStatisticsAnimation[] = "widgetStatistics.anim";                  // 0x5c4178
static const char widgetAchievementsName[] = "widgetAchievements";                        // 0x5c4190
static const char widgetAchievementsAnimation[] = "widgetAchievements.content.anim";      // 0x5c41a4
static const char aboutWidgetName[] = "widgetAbout";                                      // 0x5c41c4
static const char aboutCreditFormat[] = "txtAbout%d";                                     // 0x5c41d0
static const char helpIconPath[] = "widgetHelp.icon";                                     // 0x5c41dc
static const char shopItemIconFormat[] = "widgetShop.btnItem%d.icon";                     // 0x5c41ec
static const char igMenuButtonGroupPath[] = "widgetIGMenu.groupBoutons";                  // 0x5c4208
static const char achievementIconPath[] = "widgetAchievement.anim.icon";                  // 0x5c4224
static const char achievementsTitlePath[] = "widgetAchievements.content.anim.btnScroll.entry%d.txtTitle";// 0x5c4240
static const char achievementsDescriptionPath[] = "widgetAchievements.content.anim.btnScroll.entry%d.txtDescription";// 0x5c427c
static const char achievementsCompletedFormat[] = "<font color=\"#FFFF99\">%s</font>";    // 0x5c42c0
static const char achievementsIconPath[] = "widgetAchievements.content.anim.btnScroll.entry%d.icon";// 0x5c42e0
static const char achievementsLockedFrame[] = "lock";                                     // 0x5c4318
static const char achievementsUnlockedFrame[] = "unlock";                                 // 0x5c4320
static const char achievementsEntryPath[] = "widgetAchievements.content.anim.btnScroll.entry%d";// 0x5c4328
static const char updateLayoutCallback[] = "updateLayout";                                // 0x5c435c
static const char aboutVersionToken[] = "%v";                                             // 0x5c436c
static const char aboutVersionFormat[] = "%i.%i.%i";                                      // 0x5c4370
static const char aboutTextButtonName[] = "btnTexts";                                     // 0x5c437c
static const char leftButtonName[] = "btnLeft";                                           // 0x5c4388
static const char rightButtonName[] = "btnRight";                                         // 0x5c4390
static const char okButtonName[] = "btnOk";                                               // 0x5c439c
static const char titleIconPath[] = "widgetTitle.icon";                                   // 0x5c43a4
static const char corruptionBadgeGroup[] = "widgetCorruption.badges";                     // 0x5c43b8
static const char corruptionTitle[] = "widgetCorruption.txtTitle";                        // 0x5c43d0
static const char corruptionSlashField[] = "widgetCorruption.txtSlash";                   // 0x5c43ec
static const char corruptionPrice[] = "widgetCorruption.txtPrice";                        // 0x5c4408
static const char corruptionValue[] = "widgetCorruption.txtValue";                        // 0x5c4424
static const char corruptionPerBadge[] = "widgetCorruption.txtPerBadge";                  // 0x5c4440
static const char corruptionButton[] = "widgetCorruption.btnCorrupt";                     // 0x5c4460
static const char corruptionButtonText[] = "widgetCorruption.btnCorrupt.text";            // 0x5c447c
static const char corruptionNoWantedLevel[] = "widgetCorruption.badges.txtWantedLevel0";  // 0x5c44a0
static const char shopButtonPath[] = "widgetShop.btnItem%d";                              // 0x5c44c8
static const char shopNamePath[] = "widgetShop.btnItem%d.txtName";                        // 0x5c44e0
static const char shopPricePath[] = "widgetShop.btnItem%d.txtPrice";                      // 0x5c4500
static const char shopAvailabilityPath[] = "widgetShop.btnItem%d.txtAvailability";        // 0x5c4520
static const char moneyLabelPath[] = "widgetMoney.group.txtMoney";                        // 0x5c4548
static const char moneyAmountPath[] = "widgetMoney.group.txtAmount";                      // 0x5c4564
static const char confirmPaymentFormat[] = "%s <font color=\"#0000FF\">%s</font>";        // 0x5c4580
static const char confirmPaymentMessagePath[] = "widgetConfirm.txtMessage";               // 0x5c45a4
static const char controlsSteeringPart[] = "steering";                                    // 0x5c45c0
static const char controlsThrottlePart[] = "throttle";                                    // 0x5c45cc
static const char dialogButtonPart[] = ".btn";                                            // 0x5c45d8
static const char dialogOpenButton[] = "btnOpen";                                         // 0x5c45e0
static const char dialogSaveButton[] = "btnSave";                                         // 0x5c45e8
static const char dialogCancelButton[] = "btnCancel";                                     // 0x5c45f0
static const char closeButtonName[] = "btnClose";                                         // 0x5c45fc
static const char dialogDiscardButton[] = "btnDiscard";                                   // 0x5c4608
static const char dialogApplyButton[] = "btnApply";                                       // 0x5c4614
static const char dialogResetButton[] = "btnReset";                                       // 0x5c4620
static const char dialogRestoreDefaultsButton[] = "btnRestoreDefaults";                   // 0x5c462c
static const char dialogHelpButton[] = "btnHelp";                                         // 0x5c4640
static const char dialogSaveAllButton[] = "btnSaveAll";                                   // 0x5c4648
static const char dialogYesButton[] = "btnYes";                                           // 0x5c4654
static const char dialogYesToAllButton[] = "btnYesToAll";                                 // 0x5c465c
static const char dialogNoButton[] = "btnNo";                                             // 0x5c4668
static const char dialogNoToAllButton[] = "btnNoToAll";                                   // 0x5c4670
static const char dialogAbortButton[] = "btnAbort";                                       // 0x5c467c
static const char dialogRetryButton[] = "btnRetry";                                       // 0x5c4688
static const char dialogIgnoreButton[] = "btnIgnore";                                     // 0x5c4694
static const char arrowsTextPath[] = "widgetArrows.text";                                 // 0x5c46a0
static const char volumesSfxText[] = "widgetVolumes.txtSFX";                              // 0x5c46b4
static const char volumesSfxSlider[] = "widgetVolumes.barSFX.btnVolume";                  // 0x5c46cc
static const char volumesSfxMute[] = "widgetVolumes.barSFX.btnMute";                      // 0x5c46ec
static const char volumesSfxValue[] = "widgetVolumes.barSFX.txtVolume";                   // 0x5c470c
static const char volumesVfxText[] = "widgetVolumes.txtVFX";                              // 0x5c472c
static const char volumesVfxSlider[] = "widgetVolumes.barVFX.btnVolume";                  // 0x5c4744
static const char volumesVfxMute[] = "widgetVolumes.barVFX.btnMute";                      // 0x5c4764
static const char volumesVfxValue[] = "widgetVolumes.barVFX.txtVolume";                   // 0x5c4784
static const char volumesMusicText[] = "widgetVolumes.txtMusic";                          // 0x5c47a4
static const char volumesMusicSlider[] = "widgetVolumes.barMusic.btnVolume";              // 0x5c47bc
static const char volumesMusicMute[] = "widgetVolumes.barMusic.btnMute";                  // 0x5c47e0
static const char volumesMusicValue[] = "widgetVolumes.barMusic.txtVolume";               // 0x5c4800
static const char volumesPlaylistTitle[] = "widgetVolumes.playlist.txtTitle";             // 0x5c4824
static const char volumesPlaylistFormat[] = "<font face=\"fontall\">%s</font>";           // 0x5c4844
static const char volumesPlaylistValue[] = "widgetVolumes.playlist.txtValue";             // 0x5c4864
static const char buyButtonName[] = "btnBuy";                                             // 0x5c4884
static const char backButtonName[] = "btnBack";                                           // 0x5c488c
static const char missionStartPath[] = "widgetMission.btnStartMission";                   // 0x5c4894
static const char missionAbortPath[] = "widgetMission.btnAbortMission";                   // 0x5c48b4
static const char missionIconPath[] = "widgetMission.iconNPC";                            // 0x5c48d4
static const char missionObjectivePath[] = "widgetMission.txtObjective";                  // 0x5c48ec
static const char missionStartTextPath[] = "widgetMission.btnStartMission.text";          // 0x5c4908
static const char missionAbortTextPath[] = "widgetMission.btnAbortMission.text";          // 0x5c492c
static const char missionLocationValuePath[] = "widgetMission.txtLocationValue";          // 0x5c4950
static const char missionTypeTitlePath[] = "widgetMission.txtTypeTitle";                  // 0x5c4970
static const char missionTypeValuePath[] = "widgetMission.txtTypeValue";                  // 0x5c498c
static const char missionCashTitlePath[] = "widgetMission.txtCashRewardTitle";            // 0x5c49a8
static const char missionCashValuePath[] = "widgetMission.txtCashRewardValue";            // 0x5c49cc
static const char missionNobodyIcon[] = "Nobody";                                         // 0x5c49f0
static const char missionIconQuestionPath[] = "widgetMission.iconNPC.question";           // 0x5c49f8
static const char missionMessagePath[] = "widgetMission.txtMessage";                      // 0x5c350c
static const char missionLocationTitlePath[] = "widgetMission.txtLocationTitle";          // 0x5c3534
static const char questionMark[] = "?";                                                   // 0x5d4918
static const char startMissionButton[] = "btnStartMission";                               // 0x5c4a18
static const char abortMissionButton[] = "btnAbortMission";                               // 0x5c4a28
static const char frameClose[] = "close";                                                 // 0x5c4a38
static const char frameOpen[] = "open";                                                   // 0x5c4a40
static const char objectiveArrowPath[] = "widgetObjective.arrow";                         // 0x5c4a9c
static const char disabledAnimation[] = "disabled";                                       // 0x5c4ab4
static const char activateAnimation[] = "activated";                                      // 0x5c4ac0
static const char selectedAnimation[] = "selected";                                       // 0x5c4acc
static const char languageTitlePath[] = "widgetLanguage.txtTitle";                        // 0x5c4ad8
static const char languageValuePath[] = "widgetLanguage.txtValue";                        // 0x5c4af0
static const char languageOkPath[] = "widgetLanguage.btnOk.text";                         // 0x5c4b08
static const char igMenuButtonName[] = "btnMenu";                                         // 0x5c4b24
static const char blackBoxThinAnimation[] = "thin";                                       // 0x5c4b2c
static const char blackBoxWideAnimation[] = "wide";                                       // 0x5c4b34
static const char hideAnimation[] = "hide";                                               // 0x5c4b3c
static const char showAnimation[] = "show";                                               // 0x5c4b44
static const char aboutAnimationName[] = "widgetAbout.anim";                              // 0x5c4b4c
static const char volumesPlaylistPath[] = "widgetVolumes.playlist";                       // 0x5c4b60
static const char tutoBlockCloseButtonPath[] = "widgetTutoBlock.group.btnClose";          // 0x5c4b78
static const char tutorialScrollPart[] = ".group.btnScroll";                              // 0x5c4b98
static const char tutorialArrowUpPart[] = ".group.arrowUp";                               // 0x5c4bac
static const char tutorialArrowDownPart[] = ".group.arrowDown";                           // 0x5c4bbc
static const char tutorialTitleSuffix[] = ".group.txtTitle";                              // 0x5c4bd0
static const char tutorialContentSuffix[] = ".group.btnScroll.txtContent";                // 0x5c4be0
static const char blockingTutorialOkTextPath[] = "widgetTutoBlock.group.btnOk.text";      // 0x5c4bfc
static const char muteOn[] = "on";                                                        // 0x5cb6d0
static const char muteOff[] = "off";                                                      // 0x5cc658
static const char frameUp[] = "up";                                                       // 0x5d4988
static const char numberFormat[] = "%d";                                                  // 0x5d9ed8
static const char corruptionSlash[] = "/";                                                // 0x5e0d80
static const char emptyText[] = "";                                                       // 0x5fb19c

enum {
    TEXT_LANGUAGE = 0x1005,
    TEXT_MORE = 0x1016,
    TEXT_OK = 0x1030,
    TEXT_LEGEND = 0x105c,
    TEXT_ACHIEVEMENT = 0x30a9,
};

namespace {

template <int extraPages>
inline void updateInfoWidget(MenuWidget* widget, gameswf::character* animation, int& page,
                             const int& pageCount, bool advanceFirst)
{
    if (animation->get_play_state() != 0)
        return;
    if (advanceFirst)
        page = pageCount ? (page + 1) % (pageCount + extraPages) : 0;
    widget->UpdateLocalization();
    page = pageCount ? (page + 1) % (pageCount + extraPages) : 0;
}

inline Menus::ServiceMissionsFlags* serviceMissionsFlags(MenuManager* manager)
{
    return reinterpret_cast<Menus::ServiceMissionsFlags*>(manager->getState(serviceMissionsMenuName));
}

enum { WIDGET_IGMENU = 1 };

inline MenuWidget* getWidgetByIndex(int index)
{
    return MenuManager::getInstance()->getWidgetByIndex(index);
}

}  // namespace

MenuWidget::~MenuWidget()
{
}

bool MenuWidget::IsVisible() const
{
    return visible;
}

bool MenuWidget::AutoHide() const
{
    return true;
}

bool MenuWidget::IsEnabled() const
{
    return enabled;
}

void MenuWidget::OnEvent(RenderFX::Event&)
{
}

void MenuWidget::UpdateLocalization()
{
}

void MenuWidget::SetListener(MenuState* state)
{
    if (listener && listener != state)
        listener->Notify(this, 0);
    listener = state;
}

MenuState* MenuWidget::GetListener()
{
    return listener;
}

void Widgets::Title::SetTextId(int id)
{
    textId = id;
}

bool Widgets::Tutorial::IsCursorPressed() const
{
    return cursorPressed;
}

void Widgets::Achievement::SetTitle(int id)
{
    titleId = id;
}

bool Widgets::Achievement::AutoHide() const
{
    return false;
}

void Widgets::ConfirmPayment::SetPrice(int value)
{
    price = value;
}

void Widgets::Dialog::SetMessage(int id)
{
    messageId = id;
}

int Widgets::Dialog::GetPressedButton() const
{
    return pressedButton;
}

Widgets::IGMenu::~IGMenu()
{
}

void Widgets::IGMenu::SetTitleText(int id)
{
    titleTextId = id;
}

void Widgets::IGMenu::SetBackButtonText(int id)
{
    backButtonTextId = id;
}

int Widgets::IGMenu::GetLastPressedButton() const
{
    return pressedButton;
}

void Widgets::Objective::SetObjectiveText(int id)
{
    objectiveText = id;
}

void Widgets::Arrows::ResetCurrentPage()
{
    currentPage = 0;
}

void Widgets::Arrows::SetPageCount(int count, int page, bool reset)
{
    bool changed = pageCount != count;
    pageCount = count;
    if (changed || reset) {
        if (currentPage > 0)
            currentPage = currentPage < count - 1 ? currentPage : count - 1;
        else
            currentPage = page >= 0 && page < count && !reset ? page : 0;
    }
    if (listener && (reset || changed))
        listener->Notify(this, 2);
    character->set_visible(pageCount > 1);
}

int Widgets::Arrows::GetCurrentPage() const
{
    return currentPage;
}

bool Widgets::Mission::Available() const
{
    return available;
}

void Widgets::Shop::SetAvailabilityText(int id)
{
    availabilityText = id;
}

int Widgets::Shop::GetSelectedItem() const
{
    return selectedItem;
}

void Widgets::Shop::Reset()
{
    for (int index = 0; index < 4; ++index) {
        items[index].flags = 0;
        items[index].price = 0;
        items[index].textId = -1;
    }
}

// The chosen radio playlist. -1 and -2 are not playlist indexes: they name the two other entries.
int Widgets::Volumes::s_playlist = -2;

void Widgets::Volumes::SetPlaylist(int value)
{
    s_playlist = value;
}

void Widgets::Corruption::SetWantedLevel(int level)
{
    wantedLevel = level;
}

void Widgets::GameSetting::SetTitleId(int id)
{
    titleId = id;
}

void Widgets::GameSetting::SetValueId(int id)
{
    valueId = id;
}

void Widgets::Help::SetTextId(int id)
{
    textId = id;
}

void Widgets::About::Update(bool advanceFirst)
{
    if (animation->get_play_state() == 0) {
        if (advanceFirst)
            page = (page + 1) % (endPage - firstPage);
        UpdateLocalization();
        page = (page + 1) % (endPage - firstPage);
    }
}

const char* Widgets::About::GetURL() const
{
    return selectedValue;
}

void Widgets::Achievements::Update(bool advanceFirst)
{
    updateInfoWidget<2>(this, animation, page, count, advanceFirst);
}

void Widgets::Statistics::Update(bool advanceFirst)
{
    updateInfoWidget<4>(this, animation, firstRow, statisticCount, advanceFirst);
}

int Widgets::MainMenu::GetPressedButton() const
{
    return pressedButton;
}

void Widgets::MainMenu::UpdateLocalization()
{
    char name[64];
    StringManager* strings = Application::GetInstance()->GetStringManager();
    for (int i = 0; i < 4; ++i) {
        if (buttons[i].textId != -1) {
            sprintf(name, mainMenuButtonTextFormat, i);
            renderFX->SetText(name, strings->getString(buttons[i].textId), true);
        }
    }
    renderFX->SetText(mainMenuMoreText, strings->getString(TEXT_MORE), true);
}

void Widgets::Help::UpdateLocalization()
{
    if (textId != -1) {
        StringManager* strings = Application::GetInstance()->GetStringManager();
        renderFX->SetText(helpTextPath, strings->getString(textId), true);
    }
}

void Widgets::GameSetting::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    if (titleId != -1)
        renderFX->SetText(gameSettingTitlePath, strings->getString(titleId), true);
    if (valueId != -1)
        renderFX->SetText(gameSettingValuePath, strings->getString(valueId), true);
}

void Widgets::GameSetting::SetValue(const char* value)
{
    valueId = -1;
    renderFX->SetText(gameSettingValuePath, value, true);
}

void Widgets::GameSetting::SetTitle(const char* title)
{
    if (title)
        renderFX->SetText(gameSettingTitlePath, title, true);
}

// The selectable HUD modes and their text ids, in menu order.
const Widgets::ControlChoice Widgets::Controls::s_choiceSteerings[3] = {
    { 0x80000, 0x1022 },
    { 0x800000, 0x1021 },
    { 2, 0x101f },
};
const Widgets::ControlChoice Widgets::Controls::s_choiceThrottles[2] = {
    { 0x70000, 0x1022 },
    { 0xc004, 0x1023 },
};

// Throttle mode 0x300008 is shown as 0xc004.
void Widgets::Controls::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    Application::GetInstance();
    if (selectedSteering == -1) {
        const int steering = CHudManager::s_hudManager->steeringMode;
        for (int i = 0; i < 3; ++i) {
            if (s_choiceSteerings[i].value == steering) {
                selectedSteering = i;
                break;
            }
        }
    }
    if (selectedThrottle == -1) {
        int mode = CHudManager::s_hudManager->throttleMode;
        if (mode == 0x300008)
            mode = 0xc004;
        const int throttle = mode;
        for (int i = 0; i < 2; ++i) {
            if (s_choiceThrottles[i].value == throttle) {
                selectedThrottle = i;
                break;
            }
        }
    }

    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->SetText(controlsSteeringTitle, strings->getString(0x101f), true);
    renderFX->SetText(controlsSteeringValue, strings->getString(s_choiceSteerings[selectedSteering].textId), true);
    renderFX->SetText(controlsThrottleTitle, strings->getString(0x1020), true);
    renderFX->SetText(controlsThrottleValue, strings->getString(s_choiceThrottles[selectedThrottle].textId), true);
}

void Widgets::DemoBuy::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->SetText(demoBuyConfirmText, strings->getString(0x1089), true);
    renderFX->SetText(demoBuyBackText, strings->getString(0x102c), true);
    renderFX->SetText(demoBuyDescription0, strings->getString(0x108b), true);
    renderFX->SetText(demoBuyDescription1, strings->getString(0x108c), true);
}

void Widgets::Confirm::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    char name[128];
    if (GetMessageId() != -1) {
        sprintf(name, confirmMessageFormat, GetName());
        renderFX->SetText(name, strings->getString(GetMessageId()), true);
    }
    sprintf(name, confirmYesFormat, GetName());
    renderFX->SetText(name, strings->getString(0x102e), true);
    sprintf(name, confirmNoFormat, GetName());
    renderFX->SetText(name, strings->getString(0x102f), true);
}

void Widgets::Achievement::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->SetText(achievementLabelPath, strings->getString(TEXT_ACHIEVEMENT), true);
    renderFX->SetText(achievementNamePath, strings->getString(titleId), true);
}

void Widgets::Title::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    if (textId != -1) {
        StringManager* strings = Application::GetInstance()->GetStringManager();
        renderFX->SetText(titleTextPath, strings->getString(textId), true);
    }
}

// Defined here and not at its address (0x35f3a4). The first function with a loop that GCC compiles also sets up the costs
// of the induction variable pass, which numbers the GOT register before "this" and changes the registers of this
// function. In retail another function came first. GCC compiles this group in reverse order of definition.
void Widgets::IGMenu::UpdateLocalization()
{
    char name[128];
    MenuWidget::UpdateLocalization();
    MenuManager* manager = MenuManager::getInstance();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    const char* title = titleTextId == -1 ? emptyText : strings->getString(titleTextId);
    manager->setMenuFXText(igMenuTitleText, title, true, false);

    for (int i = 0; i < 5; ++i) {
        if (buttons[i].textId != -1) {
            sprintf(name, igMenuButtonTextFormat, i);
            const char* text = strings->getString(buttons[i].textId);
            manager->setMenuFXText(name, text, true, false);
        }
    }
    const char* backText = strings->getString(backButtonTextId);
    manager->setMenuFXText(igMenuBackTextPath, backText, true, false);
    manager->clearFocus();
}

void Widgets::MapLegend::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    MenuManager::getInstance();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    for (int row = 0; row < 8; ++row) {
        if (textIds[row] != -1) {
            char name[128];
            sprintf(name, mapLegendRowLabelFormat, row);
            renderFX->SetText(name, strings->getString(textIds[row]), true);
        }
    }
    renderFX->SetText(mapLegendButtonText, strings->getString(TEXT_LEGEND), true);
}

void Widgets::Objective::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    MenuManager::getInstance();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    if (objectiveText != -1)
        renderFX->SetText(objectiveTextPath, strings->getString(objectiveText), true);
    renderFX->SetText(objectiveButtonText, strings->getString(0x103d), true);
}

void Widgets::Shop::OnEvent(RenderFX::Event& event)
{
    if (event.type == 6) {
        const char* name = event.characterName;
        if (strstr(name, shopItemButtonName)) {
            selectedItem = static_cast<signed char>(name[7]) - '0';
            if (listener)
                listener->Notify(this, 1);
            event.consumed = true;
        }
    }
}

void Widgets::Corruption::OnEvent(RenderFX::Event& event)
{
    if (event.type == 6 && strcmp(event.characterName, corruptButtonName) == 0) {
        if (listener)
            listener->Notify(this, 1);
        event.consumed = true;
    }
}

void Widgets::MainMenu::OnEvent(RenderFX::Event& event)
{
    MenuWidget::OnEvent(event);
    MenuManager* manager = MenuManager::getInstance();
    switch (event.type) {
    case 6: {
        if (strstr(event.characterName, mainExitButton)) {
            Menus::Dialog* confirm = reinterpret_cast<Menus::Dialog*>(manager->getState(confirmMenuName));
            confirm->SetMessage(0x1024);
            reinterpret_cast<Menus::ConfirmFlags*>(confirm)->exitOnConfirm = true;
            manager->push(confirmMenuName, false);
        }
        const char* name = event.characterName;
        if (strstr(name, mainButtonPrefix)) {
            MenuManager::s_canRelease = true;
            pressedButton = event.characterName[7] - '0';
            if (buttons[pressedButton].enabled) {
                if (listener)
                    listener->Notify(this, 1);
            } else {
                SoundManager::getInstance()->fireAndForget(94, 0, false, 0);
            }
            event.consumed = true;
        } else if (strcmp(name, mainGLLiveButton) == 0) {
            MenuManager::s_canRelease = true;
            if (listener)
                listener->Notify(this, 3);
            event.consumed = true;
        } else if (strcmp(name, mainMoreButton) == 0) {
            MenuManager::s_canRelease = true;
            if (listener)
                listener->Notify(this, 4);
            event.consumed = true;
        }
        break;
    }
    case 8: {
        const char* name = event.characterName;
        if (strstr(name, mainButtonPrefix)) {
            MenuManager::s_waitForRelease = true;
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
        } else if (strcmp(name, mainGLLiveButton) == 0 || strcmp(name, mainMoreButton) == 0) {
            MenuManager::s_waitForRelease = true;
        }
        break;
    }
    }
}

void Widgets::Arrows::OnEvent(RenderFX::Event& event)
{
    MenuWidget::OnEvent(event);
    switch (event.type) {
    case 6: {
        const char* name = event.characterName;
        if (strcmp(name, arrowLeftLabel) == 0) {
            if (!MenuManager::s_swipeAction) {
                SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
                if (pageCount > 0) {
                    --currentPage;
                    if (currentPage < 0)
                        currentPage = pageCount - 1;
                }
                event.consumed = true;
            }
        } else if (strcmp(name, arrowRightLabel) == 0) {
            if (!MenuManager::s_swipeAction) {
                SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
                if (pageCount > 0)
                    currentPage = (currentPage + 1) % pageCount;
                event.consumed = true;
            }
        }
        if (event.consumed) {
            UpdateLocalization();
            if (listener)
                listener->Notify(this, 1);
        }
        break;
    }
    }
}

void Widgets::Arrows::SetCurrentPage(bool previous)
{
    if (previous) {
        if (pageCount > 1)
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
        if (pageCount > 0) {
            --currentPage;
            if (currentPage < 0)
                currentPage = pageCount - 1;
        }
    } else {
        if (pageCount > 1)
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
        if (pageCount > 0)
            currentPage = (currentPage + 1) % pageCount;
    }
}

void Widgets::IGMenu::SetButtonInfo(eButton button, int textId, bool enabled)
{
    buttons[button].textId = textId;
    buttons[button].enabled = enabled;
    char path[64];
    sprintf(path, igMenuButtonPathFormat, button);
    renderFX->SetEnabled(path, enabled);
}

void Widgets::MainMenu::SetButtonInfo(eButton button, int id, bool enabled, bool show)
{
    buttons[button].textId = id;
    buttons[button].enabled = enabled;
    char name[64];
    sprintf(name, mainMenuButtonFormat, button);
    renderFX->SetEnabled(name, enabled);
    renderFX->SetVisible(name, show);
}

void Widgets::GameSetting::HideButtonOk()
{
    renderFX->SetVisible(gameSettingOkPath, false);
}

void Widgets::GameSetting::ShowButtonOk()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->SetVisible(gameSettingOkPath, true);
    renderFX->SetText(gameSettingOkTextPath, strings->getString(TEXT_OK), true);
}

void Widgets::GameSetting::HideSelection()
{
    renderFX->SetVisible(gameSettingLeftButton, false);
    renderFX->SetVisible(gameSettingRightButton, false);
    renderFX->SetVisible(gameSettingValuePath, false);
    renderFX->SetVisible(gameSettingSelectionBackground, false);
}

void Widgets::GameSetting::ShowSelection()
{
    renderFX->SetVisible(gameSettingLeftButton, true);
    renderFX->SetVisible(gameSettingRightButton, true);
    renderFX->SetVisible(gameSettingValuePath, true);
    renderFX->SetVisible(gameSettingSelectionBackground, true);
}

void Widgets::IGMenu::HideButtons()
{
    char path[64];
    for (int index = 0; index < 5; ++index) {
        sprintf(path, igMenuButtonPathFormat, index);
        renderFX->SetVisible(path, false);
    }
}

void Widgets::IGMenu::ShowButtons()
{
    char path[64];
    for (int index = 0; index < 5; ++index) {
        sprintf(path, igMenuButtonPathFormat, index);
        renderFX->SetVisible(path, true);
    }
}

void Widgets::Achievements::Reset()
{
    page = count;
    renderFX->GotoFrame(animation, 0, true);
}

void Widgets::About::SetStringIDs(int title, int text)
{
    endPage = text;
    firstPage = title;
    page = 0;
    renderFX->GotoFrame(animation, 0, true);
}

void Widgets::Statistics::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    MenuManager* menu = MenuManager::getInstance();
    const AchievementManager* achievements = AchievementManager::s_achievementManager;
    for (int row = 0; row < 7; ++row) {
        char name[128];
        int index = (row + firstRow) % (statisticCount + 4);
        if (index < 0)
            index += statisticCount + 4;
        if (index < statisticCount) {
            const AchievementManager::Stat* stat = achievements->getStatFromID(statisticIds[index]);
            sprintf(name, statisticsEntryFormat, row * 2);
            menu->setMenuFXText(name, strings->getString(stat->nameId), true, false);
            sprintf(name, statisticsEntryFormat, row * 2 + 1);
            char value[32];
            menu->setMenuFXText(name, stat->formatString(value), true, false);
        } else {
            sprintf(name, statisticsEntryFormat, row * 2);
            menu->setMenuFXText(name, emptyText, false, false);
            sprintf(name, statisticsEntryFormat, row * 2 + 1);
            menu->setMenuFXText(name, emptyText, false, false);
        }
    }
}

void Widgets::Statistics::OnEvent(RenderFX::Event& event)
{
    if (strcmp(event.characterName, scrollButtonName) != 0)
        return;
    MenuManager::s_waitForRelease = true;
    switch (event.type) {
    case 5: {
        const gameswf::matrix matrix = event.character->get_world_matrix();
        const float x = event.position.x;
        const float y = event.position.y;
        const gameswf::point input(x, y);
        gameswf::point point;
        matrix.transform(&point, input);
        if (dragFrame == -1) {
            const int currentFrame = animation->get_current_frame();
            dragFrame = static_cast<int>(point.y / 20.0f + currentFrame);
            dragRow = firstRow - 1;
        }
        const int frameOffset = static_cast<int>(dragFrame + point.y / -20.0f);
        int rowOffset = frameOffset / 36;
        if (frameOffset < 0)
            --rowOffset;
        const int newRow = statisticCount ? (dragRow + rowOffset) % (statisticCount + 4) : 0;
        if (firstRow != newRow) {
            firstRow = newRow;
            if (newRow < 0)
                firstRow = (statisticCount + 4) + newRow;
            UpdateLocalization();
        }
        if (frameOffset < 0) {
            const int remainder = frameOffset % 36;
            frame = 35 - (remainder < 0 ? -remainder : remainder);
        } else {
            frame = frameOffset % 36;
        }
        renderFX->GotoFrame(animation, frame, false);
        break;
    }
    case 6:
        MenuManager::getInstance()->clearFocus();
    case 1:
        if (animation->get_play_state() != 0)
            renderFX->GotoFrame(animation, frame, true);
        dragFrame = -1;
        firstRow = statisticCount ? (firstRow + (event.type != 6)) % (statisticCount + 4) : 0;
        MenuManager::s_canRelease = true;
        break;
    }
    event.consumed = true;
}

void Widgets::Achievements::OnEvent(RenderFX::Event& event)
{
    if (strcmp(event.characterName, scrollButtonName) != 0)
        return;
    MenuManager::s_waitForRelease = true;
    switch (event.type) {
    case 5: {
        const gameswf::matrix matrix = event.character->get_world_matrix();
        const float x = event.position.x;
        const float y = event.position.y;
        const gameswf::point input(x, y);
        gameswf::point point;
        matrix.transform(&point, input);
        if (dragFrame == -1) {
            const int currentFrame = animation->get_current_frame();
            dragFrame = static_cast<int>(point.y / 20.0f + currentFrame);
            dragPage = page - 1;
        }
        const int frameOffset = static_cast<int>(dragFrame + point.y / -20.0f);
        int pageOffset = frameOffset / 70;
        if (frameOffset < 0)
            --pageOffset;
        const int newPage = count ? (dragPage + pageOffset) % (count + 2) : 0;
        if (page != newPage) {
            page = newPage;
            if (newPage < 0)
                page = (count + 2) + newPage;
            UpdateLocalization();
        }
        if (frameOffset < 0) {
            const int remainder = frameOffset % 70;
            frame = 69 - (remainder < 0 ? -remainder : remainder);
        } else {
            frame = frameOffset % 70;
        }
        renderFX->GotoFrame(animation, frame, false);
        break;
    }
    case 6:
        MenuManager::getInstance()->clearFocus();
    case 1:
        if (animation->get_play_state() != 0)
            renderFX->GotoFrame(animation, frame, true);
        dragFrame = -1;
        page = count ? (page + (event.type != 6)) % (count + 2) : 0;
        MenuManager::s_canRelease = true;
        break;
    }
    event.consumed = true;
}

MenuWidget::MenuWidget(const char* name)
    : character(0), renderFX(MenuManager::getInstance()->renderFX), listener(0),
      visible(false), enabled(true)
{
    character = MenuManager::getInstance()->renderFX->Find(name);
    if (character)
        character->m_visible = visible;
}

Widgets::MainMenu::MainMenu()
    : MenuWidget(widgetMainMenuName), pressedButton(None)
{
    for (int i = 0; i < 4; ++i) {
        buttons[i].textId = -1;
        buttons[i].enabled = true;
    }
    renderFX->SetVisible(widgetMainMenuTwitterName, false);
}

Widgets::Help::Help() : MenuWidget(widgetHelpName), textId(-1)
{
}

Widgets::GameSetting::GameSetting() : MenuWidget(widgetGameSettingName), titleId(-1), valueId(-1)
{
}

Widgets::Language::Language() : MenuWidget(widgetLanguageName), selected(0)
{
}

Widgets::Corruption::Corruption() : MenuWidget(widgetCorruptionName), wantedLevel(0)
{
}

Widgets::Controls::Controls() : MenuWidget(widgetControlsName), selectedSteering(-1), selectedThrottle(-1)
{
}

Widgets::Volumes::Volumes() : MenuWidget(widgetVolumesName), playlist(-2)
{
}

Widgets::Shop::Shop() : MenuWidget(widgetShopName), selectedItem(-1), availabilityText(0x1040)
{
}

Widgets::BackgroundDemoBuy::BackgroundDemoBuy() : MenuWidget(widgetBGMainName)
{
}

Widgets::DemoBuy::DemoBuy() : MenuWidget(widgetBuyName)
{
}

Widgets::Mission::Mission() : MenuWidget(widgetMissionName), script(0), startedScript(0)
{
}

Widgets::Money::Money() : MenuWidget(widgetMoneyName)
{
}

Widgets::Arrows::Arrows() : MenuWidget(widgetArrowsName), pageCount(0), currentPage(0)
{
}

Widgets::MapLegend::MapLegend()
    : MenuWidget(widgetMapLegendName), expanded(false)
{
    textIds[0] = 0x1066;
    textIds[1] = 0x1065;
    textIds[2] = 0x105e;
    textIds[3] = 0x1060;
    textIds[4] = 0x1061;
    textIds[5] = 0x1064;
    textIds[6] = 0x1063;
    textIds[7] = 0x1062;
}

Widgets::Objective::Objective() : MenuWidget(widgetObjectiveName), objectiveText(-1), opened(false)
{
}

Widgets::IGMenu::IGMenu()
    : MenuWidget(widgetIGMenuName), titleTextId(-1), backButtonTextId(-1), activeButton(5)
{
    for (int i = 0; i < 5; ++i) {
        buttons[i].textId = -1;
        buttons[i].enabled = true;
    }
}

Widgets::BlackBox::BlackBox() : MenuWidget(widgetBlackBoxName), state(Thin)
{
}

Widgets::Dialog::Dialog(const char* name) : MenuWidget(name)
{
}

Widgets::Confirm::Confirm(const char* name) : Dialog(name)
{
}

Widgets::ConfirmPayment::ConfirmPayment() : Confirm(widgetConfirmName), price(0)
{
}

Widgets::Achievement::Achievement() : MenuWidget(widgetAchievementName), titleId(-1)
{
}

Widgets::Tutorial::Tutorial(const char* name)
    : MenuWidget(name), step(-1), elapsed(0), unknown28(0), frame(75), cursorPressed(false),
      textHeight(0)
{
}

Widgets::BlockingTutorial::BlockingTutorial() : Tutorial(widgetTutoBlockName)
{
    frame = 89;
}

Widgets::ContentBox::ContentBox() : MenuWidget(widgetContentBoxName)
{
}

Widgets::Title::Title() : MenuWidget(widgetTitleName), textId(-1)
{
}

Widgets::BackgroundMainMenu::BackgroundMainMenu() : MenuWidget(widgetBGMainName)
{
}

Widgets::BlackTopBar::BlackTopBar() : MenuWidget(topBarName)
{
}

Widgets::BackgroundInGame::BackgroundInGame() : MenuWidget(widgetBGName)
{
}

Widgets::Statistics::Statistics()
    : MenuWidget(widgetStatisticsName), firstRow(0), dragFrame(-1),
      dragRow(0), frame(0), animation(0), statisticCount(0)
{
    memset(statisticIds, -1, sizeof(statisticIds));
    animation = renderFX->Find(widgetStatisticsAnimation);
    renderFX->GotoFrame(animation, 0, false);
}

Widgets::Achievements::Achievements()
    : MenuWidget(widgetAchievementsName), page(0), dragFrame(-1),
      dragPage(0), frame(0), category(-1), animation(0), count(0)
{
    animation = renderFX->Find(widgetAchievementsAnimation);
    renderFX->GotoFrame(animation, 0, false);
}

Widgets::About::About()
    : MenuWidget(aboutWidgetName), page(0), dragFrame(-1), dragPage(0), frame(0), animation(0)
{
    char name[64];
    for (int index = 0; index < 12; ++index) {
        sprintf(name, aboutCreditFormat, index);
        texts[index] = renderFX->Find(name);
        textValues[index] = 0;
    }
    selectedValue = 0;
}

void Widgets::Achievements::SetCategory(int category)
{
    const int achievementCount = AchievementManager::getAchievementCount();
    this->category = category;
    count = 0;
    for (int id = 0; id < achievementCount; ++id) {
        if (this->category == AchievementManager::s_achievementManager->getAchievementFromID(id)->category)
            achievementIds[count++] = id;
    }
    page = count;
}

void Widgets::Help::SetIcon(const char* icon)
{
    renderFX->GotoFrame(helpIconPath, icon, false);
}

void Widgets::Shop::SetItem(int index, int textId, int price, const char* icon, int state)
{
    if (static_cast<unsigned int>(index) < 4) {
        items[index].textId = textId;
        items[index].price = price;
        items[index].flags = state;
        if (icon) {
            char name[64];
            sprintf(name, shopItemIconFormat, index);
            renderFX->GotoFrame(name, icon, false);
        }
    }
}

void Widgets::IGMenu::GoToFrame(const char* label)
{
    renderFX->GotoFrame(igMenuButtonGroupPath, label, false);
}

void Widgets::Achievement::SetIcon(const char* icon)
{
    renderFX->GotoFrame(achievementIconPath, icon, false);
}

void Widgets::Achievements::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    MenuManager* menu = MenuManager::getInstance();
    const AchievementManager* achievements = AchievementManager::s_achievementManager;
    char path[128];
    char description[512];

    for (int row = 0; row < 4; ++row) {
        int index = (page + row) % (count + 2);
        if (index < 0)
            index += count + 2;

        if (index < count) {
            const AchievementManager::Achievement* entry =
                achievements->getAchievementFromID(achievementIds[index]);
            sprintf(path, achievementsTitlePath, row);
            menu->setMenuFXText(path, strings->getString(entry->titleId), true, false);

            sprintf(path, achievementsDescriptionPath, row);
            if (entry->flags & 2u) {
                sprintf(description, achievementsCompletedFormat, strings->getString(entry->descriptionId));
                menu->setMenuFXText(path, description, true, false);
            } else {
                menu->setMenuFXText(path, strings->getString(entry->descriptionId), true, false);
            }

            sprintf(path, achievementsIconPath, row);
            renderFX->SetVisible(path, true);
            renderFX->GotoFrame(path, entry->flags & 2u ? achievementsUnlockedFrame : achievementsLockedFrame,
                                false);
            sprintf(path, achievementsEntryPath, row);
            renderFX->InvokeASCallback(path, updateLayoutCallback, 0, 0);
        } else {
            sprintf(path, achievementsTitlePath, row);
            menu->setMenuFXText(path, emptyText, false, false);
            sprintf(path, achievementsDescriptionPath, row);
            menu->setMenuFXText(path, emptyText, false, false);
            sprintf(path, achievementsIconPath, row);
            renderFX->SetVisible(path, false);
        }
    }
}

void Widgets::About::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    MenuManager* menu = MenuManager::getInstance();
    for (int i = 0; i < 12; ++i) {
        char buffer[512];
        const int pageCount = endPage - firstPage;
        int index = (page + i) % pageCount;
        if (index < 0)
            index += pageCount;
        const char* text = strings->getString(firstPage + index);
        if (StringManager::isURL(text)) {
            buffer[0] = 0;
        } else {
            textValues[i] = 0;
            strcpy(buffer, text);
        }
        char* token = strstr(buffer, aboutVersionToken);
        if (token) {
            buffer[token - buffer] = 0;
            char version[16];
            sprintf(version, aboutVersionFormat, 3, 1, 6);
            strcat(buffer, version);
        }
        menu->setMenuFXText(texts[i], buffer, true, false);
    }
}

void Widgets::About::OnEvent(RenderFX::Event& event)
{
    if (strcmp(event.characterName, aboutTextButtonName) != 0)
        return;
    MenuManager::s_waitForRelease = true;
    switch (event.type) {
    case 5: {
        dragging = true;
        const gameswf::matrix matrix = event.character->get_world_matrix();
        const float x = event.position.x;
        const float y = event.position.y;
        const gameswf::point input(x, y);
        gameswf::point point;
        matrix.transform(&point, input);
        if (dragFrame == -1) {
            const int currentFrame = animation->get_current_frame();
            dragFrame = static_cast<int>(point.y / 20.0f + currentFrame);
            dragPage = page - 1;
        }
        const int frameOffset = static_cast<int>(dragFrame + point.y / -20.0f);
        int pageOffset = frameOffset / 20;
        if (frameOffset < 0)
            --pageOffset;
        const int newPage = (dragPage + pageOffset) % (endPage - firstPage);
        if (page != newPage) {
            page = newPage;
            if (newPage < 0)
                page = (endPage - firstPage) + newPage;
            UpdateLocalization();
        }
        if (frameOffset < 0) {
            const int remainder = frameOffset % 20;
            frame = 19 - (remainder < 0 ? -remainder : remainder);
        } else {
            frame = frameOffset % 20;
        }
        renderFX->GotoFrame(animation, frame, false);
        break;
    }
    case 6:
        if (dragging) {
            dragging = false;
        } else {
            gameswf::rect bound;
            event.character->get_bound(&bound);
            const int line = static_cast<int>(event.position.y / (bound.yMax - bound.yMin) * 11.0f);
            renderFX->GetText(texts[line]);
            if (textValues[line]) {
                selectedValue = textValues[line];
                listener->Notify(this, 1);
            }
        }
        MenuManager::getInstance()->clearFocus();
    case 1:
        if (animation->get_play_state() != 0)
            renderFX->GotoFrame(animation, frame, true);
        dragFrame = -1;
        page = (page + (event.type != 6)) % (endPage - firstPage);
        MenuManager::s_canRelease = true;
        break;
    }
    event.consumed = true;
}

void Widgets::GameSetting::OnEvent(RenderFX::Event& event)
{
    MenuWidget::OnEvent(event);
    if (listener) switch (event.type) {
    case 6: {
        const char* name = event.characterName;
        if (strcmp(name, leftButtonName) == 0) {
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
            listener->Notify(this, 2);
            event.consumed = true;
        } else if (strcmp(name, rightButtonName) == 0) {
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
            listener->Notify(this, 3);
            event.consumed = true;
        } else if (strcmp(name, okButtonName) == 0) {
            if (!MenuManager::s_swipeAction) {
                SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
                listener->Notify(this, 1);
                MenuManager::getInstance()->updateLocalization();
                event.consumed = true;
            }
        }
        break;
    }
    }
}

void Widgets::Language::OnEvent(RenderFX::Event& event)
{
    switch (event.type) {
    case 6: {
        int oldSelection = selected;
        const char* button = event.characterName;
        if (strcmp(okButtonName, button) == 0) {
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            const int current = Application::GetInstance()->GetStringManager()->language;
            if (selected != current) {
                MenuManager* manager = MenuManager::getInstance();
                StringManager* strings = Application::GetInstance()->GetStringManager();
                strings->loadPack(selected);
                strings->switchPack(selected);
                if (StringManager::isAsian(selected)
                    || StringManager::isAsian(selected) != StringManager::isAsian(current)) {
                    manager->enableAsianFont(StringManager::isAsian(selected));
                    manager->preloadGlyphs(true);
                }
                Preferences preferences;
                preferences.SampleAndSave(Preferences::GetDefaultFilename());
            }
            MenuManager::getInstance()->updateLocalization();
            event.consumed = true;
        } else if (strcmp(leftButtonName, button) == 0) {
            selected = oldSelection - 1;
            if (selected == 6)
                selected = 5;
            if (selected < 0)
                selected = 7;
            event.consumed = true;
        } else if (strcmp(rightButtonName, button) == 0) {
            selected = (oldSelection + 1) & 7;
            if (selected == 6)
                selected = 7;
            event.consumed = true;
        }
        if (selected != oldSelection) {
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
            UpdateLocalization();
        }
        break;
    }
    }
}

void Widgets::Title::SetIcon(const char* icon)
{
    if (icon)
        renderFX->GotoFrame(titleIconPath, icon, false);
    else
        renderFX->GotoFrame(titleIconPath, 0, false);
}

void Widgets::Corruption::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->GotoFrame(corruptionBadgeGroup, wantedLevel, false);
    renderFX->SetVisible(corruptionTitle, wantedLevel != 0);
    renderFX->SetVisible(corruptionSlashField, wantedLevel != 0);
    renderFX->SetVisible(corruptionPrice, wantedLevel != 0);
    renderFX->SetVisible(corruptionValue, wantedLevel != 0);
    renderFX->SetVisible(corruptionPerBadge, wantedLevel != 0);
    renderFX->SetEnabled(corruptionButton, wantedLevel != 0);
    renderFX->SetText(corruptionButtonText, strings->getString(0x105a), true);
    renderFX->SetVisible(corruptionNoWantedLevel, wantedLevel == 0);
    if (wantedLevel == 0) {
        renderFX->SetText(corruptionNoWantedLevel, strings->getString(0x1057), true);
    } else {
        Player* player = Player::s_player;
        const bool canAfford = player->isRichAsCroesus() || player->cash >= 5000;
        renderFX->SetText(corruptionTitle, strings->getString(0x1056), true);
        renderFX->SetText(corruptionSlashField, corruptionSlash, true);
        renderFX->SetEnabled(corruptionButton, canAfford);
        renderFX->SetText(corruptionPrice, strings->getString(0x1058), true);
        renderFX->SetText(corruptionPerBadge, strings->getString(0x1059), true);
        renderFX->SetText(corruptionValue, strings->formatAmount(5000, true, true), true);
    }
}

void Widgets::Shop::UpdateLocalization()
{
    char name[128];
    StringManager* strings = Application::GetInstance()->GetStringManager();
    for (int i = 0; i < 4; ++i) {
        Item& item = items[i];
        sprintf(name, shopButtonPath, i);
        renderFX->SetVisible(name, item.flags & 4);
        if (item.flags & 4) {
            sprintf(name, shopNamePath, i);
            renderFX->SetText(name, item.textId == -1 ? emptyText : strings->getString(item.textId), true);
            sprintf(name, shopPricePath, i);
            renderFX->SetText(name, strings->formatAmount(item.price, true, true), true);
            sprintf(name, shopButtonPath, i);
            renderFX->SetEnabled(name, item.flags & 1);
            sprintf(name, shopAvailabilityPath, i);
            renderFX->SetText(name, availabilityText == -1 || (item.flags & 2)
                ? emptyText : strings->getString(availabilityText), true);
        }
    }
}

void Widgets::Money::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->SetText(moneyLabelPath, strings->getString(0x1067), true);
    renderFX->SetText(moneyAmountPath, strings->formatAmount(Player::s_player->cash, true, true), true);
}

void Widgets::ConfirmPayment::UpdateLocalization()
{
    Confirm::UpdateLocalization();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    const int id = GetMessageId();
    const char* message = id == -1 ? emptyText : strings->getString(id);
    char text[1024];
    sprintf(text, confirmPaymentFormat, message, strings->formatAmount(price, true, true));
    renderFX->SetText(confirmPaymentMessagePath, text, true);
}

void Widgets::Controls::OnEvent(RenderFX::Event& event)
{
    switch (event.type) {
    case 6: {
        Application::GetInstance();
        const char* button = event.characterName;
        int direction;
        if (strcmp(button, rightButtonName) == 0)
            direction = 1;
        else if (strcmp(button, leftButtonName) == 0)
            direction = -1;
        else
            direction = 0;

        if (direction)
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
        const char* path = event.GetCharacterPath();
        if (strstr(path, controlsSteeringPart)) {
            selectedSteering += direction;
            if (selectedSteering < 0)
                selectedSteering = 2;
            else
                selectedSteering %= 3;
            CHudManager::s_hudManager->setSteeringMode(static_cast<CHudManager::SteeringMode>(s_choiceSteerings[selectedSteering].value));
        } else if (strstr(path, controlsThrottlePart)) {
            selectedThrottle += direction;
            if (selectedThrottle < 0)
                selectedThrottle = 1;
            else
                selectedThrottle %= 2;
            CHudManager::s_hudManager->setThrottleMode(static_cast<CHudManager::ThrottleMode>(s_choiceThrottles[selectedThrottle].value));
        }
        event.consumed = true;
        break;
    }
    }

    if (event.consumed) {
        Preferences preferences;
        preferences.SampleAndSave(Preferences::GetDefaultFilename());
        UpdateLocalization();
    }
}

void Widgets::Dialog::OnEvent(RenderFX::Event& event)
{
    MenuWidget::OnEvent(event);
    switch (event.type) {
    case 6: {
        char name[128];
        sprintf(name, partFormat, character->get_name().c_str(), dialogButtonPart);
        if (strstr(event.GetCharacterPath(), name) == event.GetCharacterPath()) {
            const char* button = event.characterName;
            if (strcmp(button, okButtonName) == 0)
                pressedButton = 0;
            else if (strcmp(button, dialogOpenButton) == 0)
                pressedButton = 1;
            else if (strcmp(button, dialogSaveButton) == 0)
                pressedButton = 2;
            else if (strcmp(button, dialogCancelButton) == 0)
                pressedButton = 3;
            else if (strcmp(button, closeButtonName) == 0)
                pressedButton = 4;
            else if (strcmp(button, dialogDiscardButton) == 0)
                pressedButton = 5;
            else if (strcmp(button, dialogApplyButton) == 0)
                pressedButton = 6;
            else if (strcmp(button, dialogResetButton) == 0)
                pressedButton = 7;
            else if (strcmp(button, dialogRestoreDefaultsButton) == 0)
                pressedButton = 8;
            else if (strcmp(button, dialogHelpButton) == 0)
                pressedButton = 9;
            else if (strcmp(button, dialogSaveAllButton) == 0)
                pressedButton = 10;
            else if (strcmp(button, dialogYesButton) == 0)
                pressedButton = 11;
            else if (strcmp(button, dialogYesToAllButton) == 0)
                pressedButton = 12;
            else if (strcmp(button, dialogNoButton) == 0)
                pressedButton = 13;
            else if (strcmp(button, dialogNoToAllButton) == 0)
                pressedButton = 14;
            else if (strcmp(button, dialogAbortButton) == 0)
                pressedButton = 15;
            else if (strcmp(button, dialogRetryButton) == 0)
                pressedButton = 16;
            else if (strcmp(button, dialogIgnoreButton) == 0)
                pressedButton = 17;
            if (listener)
                listener->Notify(this, 1);
            event.consumed = true;
        }
        break;
    }
    }
}

void Widgets::Arrows::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    renderFX->FormatText(arrowsTextPath, arrowsPageFormat, currentPage + 1, pageCount);
}

void Widgets::Volumes::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    SoundManager::getInstance()->getSfxVolume();
    const float sfx = SoundManager::getInstance()->getSfxVolume();
    const float vfx = SoundManager::getInstance()->getVfxVolume();
    const float music = SoundManager::getInstance()->getMusicVolume();

    renderFX->SetText(volumesSfxText, strings->getString(0x1019), true);
    renderFX->GotoFrame(volumesSfxSlider, static_cast<int>(sfx * 19.0f), false);
    renderFX->GotoFrame(volumesSfxMute, sfx ? muteOn : muteOff, false);
    renderFX->FormatText(volumesSfxValue, numberFormat, static_cast<int>(sfx * 100.0f));

    renderFX->SetText(volumesVfxText, strings->getString(0x101a), true);
    renderFX->GotoFrame(volumesVfxSlider, static_cast<int>(vfx * 19.0f), false);
    renderFX->GotoFrame(volumesVfxMute, vfx ? muteOn : muteOff, false);
    renderFX->FormatText(volumesVfxValue, numberFormat, static_cast<int>(vfx * 100.0f));

    renderFX->SetText(volumesMusicText, strings->getString(0x1018), true);
    renderFX->GotoFrame(volumesMusicSlider, static_cast<int>(music * 19.0f), false);
    renderFX->GotoFrame(volumesMusicMute, music ? muteOn : muteOff, false);
    renderFX->FormatText(volumesMusicValue, numberFormat, static_cast<int>(music * 100.0f));

    renderFX->SetText(volumesPlaylistTitle, strings->getString(0x101b), true);
    char formatted[256];
    char playlistName[128];
    if (s_playlist == -2) {
        strcpy(playlistName, strings->getString(0x101c));
    } else if (s_playlist == -1) {
        strcpy(playlistName, strings->getString(0x101d));
    } else {
        SoundManager::getInstance()->getPlaylistName(s_playlist, playlistName);
        const gameswf::tu_string name(playlistName);
        if (name.utf8_length() > 20) {
            const gameswf::tu_string shortened = name.utf8_substring(0, 17);
            strcpy(playlistName, shortened.c_str());
            int end = strlen(playlistName);
            if (playlistName[end - 1] == ' ')
                --end;
            playlistName[end++] = '.';
            playlistName[end++] = '.';
            playlistName[end++] = '.';
            playlistName[end] = 0;
        }
    }
    sprintf(formatted, volumesPlaylistFormat, playlistName);
    renderFX->SetText(volumesPlaylistValue, formatted, true);
}

void Widgets::DemoBuy::OnEvent(RenderFX::Event& event)
{
    if (event.type == 6) {
        const char* name = event.characterName;
        if (strcmp(name, buyButtonName) == 0) {
            event.consumed = true;
        } else if (strcmp(name, backButtonName) == 0) {
            MenuManager::getInstance()->pop(true);
        }
    }
}

enum { MISSION_TEXT_NONE = 0x1054 };

void Widgets::Mission::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    ::Mission* missions = StoryManager::getInstance()->currentMission;
    const bool abortable = missions->getState() == 4;
    renderFX->SetVisible(missionMessagePath, false);
    SaveGame save;
    missions->getState();

    Structs::Mission* data = 0;
    int startTextId;
    if (save.MiniSaveExists() && script == save.GetMiniSave()->script) {
        data = missions->mission(save.GetMiniSave()->script->getMissionID());
        startTextId = 0x1046;
    } else if (startedScript == script && script
               && (missions->failureCount() > 0 || missions->getState() == 4)) {
        data = missions->mission(script->getMissionID());
        startTextId = 0x1044;
    } else {
        if (script)
            data = missions->mission(script->getMissionID());
        startTextId = 0x1043;
    }

    int objectiveId = MISSION_TEXT_NONE;
    int locationId = MISSION_TEXT_NONE;
    int cashReward = 0;
    int typeId = MISSION_TEXT_NONE;
    const char* npcIcon = emptyText;
    if (data) {
        renderFX->SetEnabled(missionStartPath, true);
        objectiveId = data->objectiveId;
        locationId = data->locationId;
        cashReward = data->cashReward;
        typeId = data->typeId;
        npcIcon = data->npcIcon;
    }
    available = objectiveId != MISSION_TEXT_NONE;

    renderFX->SetVisible(missionAbortPath, abortable);
    renderFX->SetVisible(missionStartPath, available);
    renderFX->SetVisible(missionIconPath, available);
    renderFX->SetVisible(missionObjectivePath, available);
    renderFX->SetVisible(missionObjectivePath, available);
    if (available) {
        renderFX->SetText(missionStartTextPath, strings->getString(startTextId), true);
        renderFX->SetText(missionAbortTextPath, strings->getString(0x1045), true);
        renderFX->SetText(missionObjectivePath, strings->getString(objectiveId), true);
        renderFX->SetText(missionLocationTitlePath, strings->getString(0x1047), true);
        renderFX->SetVisible(missionLocationTitlePath, true);
        renderFX->SetVisible(missionLocationValuePath, true);
        renderFX->SetText(missionLocationValuePath, strings->getString(locationId), true);
        renderFX->SetVisible(missionTypeTitlePath, true);
        renderFX->SetText(missionTypeTitlePath, strings->getString(0x1048), true);
        renderFX->SetVisible(missionTypeValuePath, true);
        renderFX->SetText(missionTypeValuePath, strings->getString(typeId), true);
        renderFX->SetVisible(missionCashTitlePath, true);
        renderFX->SetText(missionCashTitlePath, strings->getString(0x104b), true);
        renderFX->SetVisible(missionCashValuePath, true);
        renderFX->SetText(missionCashValuePath, strings->formatAmount(cashReward, false, true), true);
        if (strcmp(npcIcon, missionNobodyIcon) == 0)
            renderFX->SetText(missionIconQuestionPath, questionMark, false);
        else
            renderFX->SetText(missionIconQuestionPath, emptyText, false);
        renderFX->GotoFrame(missionIconPath, npcIcon, false);
    }
}

void Widgets::Mission::OnEvent(RenderFX::Event& event)
{
    switch (event.type) {
    case 6: {
        const char* name = event.characterName;
        if (strcmp(name, startMissionButton) == 0) {
            if (!MenuManager::s_swipeAction) {
                MenuManager* manager = MenuManager::getInstance();
                SaveGame save;
                if (save.MiniSaveExists())
                    serviceMissionsFlags(manager)->confirmOverwrite = true;
                else if (startedScript == script)
                    serviceMissionsFlags(manager)->confirmReplay = true;
                else
                    serviceMissionsFlags(manager)->confirmStart = true;
                reinterpret_cast<Menus::Dialog*>(manager->getState(confirmMenuName))->SetMessage(0x1024);
                manager->push(confirmMenuName, false);
                event.consumed = true;
            }
        } else if (strcmp(name, abortMissionButton) == 0) {
            if (!MenuManager::s_swipeAction) {
                MenuManager* manager = MenuManager::getInstance();
                serviceMissionsFlags(manager)->confirmAbort = true;
                reinterpret_cast<Menus::Dialog*>(manager->getState(confirmMenuName))->SetMessage(0x1024);
                manager->push(confirmMenuName, false);
                event.consumed = true;
            }
        }
        break;
    }
    }
}

void Widgets::Mission::Abort()
{
    StoryManager* story = StoryManager::getInstance();
    ::Mission* mission = StoryManager::getInstance()->currentMission;
    mission->setFailureCount(mission->failureCount() + 1);
    story->missionAbort();
    startedScript = 0;
}

void Widgets::Mission::Start()
{
    startedScript = script;
    int index = 0;
    ScriptCommand* command;
    do {
        command = script->peekCommand(index++);
        if (command->getType() == 142) {
            LevelObject* object = ScriptManager::findObject(
                static_cast<ScriptCommands::StoryWaitCheckpoint*>(command)->getCheckpointName());
            if (object) {
                Player::s_player->teleportTo(object);
                GSInGameMenu::skipFadeIn();
                StoryManager::getInstance()->missionSkipFadeOut();
                return;
            }
        }
    } while (command->getType() == 142 || command->getType() == 167);
}

void Widgets::Objective::OnEvent(RenderFX::Event& event)
{
    MenuWidget::OnEvent(event);
    switch (event.type) {
    case 6:
        if (strcmp(event.characterName, "btnObjective") == 0) {
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
            opened = !opened;
            renderFX->GotoFrame(character, opened ? frameOpen : frameClose, false);
            renderFX->GotoFrame("widgetObjective.btnObjective", opened ? frameOpen : frameClose, false);
            renderFX->GotoFrame(objectiveArrowPath, opened ? frameUp : frameDown, false);
            UpdateLocalization();
            event.consumed = true;
        }
        break;
    }
}

void Widgets::IGMenu::SetActiveButton(eButton button, bool refresh)
{
    char name[128];
    if (!refresh && activeButton == button)
        return;
    if (activeButton < 5) {
        sprintf(name, igMenuButtonPathFormat, activeButton);
        renderFX->GotoFrame(name, buttons[activeButton].enabled ? activateAnimation : disabledAnimation, false);
    }
    activeButton = button;
    if (button <= Fifth) {
        sprintf(name, igMenuButtonPathFormat, button);
        renderFX->SetFocus(name, 0);
        renderFX->GotoFrame(name, selectedAnimation, false);
    }
}

void Widgets::Language::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->SetText(languageTitlePath, strings->getString(TEXT_LANGUAGE), true);
    renderFX->SetText(languageValuePath, strings->getString(s_languageIds[selected]), true);
    renderFX->SetText(languageOkPath, strings->getString(TEXT_OK), true);
    static_cast<IGMenu*>(getWidgetByIndex(WIDGET_IGMENU))->SetActiveButton(IGMenu::Third, true);
}

void Widgets::IGMenu::OnEvent(RenderFX::Event& event)
{
    MenuWidget::OnEvent(event);
    MenuManager::getInstance();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    switch (event.type) {
    case 0:
    case 1: {
        const char* name = event.characterName;
        if (strstr(name, igMenuButtonName)) {
            if (activeButton == name[7] - '0')
                SetActiveButton(static_cast<eButton>(activeButton), true);
            event.consumed = true;
        } else if (strcmp(name, backButtonName) == 0) {
            MenuManager* manager = MenuManager::getInstance();
            manager->setMenuFXText(igMenuBackTextPath, strings->getString(backButtonTextId), true, false);
        }
        break;
    }
    case 6: {
        const char* name = event.characterName;
        if (strcmp(name, backButtonName) == 0) {
            if (listener)
                listener->Notify(this, 1);
            event.consumed = true;
        } else if (strstr(name, igMenuButtonName)) {
            MenuManager::s_canRelease = true;
            const int current = activeButton;
            const int button = event.characterName[7] - '0';
            if (current != button) {
                pressedButton = button;
                if (listener)
                    listener->Notify(this, 2);
            } else {
                SetActiveButton(static_cast<eButton>(current), true);
            }
            event.consumed = true;
        }
        break;
    }
    case 8:
        if (strstr(event.characterName, igMenuButtonName)) {
            MenuManager::s_waitForRelease = true;
            if (activeButton != event.characterName[7] - '0')
                SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
        }
        break;
    default:
        break;
    }
}

void Widgets::BlackBox::SetState(eState next)
{
    if (!IsVisible() || state == next)
        return;
    state = next;
    if (next != Wide)
        renderFX->PlayAnim(character, blackBoxThinAnimation, 0);
    else
        renderFX->PlayAnim(character, blackBoxWideAnimation, 0);
}

void MenuWidget::Hide(bool animate)
{
    visible = false;
    if (!animate || !renderFX->PlayAnim(character, hideAnimation, 0))
        character->m_visible = visible;
}

void Widgets::Volumes::Hide(bool animate)
{
    if (playlist != s_playlist) {
        if (s_playlist == -2) {
            SoundManager::getInstance()->useBuiltInRadio();
        } else {
            SoundManager::getInstance()->useIPodRadio();
            SoundManager::getInstance()->setPlaylist(s_playlist);
        }
    }
    MenuWidget::Hide(animate);
}

void MenuWidget::Show()
{
    visible = true;
    character->m_visible = true;
    renderFX->PlayAnim(character, showAnimation, 0);
}

void Widgets::Statistics::Show()
{
    MenuWidget::Show();
    firstRow = 0;
    const int statCount = AchievementManager::getStatCount();
    statisticCount = 0;
    for (int id = 0; id < statCount; ++id) {
        if (AchievementManager::s_achievementManager->getStatFromID(id)->flags & 1)
            statisticIds[statisticCount++] = id;
    }
    firstRow = statisticCount;
    UpdateLocalization();
    firstRow = statisticCount ? (firstRow + 1) % (statisticCount + 4) : 0;
    renderFX->GotoFrame(animation, 0, true);
}

void Widgets::Achievements::Show()
{
    MenuWidget::Show();
    page = count;
    UpdateLocalization();
    page = count ? (page + 1) % (count + 2) : 0;
    renderFX->GotoFrame(animation, 0, true);
}

void Widgets::About::Show()
{
    MenuWidget::Show();
    page = 0;
    if (!animation)
        animation = renderFX->Find(aboutAnimationName);
    renderFX->GotoFrame(animation, 0, true);
    firstPage = 0;
    endPage = 361;
    dragging = false;
}

void Widgets::Language::Show()
{
    MenuWidget::Show();
    selected = Application::GetInstance()->GetStringManager()->language;
    UpdateLocalization();
}

void Widgets::Controls::Show()
{
    MenuWidget::Show();
    UpdateLocalization();
}

void Widgets::Volumes::Show()
{
    MenuWidget::Show();
    playlist = s_playlist;
    renderFX->SetVisible(volumesPlaylistPath, SoundManager::getInstance()->canUseIPod());
    UpdateLocalization();
}

void Widgets::Mission::Show()
{
    MenuWidget::Show();
}

void Widgets::Money::Show()
{
    MenuWidget::Show();
}

void Widgets::Arrows::Show()
{
    MenuWidget::Show();
}

void Widgets::Objective::Show()
{
    MenuWidget::Show();
    renderFX->GotoFrame(character, opened ? frameOpen : frameClose, false);
    renderFX->GotoFrame("widgetObjective.btnObjective", opened ? frameOpen : frameClose, false);
    renderFX->GotoFrame(objectiveArrowPath, opened ? frameUp : frameDown, false);
}

// Both MapLegend functions follow Objective::Show, out of address order: GCC expands the later
// definitions first, which gives the literal pool the retail order (0x5c4a48..0x5c4a9b).
void Widgets::MapLegend::OnEvent(RenderFX::Event& event)
{
    MenuWidget::OnEvent(event);
    switch (event.type) {
    case 6:
        if (strcmp(event.characterName, "btnLegend") == 0) {
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
            expanded = !expanded;
            renderFX->GotoFrame(character, expanded ? frameOpen : frameClose, false);
            renderFX->GotoFrame("widgetMapLegend.btnLegend", expanded ? frameOpen : frameClose, false);
            renderFX->GotoFrame("widgetMapLegend.arrow", expanded ? frameDown : frameUp, false);
            event.consumed = true;
        }
        break;
    }
}

void Widgets::MapLegend::Show()
{
    MenuWidget::Show();
    renderFX->GotoFrame(character, expanded ? frameOpen : frameClose, false);
    renderFX->GotoFrame("widgetMapLegend.btnLegend", expanded ? frameOpen : frameClose, false);
}

void Widgets::IGMenu::Show()
{
    MenuWidget::Show();
    ShowButtons();
}

void Widgets::Dialog::Show()
{
    MenuWidget::Show();
    pressedButton = -1;
}

void Widgets::ContentBox::Show()
{
    MenuWidget::Show();
}

void Widgets::Title::Show()
{
    MenuWidget::Show();
}

void Widgets::BlackTopBar::Show()
{
    MenuWidget::Show();
}

void Widgets::BackgroundInGame::Show()
{
    MenuWidget::Show();
}

void Widgets::Tutorial::Show()
{
    MenuWidget::Show();
    renderFX->PlayAnim(character, showAnimation, 0);
    cursorPressed = false;
    step = -1;
    elapsed = 0;
    unknown28 = 0;
}

void Widgets::BlockingTutorial::Show()
{
    Tutorial::Show();
    renderFX->SetVisible(tutoBlockCloseButtonPath, false);
}

static inline const char* tutorialCharacterName(gameswf::character* character)
{
    return character->get_name().c_str();
}

void Widgets::Tutorial::OnEvent(RenderFX::Event& event)
{
    switch (event.type) {
    case 5:
        if (textHeight > frame && cursorPressed
            && strcmp(scrollButtonName, event.characterName) == 0) {
            const gameswf::matrix matrix = event.character->get_world_matrix();
            const float x = event.position.x;
            const float y = event.position.y;
            const gameswf::point input(x, y);
            gameswf::point point;
            matrix.transform(&point, input);

            if (step == -1) {
                step = static_cast<int>(point.y / 20.0f);
                unknown28 = elapsed;
            }
            elapsed = unknown28 + static_cast<int>(step + point.y / -20.0f) / 3;
            if (elapsed < 0)
                elapsed = 0;
            if (elapsed > 24)
                elapsed = 24;

            char name[64];
            sprintf(name, partFormat, tutorialCharacterName(character), tutorialScrollPart);
            renderFX->GotoFrame(name, elapsed, false);
            sprintf(name, partFormat, tutorialCharacterName(character), tutorialArrowUpPart);
            renderFX->SetVisible(name, elapsed > 0);
            sprintf(name, partFormat, tutorialCharacterName(character), tutorialArrowDownPart);
            renderFX->SetVisible(name, elapsed < 24);
            MenuManager::getInstance()->consumeCursor();
        }
        event.consumed = true;
        break;
    case 6:
        if (strcmp(closeButtonName, event.characterName) != 0) {
            step = -1;
            cursorPressed = false;
            MenuManager::getInstance()->consumeCursor();
            break;
        }
        if (listener)
            listener->Notify(this, 1);
        event.consumed = true;
        break;
    case 4:
        cursorPressed = true;
        MenuManager::getInstance()->consumeCursor();
        event.consumed = true;
        break;
    case 1:
        if (step != -1 && strstr(event.characterName, buttonPrefix) == event.characterName) {
            step = -1;
            cursorPressed = false;
            MenuManager::getInstance()->consumeCursor();
        }
        event.consumed = true;
        break;
    }
}

void Widgets::BlockingTutorial::OnEvent(RenderFX::Event& event)
{
    Tutorial::OnEvent(event);
    if (!event.consumed && event.type == 6 && strcmp(event.characterName, okButtonName) == 0) {
        SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
        if (listener)
            listener->Notify(this, 1);
        event.consumed = true;
    }
}

void Widgets::Tutorial::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    int title;
    int body;
    MenuManager::getInstance()->getTutorialIds(title, body);
    char name[128];
    sprintf(name, partFormat, character->get_name().c_str(), tutorialTitleSuffix);
    renderFX->SetText(name, strings->getString(title), true);
    sprintf(name, partFormat, character->get_name().c_str(), tutorialContentSuffix);
    gameswf::character* content = renderFX->Find(name);
    renderFX->SetText(content, strings->getString(body), true);
    gameswf::as_value height;
    content->get_member(gameswf::tu_string(tutorialTextHeightName), &height);
    textHeight = static_cast<int>(height.to_number());
    sprintf(name, partFormat, character->get_name().c_str(), tutorialScrollPart);
    renderFX->GotoFrame(name, 0, false);
    sprintf(name, partFormat, character->get_name().c_str(), tutorialArrowUpPart);
    renderFX->SetVisible(name, false);
    sprintf(name, partFormat, character->get_name().c_str(), tutorialArrowDownPart);
    renderFX->SetVisible(name, textHeight > frame);
}

void Widgets::BlockingTutorial::UpdateLocalization()
{
    Tutorial::UpdateLocalization();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    renderFX->SetText(blockingTutorialOkTextPath, strings->getString(TEXT_OK), true);
}

void MenuWidget::Disable()
{
    const SwfArray<gameswf::character*>& buttons = renderFX->FindCharacters(character, buttonPrefix, 2);
    for (int i = 0; i < buttons.Size(); ++i) {
        if (buttons[i]->m_visible)
            renderFX->SetEnabled(buttons[i], false);
    }
    enabled = false;
}

void Widgets::Statistics::Disable()
{
    MenuWidget::Disable();
    frame = animation->get_current_frame();
    renderFX->GotoFrame(animation, frame, false);
}

void Widgets::Achievements::Disable()
{
    MenuWidget::Disable();
    frame = animation->get_current_frame();
    renderFX->GotoFrame(animation, frame, false);
}

void Widgets::About::Disable()
{
    MenuWidget::Disable();
    frame = animation->get_current_frame();
    renderFX->GotoFrame(animation, frame, false);
}

void Widgets::IGMenu::Disable()
{
    MenuWidget::Disable();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    MenuManager::getInstance()->setMenuFXText(igMenuBackTextPath, strings->getString(backButtonTextId),
                                              true, false);
}

void MenuWidget::Enable()
{
    const SwfArray<gameswf::character*>& buttons = renderFX->FindCharacters(character, buttonPrefix, 1);
    for (int i = 0; i < buttons.Size(); ++i)
        renderFX->SetEnabled(buttons[i], true);
    enabled = true;
}

void Widgets::Statistics::Enable()
{
    MenuWidget::Enable();
    firstRow = statisticCount;
    renderFX->GotoFrame(animation, 0, true);
}

void Widgets::Achievements::Enable()
{
    MenuWidget::Enable();
    Reset();
}

void Widgets::About::Enable()
{
    MenuWidget::Enable();
    page = 0;
    renderFX->GotoFrame(animation, 0, true);
}

static const char volumeButtonName[] = "btnVolume";                                       // 0x5c4c20
static const char volumeSfxPart[] = "barSFX";                                             // 0x5c4c2c
static const char volumeVfxPart[] = "barVFX";                                             // 0x5c4c34
static const char volumeMusicPart[] = "barMusic";                                         // 0x5c4c3c
static const char volumeMuteButtonName[] = "btnMute";                                     // 0x5c4c48

inline const float& minimum(const float& left, const float& right) { return right < left ? right : left; }
inline const float& maximum(const float& left, const float& right) { return left < right ? right : left; }

void Widgets::Volumes::OnEvent(RenderFX::Event& event)
{
    const char* path = event.GetCharacterPath();
    switch (event.type) {
    case 4:
        if (strcmp(event.characterName, volumeButtonName) == 0) {
            gameswf::rect bound;
            event.character->get_bound(&bound);
            float volume = event.position.x / (bound.xMax - bound.xMin) + 1.0f / 19.0f;
            volume = maximum(minimum(volume, 1.0f), 0.0f);
            if (strstr(path, volumeSfxPart))
                SoundManager::getInstance()->play(95, false, 0, true);
            if (strstr(path, volumeVfxPart))
                SoundManager::getInstance()->play(308, false, 0, true);
        }
        // Falls through.
    case 5:
        if (strcmp(event.characterName, volumeButtonName) == 0) {
            gameswf::rect bound;
            event.character->get_bound(&bound);
            float volume = event.position.x / (bound.xMax - bound.xMin) + 1.0f / 19.0f;
            volume = maximum(minimum(volume, 1.0f), 0.0f);
            if (strstr(path, volumeSfxPart))
                SoundManager::getInstance()->setSfxVolume(volume);
            else if (strstr(path, volumeVfxPart))
                SoundManager::getInstance()->setVfxVolume(volume);
            else if (strstr(path, volumeMusicPart))
                SoundManager::getInstance()->setMusicVolume(volume);
            event.consumed = true;
        }
        break;
    case 1:
    case 6:
        if (!MenuManager::getInstance()->isClearingFocus()) {
            const char* name = event.characterName;
            if (strcmp(name, volumeButtonName) == 0) {
                if (strstr(path, volumeSfxPart))
                    SoundManager::getInstance()->play(95, false, 0, true);
                if (strstr(path, volumeVfxPart)) {
                    SoundManager::getInstance()->stop(308, -1, 0.0f);
                    SoundManager::getInstance()->play(308, false, 0, true);
                }
                MenuManager::getInstance()->clearFocus();
                event.consumed = true;
            } else if (event.type != 1) {
                if (strcmp(name, volumeMuteButtonName) == 0) {
                    if (strstr(path, volumeSfxPart)) {
                        SoundManager::getInstance()->setSfxVolume(0.0f);
                        event.consumed = true;
                    } else if (strstr(path, volumeVfxPart)) {
                        SoundManager::getInstance()->setVfxVolume(0.0f);
                        event.consumed = true;
                    } else if (strstr(path, volumeMusicPart)) {
                        SoundManager::getInstance()->setMusicVolume(0.0f);
                        event.consumed = true;
                    }
                } else if (strcmp(name, leftButtonName) == 0) {
                    SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
                    if (listener)
                        listener->Notify(this, 1);
                    event.consumed = true;
                } else if (strcmp(name, rightButtonName) == 0) {
                    SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
                    if (listener)
                        listener->Notify(this, 2);
                    event.consumed = true;
                }
            }
        }
        break;
    }
    if (event.consumed) {
        Preferences preferences;
        preferences.SampleAndSave(Preferences::GetDefaultFilename());
        UpdateLocalization();
    }
}
