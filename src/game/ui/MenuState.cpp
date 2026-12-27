// MenuState.cpp: one source for the retail translation unit MenuState.cpp
// (sources/Game/Menus/MenuState.cpp, STT_FILE #14947), verified in per-TU mode
// (miami_tu_v1). It merges the former per-function units on one class view.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.h and MenuState.cpp; see src/game/world/WCH-LICENSE.txt. Miami
// widget indices, text ids, field offsets and virtual slot order were observed
// independently (retail vtables in .data.rel.ro 0x6502a0-0x650c90).
//
// Each class declares first the virtual that is its key function in this file, so the file
// emits exactly the vtables whose key function it defines. MenuFX::State's hooks and the
// Menus::* destructors are header-inline: retail keeps them as weak COMDAT copies
// referenced by those vtables. Only consumed fields are laid out; no complete object size
// is claimed. Functions of the TU that are not matched yet are only declared.
//
// Miami differences from WCH worth knowing:
// - Map text and confirmations read the current mission through StoryManager.
// - ServiceMissions::Update handles four pending confirmations (start, abort, restart and
//   replay); each is cleared before the mission widget acts on it.
// - ServiceCarRental::Update parks the rented vehicle at the player's position instead of
//   searching the octree for a spawn point.
// - Weapon shop items: type 133 is armour (1) or health (2); type 251 unlocks a weapon and
//   switches to it, or back to the previous one if the vehicle does not allow it.
// - MainMenu event 3 launches GLLive and event 4 launches IGP.

extern "C" {
int strcmp(const char* first, const char* second);
char* strstr(const char* text, const char* pattern);
char* strcat(char* destination, const char* source);
char* strcpy(char* destination, const char* source);
int sprintf(char* destination, const char* format, ...);
void appDebugLog(const char* tag, const char* message);
int nativeOpenGLive(int mode);
void nativeOpenBrowser(const char* url);
}

void operator delete(void*) throw();
inline void* operator new(__SIZE_TYPE__, void* place) { return place; }
void CustomFree(void* pointer, int hint);
void* CustomAlloc(unsigned int size, const char* source, int line, int category);

void createIGP(int language);
int CreateGLLive(int mode);
void openBrowser(const char* url);
void launchTwitter(int language);

// --- Engine views ----------------------------------------------------------------------

namespace glitch {
namespace core {
template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X;
    T Y;
    T Z;
};
}  // namespace core
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}  // namespace ps
namespace video {
enum E_ORIENTATION { EOO_0, EOO_90, EOO_180, EOO_270 };
}  // namespace video
}  // namespace glitch

// Header tables. Their initialisers and vHalf's make up the static initializer.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

namespace gameswf {

class player_context;
class character;
void free_internal(void* pointer, unsigned int size);

template <typename T>
class array {
public:
    array() : elements(0), size(0), capacity(0) {}
    ~array() { resize(0); }
    void resize(int newSize)
    {
        const int oldSize = size;
        for (int i = newSize; i < oldSize; ++i)
            (elements + i)->~T();
        for (int i = oldSize; i < newSize; ++i)
            new (elements + i) T();
        size = newSize;
        reserve(newSize);
    }
    void reserve(int count);
    void append(const T* other, int count);
    void remove(int index);
    int count() const { return size; }
    const T& operator[](int index) const { return elements[index]; }

    T* elements;
    int size;
    int capacity;
};

// The members are inlined here, but not in GCC's early pass, which counts the size of an
// offline copy as saved when it may drop that copy. In ~MenuState the loop over the elements
// then keeps the array pointer, as in retail.
extern template class array<int>;

struct weak_proxy {
    int refCount;
    bool alive;
    void addRef() { ++refCount; }
    void dropRef()
    {
        if (--refCount == 0)
            if (this)  // the null test of `delete this`
                free_internal(this, 0);
    }
};

template <class T>
class smart_ptr {
public:
    smart_ptr() : pointer(0) {}
    ~smart_ptr()
    {
        if (pointer)
            pointer->dropRef();
    }
    void operator=(T* value)
    {
        if (value != pointer) {
            if (pointer)
                pointer->dropRef();
            pointer = value;
            if (pointer)
                pointer->addRef();
        }
    }
    T* operator->() const { return pointer; }
    void drop()
    {
        pointer->dropRef();
        pointer = 0;
    }
private:
    T* pointer;
};

template <class T>
class weak_ptr {
public:
    weak_ptr() : pointer(0) {}
    void operator=(T* value)
    {
        pointer = value;
        if (pointer)
            proxy = pointer->get_weak_proxy();
        else
            proxy = 0;
    }
    // Forgets an object that no longer exists.
    T* get_ptr()
    {
        if (pointer) {
            if (!proxy->alive) {
                proxy.drop();
                pointer = 0;
            }
        }
        return pointer;
    }
private:
    smart_ptr<weak_proxy> proxy;
    T* pointer;
};

// A string of up to 14 characters in place, or a heap buffer when the size byte is -1.
class tu_string {
public:
    const char* get_buffer() const
    {
        if (static_cast<unsigned char>(m_local.m_size) == 0xFF)
            return m_heap.m_buffer;
        return m_local.m_buffer;
    }
    const char* c_str() const
    {
        if (m_local.m_size == -1)
            return m_heap.m_buffer;
        return m_local.m_buffer;
    }

private:
    struct Local { char m_size; char m_buffer[15]; };
    struct Heap { char m_all_ones; int m_size; int m_capacity; char* m_buffer; };
    union {
        Local m_local;
        Heap m_heap;
    };
};

class character {
public:
    weak_proxy* get_weak_proxy() const;

    unsigned char unknown0[0x3c];
    weak_ptr<character> m_parent;           // +0x3c (proxy), +0x40 (pointer)
    tu_string m_name;                       // +0x44
};

}  // namespace gameswf

namespace std {

// STLport vector storage: start, finish and end of storage.
template <class T, class Allocator>
class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }

    T* begin() { return start; }
    T* end() { return finish; }
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
    void clear()
    {
        if (start != finish)
            finish = start;
    }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};

}  // namespace std

template <class T>
class GameAllocator {};

// --- Game views ------------------------------------------------------------------------

class RenderFX {
public:
    class Event {
    public:
        const char* GetCharacterPath();

        gameswf::character* character;  // +0
        const char* characterName;  // +4
        int type;                   // +8
        unsigned char unknown12[36 - 12];
        bool consumed;  // +36
        char characterPath[256];  // +37, empty until GetCharacterPath builds it
    };

    static void ClearFonts(gameswf::player_context* context);
    void SetVisible(const char* path, bool visible);
    void SetFocus(const char* path, int controller);
};

// Stream views follow the verified LoadMetatypes unit. The game settings constructor reads
// the chapter script table through a DataStream over a ResStream, both on its stack.
class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream& source, int size);

private:
    char localBuffer[1024];
    int mode;
    char* data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class ResStream : public BufferStream {
public:
    ResStream(const char* filename, int mode);
    virtual ~ResStream();

private:
    bool unknown1053;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream& stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    int ReadInt();

private:
    Stream* stream;
    bool swapBytes;
};

class GS3DStuff {
public:
    static void streamingInit();
    static void SetCurrentOrientation(glitch::video::E_ORIENTATION orientation);

    static bool b_isAutoOri;
    static int s_orientation;
};

class DayTime {
public:
    static DayTime s_dayTime;

    unsigned char unknown0[28];
    bool refresh;  // +28
};

class StringManager {
public:
    int GetLanguage() const { return language; }

private:
    void* unknown0;
    int language;  // +4
};

class PhysicAttributes {
public:
    void SetPhysicInfo(const PhysicAttributes& other, int flags, int mode);
};

// Slot numbers follow the retail vtables; only the slots named here are used.
class LevelObject {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual void OnSpawn();  // 17
    virtual void unknown18();
    virtual void unknown19();
    virtual void unknown20();
    virtual void unknown21();
    virtual void unknown22();
    virtual glitch::core::vector3d<float> GetPosition() const;  // 23
    virtual void unknown24();
    virtual void unknown25();
    virtual void unknown26();
    virtual void unknown27();
    virtual void unknown28();
    virtual void unknown29();
    virtual void unknown30();
    virtual void unknown31();
    virtual int getMaxHealth() const;  // 32, used on Character only
    virtual int getHealth() const;     // 33, used on Character only
    virtual void unknown34();
    virtual void unknown35();
    virtual void unknown36();
    virtual void unknown37();
    virtual void unknown38();
    virtual void unknown39();
    virtual void unknown40();
    virtual void Stop();    // 41
    virtual void enable();  // 42
    virtual void disable();
    virtual void init();
    virtual void clean();  // 45

    enum eType { TYPE_11 = 11, TYPE_WORD = 0x7fffffff };

    void showHighlight(int mode);
    eType getType() const { return static_cast<eType>(s_type[typeIndex]); }

    static signed char s_type[];

protected:
    unsigned char fields4[8];

public:
    LevelObject* next;  // +12

protected:
    unsigned char fields16[8];

public:
    PhysicAttributes* physics;  // +24
    unsigned char fields28[8];
    unsigned char typeIndex;  // +36, index into s_type
};

class Vehicle : public LevelObject {
public:
    void rent(bool rented);
};

class Character : public LevelObject {
public:
    void parkVehicle(const glitch::core::vector3d<float>& position, bool immediate);
    bool isInAVehicle() const;
};

class Weapon {
public:
    int getWeaponType() const;
};

class WeaponInfos;

class PlayerBase {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual Vehicle* getVehicle();       // 17
    virtual Weapon* getCurrentWeapon();  // 18
    virtual void unknown19();
    virtual void unknown20();
    virtual void unknown21();
    virtual void unknown22();
    virtual void unknown23();
    virtual void moveOutOfVehicle(bool immediate);  // 24
    virtual void unknown25();
    virtual void unknown26();
    virtual void unknown27();
    virtual void unknown28();
    virtual void switchWeapon(int type);  // 29
    virtual void unknown30();
    virtual void unknown31();
    virtual void unknown32();
    virtual void unknown33();
    virtual void unknown34();
    virtual void unknown35();
    virtual WeaponInfos& getWeaponInfos();  // 36
};

class Player : public PlayerBase, public Character {
public:
    enum eContext { CONTEXT_0 };

    void switchContext(eContext context, bool force);
    bool isRichAsCroesus() const;
    void setLastUsedVehicle(Vehicle* vehicle);
    void subCash(int amount);
    void addArmor(int amount);

    static Player* s_player;

private:
    unsigned char unknown44[0x57c - 44];

public:
    int health;        // +0x57c
    int armorContext;  // +0x580

private:
    unsigned char unknown584[0x74c - 0x584];

public:
    int cash;  // +0x74c

private:
    int unknown750;

public:
    int contextWord;  // +0x754
};

class WeaponManager {
public:
    int unlockWeapon(int type, WeaponInfos& infos, bool notify);
    bool isWeaponUsableFromVehicle(Character& character, Weapon* weapon);

    static WeaponManager* s_weaponManager;
};

class GameObjectManager {
public:
    LevelObject* GetFirst(int type);
    Vehicle* CreateGameObjectFromMetatype(int metatype);

    static GameObjectManager* s_gom;
};

class CControlManager {
public:
    void exit();
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void updateUpVector(float angle);
};

class SideMissionManager {
public:
    static void stop(bool abort);
};

class GSMainMenu;

class Application {
public:
    static Application* GetInstance();
    void ExitApplication();
    int IGPGLLIVELanguageSwitch(int language, bool glLive);
    StringManager* GetStringManager() const { return stringManager; }
    WeaponManager* GetWeaponManager() const { return WeaponManager::s_weaponManager; }

    static bool s_isInIGMFirst;
    static bool s_isIGPFinishedRelease;

private:
    unsigned char unknown0[0x179e0];
    StringManager* stringManager;  // +0x179e0

public:
    CControlManager* controlManager;  // +0x179e4
};

class HudCashCounter {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void refresh();  // 3
};

class Message {
public:
    void clearMessage(bool immediate);
};

class MiniMap {
public:
    void deregisterAllForMapTracking();
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    bool isAnyMessageDisplayed();

private:
    unsigned char unknown0[156];

public:
    MiniMap* miniMap;  // +156

private:
    unsigned char unknown160[24];

public:
    HudCashCounter* cash;  // +184
    void* unknown188[2];
    Message* message196;  // +196
    void* unknown200;
    Message* message204;  // +204
};

class StateMachine {
public:
    static StateMachine* getInstance();
    void popState();
    template <class T> T* pushState();
    double getTimeStamp() const;

    static bool s_isInMainMenu;
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop,
                       int channel);
    void pauseAllSounds();
    void stopLowFpsMusic();
    void playLowFpsMusic(int music, bool loop);
    void endCutscene();
    int getPlaylistCount() const;
    int getPlaylist() const;
    int playEx(int sound, const glitch::core::vector3d<float>* position, bool loop, float volume,
               int channel, bool ambient, float pitch, void (*callback)());

private:
    unsigned char unknown0[636];

public:
    bool overrideEnabled;  // +636
};

class Preferences {
public:
    static const char* GetDefaultFilename();

    Preferences();
    ~Preferences();
    void SampleAndSave(const char* fileName);

private:
    int unknown0;
    int unknown4;
};

class SaveGame {
public:
    static bool Exists();
    static const char* GetDefaultFilename();

    SaveGame();
    ~SaveGame();
    void SampleAndSave(const char* fileName);
    int MiniSaveCurrentMissionID() const;
    void MiniSaveLoad();

    typedef std::vector<int, GameAllocator<int> > IntVector;
    static IntVector s_missionInterLockID;
    static IntVector s_missionInterLockValue;

private:
    int unknown0;
    int unknown4;
};

class GSLoading {
public:
    static bool isGameLoaded();
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void forceWantedLevel(int level);

    int unknown0;
    int level;  // +4
};

class Script {
public:
    enum eType { TYPE_0 = 0, TYPE_1 = 1 };

    int getMissionID() const;
    void run();
};

typedef std::vector<Script*, GameAllocator<Script*> > ScriptList;

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
    Script* getScript(int id, Script::eType type) const;
    bool isChapterStartup(const Script* script) const;
    int getAvailableMissionScripts(ScriptList& scripts, bool includeCurrent) const;
    int getGameSettingCount() const { return gameSettingCount; }
    int objectiveOverride() const { return overrideActive; }

private:
    unsigned char unknown0[20];

public:
    Script* currentScript;  // +20

private:
    unsigned char unknown24[944 - 24];
    int gameSettingCount;   // +944
    unsigned char unknown948[1024 - 948];
    int overrideActive;     // +1024
};

namespace Structs {
struct Mission {
    unsigned char unknown0[16];
    int titleTextId;  // +16
};
}  // namespace Structs

class Mission {
public:
    const Structs::Mission* mission(int id) const;
    int getState() const;
    int getLastObjectiveText() const;
    void idle();
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void gameLoad(bool newGame);
    void missionAbort();

    unsigned int flags;
    Mission* mission;  // +4
};

class AchievementManager {
public:
    struct Achievement {
        unsigned int unknown0[4];
        int title;  // +16
        unsigned int unknown20;
        int icon;   // +24
    };
};

// --- Menu widgets ----------------------------------------------------------------------

class MenuState;

class MenuWidget {
public:
    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();  // 6

    void SetListener(MenuState* listener);
    MenuState* GetListener();
    bool IsVisible() const;

protected:
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    MenuState* listener;            // +12

private:
    bool visible;  // +16
    bool enabled;  // +17
};

namespace Widgets {

class IGMenu : public MenuWidget {
public:
    enum eButton { Invalid = -1, Button0, Button1, Button2, Button3, Button4, Button5 };

    void SetActiveButton(eButton button, bool refresh);
    void SetButtonInfo(eButton button, int textId, bool enabled);
    void SetTitleText(int textId);
    void SetBackButtonText(int textId);
    void GoToFrame(const char* name);
    void HideButtons();
    int GetLastPressedButton() const;
};

class MainMenu : public MenuWidget {
public:
    enum eButton { Button0, Button1, Button2, Button3 };

    void SetButtonInfo(eButton button, int textId, bool enabled, bool visible);
    int GetPressedButton() const;
};

class Dialog : public MenuWidget {
public:
    void SetMessage(int id);
    int GetPressedButton() const;
};

class Confirm : public Dialog {};

class ConfirmPayment : public Confirm {
public:
    void SetPrice(int amount);
};

class BlackBox : public MenuWidget {
public:
    enum eState { StateZero = 0, StateOne = 1 };

    void SetState(eState state);
};

class Title : public MenuWidget {
public:
    void SetTextId(int textId);
    void SetIcon(const char* icon);
};

class Help : public MenuWidget {
public:
    void SetTextId(int textId);
    void SetIcon(const char* icon);
};

class Arrows : public MenuWidget {
public:
    void SetPageCount(int count, int page, bool enabled);
    int GetCurrentPage() const;
    void ResetCurrentPage();
    virtual void UpdateLocalization();
};

class GameSetting : public MenuWidget {
public:
    virtual void UpdateLocalization();
    void SetTitle(const char* title);
    void SetTitleId(int textId);
    void SetValueId(int textId);
    void ShowSelection();
    void ShowButtonOk();
    void HideButtonOk();
};

class Shop : public MenuWidget {
public:
    int GetSelectedItem() const;
    void Reset();
    void SetItem(int slot, int textId, int price, const char* frame, int flags);
};

class Volumes : public MenuWidget {
public:
    void SetPlaylist(int playlist);
};

class Objective : public MenuWidget {
public:
    void SetObjectiveText(int textId);
};

class Corruption : public MenuWidget {
public:
    void SetWantedLevel(int level);
};

class Statistics : public MenuWidget {
public:
    void Update(bool refresh);
};

class Achievement : public MenuWidget {
public:
    void SetTitle(int textId);
    void SetIcon(const char* name);
};

class Achievements : public MenuWidget {
public:
    void SetCategory(int category);
    void Reset();
    void Update(bool refresh);
};

class About : public MenuWidget {
public:
    void Update(bool refresh);
    void SetStringIDs(int first, int last);
    const char* GetURL() const;
};

class Mission : public MenuWidget {
public:
    void Start();
    void Abort();
    bool Available() const;
    Script* GetScript() const { return script; }
    void SetScript(Script* value)
    {
        if (value)
            script = value;
    }

    Script* script;          // +20
    Script* previousScript;  // +24
};

}  // namespace Widgets

// Widgets::Arrows::ResetCurrentPage on an untyped widget. A cast to Arrows* gives GCC a second
// copy of the pointer that retail does not have.
extern "C" void _ZN7Widgets6Arrows16ResetCurrentPageEv(MenuWidget* arrows);

// --- Menu manager ----------------------------------------------------------------------

struct CarRentalOffer {
    const char* frame;
    int textId;    // +4
    int price;     // +8
    int metatype;  // +12
};

struct WeaponShopEntry {
    int price;  // +0
    union {
        int code;  // +4: type in the low half, value in the high half
        unsigned short type;
    };
    int textId;               // +8
    const char* frame;        // +12
    bool restricted;          // +16
};

class MenuManager {
public:
    static MenuManager* getInstance();
    // Retail passes the slot as a full word, so the enum is wider than its values need.
    enum eText { TextTutorial = 11, TextCount = 23, TextWord = 0x7fffffff };

    int getDepth() const;
    int isInGameMenu() const;
    int consumedCursors() const;
    void consumeCursor();
    void updateMap();
    void updateMarkers(int elapsed);
    void resetHasTutorialActive();
    void setText(eText text, int id, int* height);
    void enableAnims(bool enable);
    void popAll(bool animate);
    MenuState* getState(const char* name) const;
    RenderFX* getMenuFX();
    void push(const char* name, bool animate);
    void pop(bool animate);
    void popTo(const char* name, bool animate, bool notify);
    void switchTo(const char* name, bool animate);
    void clearFocus();
    void closeTutorial();
    void initMap();
    void cleanupMap();
    bool areAnimsEnabled() const;
    void allowCheatsUnlock(bool allow);
    bool areCheatsUnlocked() const;

    MenuWidget* getWidgetByIndex(int index) const
    {
        MenuWidget* widget = 0;
        if (index < widgetCount)
            widget = widgets[index];
        return widget;
    }

    template <typename Widget>
    Widget* getWidget(int index) const
    {
        Widget* widget = 0;
        if (index < widgetCount)
            widget = static_cast<Widget*>(widgets[index]);
        return widget;
    }

    static bool s_swipeAction;
    static int s_CarRentalDataCount;
    static int s_WeaponShopDataCount;
    static CarRentalOffer** s_CarRentalData;
    static const WeaponShopEntry s_WeaponShopData[];

private:
    unsigned char unobservedPrefix[488];

public:
    MenuWidget** widgets;  // +488
    int widgetCount;       // +492

private:
    unsigned char unknown496[8];

public:
    bool missionSelected;  // +504
};

static inline MenuWidget* getWidgetByIndex(int index)
{
    return MenuManager::getInstance()->getWidgetByIndex(index);
}

// --- Menu states -----------------------------------------------------------------------

class MenuFX {
public:
    class State {
    public:
        explicit State(const char* stateName)
        {
            __builtin_strcpy(name, stateName);
            first = 0;
            second = 0;
            unknown88 = 0;
        }
        virtual ~State() {}
        virtual void Create() {}
        virtual void Show() {}
        virtual void Hide() {}
        virtual void GotFocus() {}
        virtual void LostFocus() {}
        virtual void Update() {}
        virtual void Update(int) { Update(); }
        virtual void UpdateBackground() {}
        virtual void UpdateBackground(int) { UpdateBackground(); }
        virtual void OnEvent(RenderFX::Event&) {}
        virtual void OnFSCommand(const char*, const char*) {}
        virtual bool CanHandleEvent(RenderFX::Event&) { return true; }
    protected:
        RenderFX* menu;                                // +4

    private:
        char name[64];                                 // +8
        gameswf::weak_ptr<gameswf::character> first;   // +72
        gameswf::weak_ptr<gameswf::character> second;  // +80
        int unknown88;
    };
};

class MenuState : public MenuFX::State {
public:
    using MenuFX::State::Update;
    explicit MenuState(const char* name);
    virtual void Create();
    virtual ~MenuState();
    virtual void Show();
    virtual void Hide();
    virtual void GotFocus();
    virtual void LostFocus();
    virtual void Update(int elapsed);
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    virtual bool Notify(const MenuWidget* widget, int event);
    virtual bool IsModal() const { return false; }
    int GetDepth() const;

    static bool s_isAnimatedHide;

protected:
    gameswf::array<int> widgetIds;  // +92
    bool unknown104;
    int depth;                      // +108
};

namespace Menus {

class Tutorial : public MenuState {
public:
    explicit Tutorial(const char* name);
    virtual void LostFocus();
    virtual ~Tutorial() {}
    virtual void Show();
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class BlockingTutorial : public Tutorial {
public:
    BlockingTutorial();
    virtual void LostFocus();
    virtual ~BlockingTutorial() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class Achievement : public MenuState {
public:
    Achievement();
    virtual void LostFocus();
    virtual ~Achievement() {}
    virtual void Show();
    virtual void GotFocus();
    virtual void Update();
    void SetAchievement(const AchievementManager::Achievement* achievement);
private:
    int displayTime;  // +112
};

class InGameMenu : public MenuState {
public:
    explicit InGameMenu(const char* name);
    virtual void LostFocus();
    virtual ~InGameMenu() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class Map : public InGameMenu {
public:
    Map();
    virtual void OnEvent(RenderFX::Event& event);
    virtual ~Map() {}
    virtual void GotFocus();
    virtual void LostFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
    void EnableConfirmation();
    void DisableConfirmation();
private:
    bool confirmationEnabled;  // +112
    bool focusPending;         // +113
    int inputDelay;            // +116
};

class Services : public InGameMenu {
public:
    explicit Services(const char* name);
    virtual void GotFocus();
    virtual ~Services() {}
    virtual bool Notify(const MenuWidget* widget, int event);
};

class ServiceMissions : public Services {
public:
    ServiceMissions();
    virtual void LostFocus();
    virtual ~ServiceMissions() {}
    virtual void Show();
    virtual void GotFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
private:
    bool startPending;    // +112
    bool abortPending;    // +113
    bool restartPending;  // +114
    bool replayPending;   // +115
};

class ServiceWeaponShop : public Services {
public:
    explicit ServiceWeaponShop(const char* name);
    virtual void LostFocus();
    virtual ~ServiceWeaponShop() {}
    virtual void GotFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
    void Refresh();
protected:
    float scale;         // +112
    bool inGame;         // +116
    int selectedWeapon;  // +120
};

class InGameWeaponShop : public ServiceWeaponShop {
public:
    InGameWeaponShop();
    virtual void Hide();
    virtual ~InGameWeaponShop() {}
    virtual void GotFocus();
};

class ServiceCarRental : public Services {
public:
    explicit ServiceCarRental(const char* name);
    virtual void LostFocus();
    virtual ~ServiceCarRental() {}
    virtual void GotFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
protected:
    float scale;          // +112
    int selectedVehicle;  // +116
};

class InGameCarRental : public ServiceCarRental {
public:
    InGameCarRental();
    virtual void Hide();
    virtual ~InGameCarRental() {}
    virtual void GotFocus();
};

class ServiceCorruption : public Services {
public:
    ServiceCorruption();
    virtual void LostFocus();
    virtual ~ServiceCorruption() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class Options : public InGameMenu {
public:
    explicit Options(const char* name);
    virtual void GotFocus();
    virtual ~Options() {}
    virtual bool Notify(const MenuWidget* widget, int event);
};

class OptionVolumes : public Options {
public:
    OptionVolumes();
    virtual void LostFocus();
    virtual ~OptionVolumes() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
private:
    int selectedChannel;  // +112
};

class OptionControls : public Options {
public:
    OptionControls();
    virtual void GotFocus();
    virtual ~OptionControls() {}
};

class OptionLanguage : public Options {
public:
    virtual void GotFocus();
    OptionLanguage();
    virtual ~OptionLanguage() {}
};

class OptionGameSettings : public Options {
public:
    struct stGameSetting {
        enum eOrientation { LandscapeLeft, LandscapeRight, Automatic, OrientationMax = 0x7fffffff };
        int id;
        int type;
        int titleId;
        const char* title;
        int count;
    };

    OptionGameSettings();
    virtual void GotFocus();
    virtual ~OptionGameSettings();
    virtual void LostFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
    void Refresh();
    int GetOrientation();
    static void SetOrientation(stGameSetting::eOrientation orientation);
    static void SetOrientation(int orientation);
private:
    static stGameSetting s_gameSettings[2];

    int selections[9];           // +112
    int** chapterScripts;        // +148
    int* chapterScriptCounts;    // +152
};

class Infos : public InGameMenu {
public:
    explicit Infos(const char* name);
    virtual void Update(int elapsed);
    virtual ~Infos() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
protected:
    bool unknown112;
    bool unknown113;
    bool unknown114;
};

class InfoHelp : public Infos {
public:
    InfoHelp();
    virtual void LostFocus();
    virtual ~InfoHelp() {}
    virtual void GotFocus();
    virtual bool Notify(const MenuWidget* widget, int event);
};

class InfoAbout : public Infos {
public:
    virtual void OnFSCommand(const char* command, const char* arguments);
    InfoAbout();
    virtual ~InfoAbout() {}
    virtual void GotFocus();
    virtual void LostFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
};

class InfoAchievements : public Infos {
public:
    InfoAchievements();
    virtual void LostFocus();
    virtual ~InfoAchievements() {}
    virtual void GotFocus();
    virtual void OnFSCommand(const char* command, const char* arguments);
    virtual bool Notify(const MenuWidget* widget, int event);
};

class InfoStatistics : public Infos {
public:
    InfoStatistics();
    virtual void GotFocus();
    virtual ~InfoStatistics() {}
    virtual void OnFSCommand(const char* command, const char* arguments);
};

class Dialog : public MenuState {
public:
    explicit Dialog(const char* name);
    virtual void LostFocus();
    virtual ~Dialog() {}
    virtual void GotFocus();
    virtual Widgets::Dialog* GetWidget() = 0;
    void SetMessage(int id);
};

class Confirm : public Dialog {
public:
    explicit Confirm(const char* name);
    virtual void GotFocus();
    virtual ~Confirm() {}
    virtual bool Notify(const MenuWidget* widget, int event);
    virtual bool IsModal() const { return true; }
    virtual Widgets::Confirm* GetWidget();
    bool Confirmed() const;
private:
    unsigned char unobserved112[4];
    bool confirmed;      // +116
    bool exitOnConfirm;  // +117
};

class ConfirmPayment : public Confirm {
public:
    explicit ConfirmPayment(const char* name);
    virtual Widgets::ConfirmPayment* GetWidget();
    virtual ~ConfirmPayment() {}
    void SetPrice(int amount);
};

class MainMenu : public MenuState {
public:
    MainMenu();
    virtual void LostFocus();
    virtual ~MainMenu() {}
    virtual void GotFocus();
    virtual void Update(int elapsed);
    virtual bool Notify(const MenuWidget* widget, int event);
    bool GameContinue() const;
private:
    bool gameContinue;    // +112
    bool confirmPending;  // +113
};

class CarRepair : public ConfirmPayment {
public:
    CarRepair();
    virtual ~CarRepair() {}
};

class CopBribe : public ConfirmPayment {
public:
    CopBribe();
    virtual ~CopBribe() {}
};

class Minisave : public Confirm {
public:
    Minisave();
    virtual ~Minisave() {}
};

class Splash : public MenuState {
public:
    Splash();
    virtual ~Splash() {}
};

void arrowFix();
void loadProgress();
extern bool gMissionSoundHack;

}  // namespace Menus

// Set to leave the game for the main menu without the confirmation.
bool Back_to_MainMenu;

// Set by the services menus: the next close plays the menu sound even at the same menu depth.
bool Menus::gMissionSoundHack;

// --- Tables ------------------------------------------------------------------------------

namespace Menus {

OptionGameSettings::stGameSetting OptionGameSettings::s_gameSettings[2]
    __attribute__((section(".data._ZN5Menus18OptionGameSettings14s_gameSettingsE"))) = {
    { 0, 0, 0x1011, "Show Tutorials", 2 },
    { 1, 2, 0x1036, "Orientation", 3 },
};

struct AchievementCategory {
    int textId;
    const char* icon;
};

static const AchievementCategory s_achievementCategories[] = {
    { 0x30aa, "story" },
    { 0x30b7, "discovery" },
    { 0x30be, "performance" },
};

struct HelpCategory {
    int title;
    int firstPage;
    int endPage;
};

static int s_helpPageCount;

static const HelpCategory s_helpCategories[] = {
    { 0x106b, 0x106c, 0x106d },
    { 0x106e, 0x106f, 0x1072 },
    { 0x1073, 0x1074, 0x1077 },
    { 0x1078, 0x1079, 0x107a },
    { 0x107f, 0x1080, 0x1081 },
    { 0x1082, 0x1083, 0x1084 },
    { 0x107b, 0x107c, 0x107e },
    { 0x1085, 0x1086, 0x1087 },
};

// The linker merged this string into the end of "l_h_weapon".
static const char weaponIcon[] __attribute__((section(".rodata._ZN5MenusL10weaponIconE"))) = "weapon";

struct HelpIcon {
    int textId;
    const char* icon;
};

static const HelpIcon s_helpSpecializedEntries[] = {
    { 0x106c, "controle" },
    { 0x106f, "getin" },
    { 0x1070, "carControlB" },
    { 0x1071, "carControlA" },
    { 0x1075, "Attack" },
    { 0x1076, weaponIcon },
    { 0x1079, "shop" },
    { 0x107c, "Radio" },
    { 0x107d, "CB" },
    { 0x1080, "repair" },
    { 0x1083, "rental" },
    { 0x1086, "wanted" },
};

}  // namespace Menus

// --- Strings -----------------------------------------------------------------------------
// The retail linker merged many of these into other translation units' string pools, and
// the pool still holds strings of unmatched functions, so each one is a named array in the
// section -fdata-sections would give it, placed at its own retail address.

static const char infoHelpName[] __attribute__((section(".rodata._ZL12infoHelpName"))) =
    "InfoHelp";
static const char mainMenuName[] __attribute__((section(".rodata._ZL12mainMenuName"))) =
    "MainMenu";
static const char minisaveName[] __attribute__((section(".rodata._ZL12minisaveName"))) =
    "Minisave";
static const char copBribeName[] __attribute__((section(".rodata._ZL12copBribeName"))) =
    "CopBribe";
static const char carRepairName[] __attribute__((section(".rodata._ZL13carRepairName"))) =
    "CarRepair";
static const char infoStatisticsName[] __attribute__((section(".rodata._ZL18infoStatisticsName"))) =
    "InfoStatistics";
static const char infoAchievementsName[] __attribute__((section(".rodata._ZL20infoAchievementsName"))) =
    "InfoAchievements";
static const char infoAboutName[] __attribute__((section(".rodata._ZL13infoAboutName"))) =
    "InfoAbout";
static const char optionLanguageName[] __attribute__((section(".rodata._ZL18optionLanguageName"))) =
    "OptionLanguage";
static const char optionControlsName[] __attribute__((section(".rodata._ZL18optionControlsName"))) =
    "OptionControls";
static const char optionVolumesName[] __attribute__((section(".rodata._ZL17optionVolumesName"))) =
    "OptionVolumes";
static const char serviceCorruptionName[] __attribute__((section(".rodata._ZL21serviceCorruptionName"))) =
    "ServiceCorruption";
static const char inGameCarRentalName[] __attribute__((section(".rodata._ZL19inGameCarRentalName"))) =
    "InGameCarRental";
static const char inGameWeaponShopName[] __attribute__((section(".rodata._ZL20inGameWeaponShopName"))) =
    "InGameWeaponShop";
static const char serviceMissionsName[] __attribute__((section(".rodata._ZL19serviceMissionsName"))) =
    "ServiceMissions";
static const char mapName[] __attribute__((section(".rodata._ZL7mapName"))) =
    "Map";
static const char achievementName[] __attribute__((section(".rodata._ZL15achievementName"))) =
    "Achievement";
static const char blockingTutorialName[] __attribute__((section(".rodata._ZL20blockingTutorialName"))) =
    "BlockingTutorial";
static const char fourButtonMenuFrame[] __attribute__((section(".rodata._ZL19fourButtonMenuFrame"))) =
    "Show4";
static const char infosMenuFrame[] __attribute__((section(".rodata._ZL14infosMenuFrame"))) =
    "Show5";
static const char confirmName[] __attribute__((section(".rodata._ZL11confirmName"))) =
    "Confirm";
static const char koreanChartPath[] __attribute__((section(".rodata._ZL15koreanChartPath"))) =
    "KoreanChart";
static const char serviceWeaponShopName[] __attribute__((section(".rodata._ZL21serviceWeaponShopName"))) =
    "ServiceWeaponShop";
static const char serviceCarRentalName[] __attribute__((section(".rodata._ZL20serviceCarRentalName"))) =
    "ServiceCarRental";
static const char optionGameSettingsName[] __attribute__((section(".rodata._ZL22optionGameSettingsName"))) =
    "OptionGameSettings";
static const char selectedFrameSuffix[] __attribute__((section(".rodata._ZL19selectedFrameSuffix"))) =
    "_sel";
static const char partFormat[] __attribute__((section(".rodata._ZL10partFormat"))) =
    "%s%s";
static const char emptyText[] __attribute__((section(".rodata._ZL9emptyText"))) =
    "";
static const char updateStatisticsCommand[] __attribute__((section(".rodata._ZL23updateStatisticsCommand"))) =
    "UpdateStatistics";
static const char updateAchievementsCommand[] __attribute__((section(".rodata._ZL25updateAchievementsCommand"))) =
    "UpdateAchievements";
static const char updateAboutCommand[] __attribute__((section(".rodata._ZL18updateAboutCommand"))) =
    "UpdateAbout";
static const char gameloftTag[] __attribute__((section(".rodata._ZL11gameloftTag"))) =
    "----Gameloft-----";
static const char igpPressedMessage[] __attribute__((section(".rodata._ZL17igpPressedMessage"))) =
    "IGP PRESSEDddddddddddddddddddddddd";
static const char twitterUrl[] __attribute__((section(".rodata._ZL10twitterUrl"))) =
    "http://ingameads.gameloft.com/redir/?from=GAN3&op=FVGL&game=GAN3&t=twitter";

// --- MenuState defaults --------------------------------------------------------------

void MenuState::Create() {}
void MenuState::LostFocus() {}
bool MenuState::s_isAnimatedHide __attribute__((section(".data._ZN9MenuState16s_isAnimatedHideE"))) = true;

bool MenuState::Notify(const MenuWidget*, int) { return false; }
int MenuState::GetDepth() const { return depth; }

void Menus::Map::DisableConfirmation()
{
    confirmationEnabled = false;
}

void MenuState::Update(int)
{
    Update();
}

void MenuState::Show()
{
    depth = MenuManager::getInstance()->getDepth();
}

// --- Small overrides -----------------------------------------------------------------

Widgets::ConfirmPayment* Menus::ConfirmPayment::GetWidget()
{
    return static_cast<Widgets::ConfirmPayment*>(getWidgetByIndex(30));
}

Widgets::Confirm* Menus::Confirm::GetWidget()
{
    return static_cast<Widgets::Confirm*>(getWidgetByIndex(21));
}

void Menus::MainMenu::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(0)->SetListener(0);
}

void Menus::Dialog::LostFocus()
{
    MenuState::LostFocus();
    GetWidget()->SetListener(0);
}

void Menus::ServiceMissions::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(18)->SetListener(0);
}

void Menus::InGameMenu::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(1)->SetListener(0);
}

void Menus::InfoHelp::LostFocus()
{
    InGameMenu::LostFocus();
    getWidgetByIndex(18)->SetListener(0);
}

void Menus::ServiceCorruption::LostFocus()
{
    InGameMenu::LostFocus();
    getWidgetByIndex(5)->SetListener(0);
}

void Menus::ServiceCarRental::LostFocus()
{
    InGameMenu::LostFocus();
    getWidgetByIndex(18)->SetListener(0);
}

void Menus::ServiceWeaponShop::LostFocus()
{
    InGameMenu::LostFocus();
    getWidgetByIndex(18)->SetListener(0);
}

void Menus::Achievement::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(10)->SetListener(0);
}

void Menus::BlockingTutorial::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(24)->SetListener(0);
}

void Menus::Tutorial::LostFocus()
{
    MenuState::LostFocus();
    getWidgetByIndex(23)->SetListener(0);
}

void Menus::ConfirmPayment::SetPrice(int amount)
{
    static_cast<Widgets::ConfirmPayment*>(getWidgetByIndex(30))->SetPrice(amount);
}

void Menus::Dialog::SetMessage(int id)
{
    GetWidget()->SetMessage(id);
}

void Menus::InfoAchievements::LostFocus()
{
    static_cast<Widgets::Title*>(getWidgetByIndex(15))->SetIcon(0);
    InGameMenu::LostFocus();
    getWidgetByIndex(18)->SetListener(0);
}

void Menus::Infos::Update(int elapsed)
{
    MenuState::Update(elapsed);
    MenuManager::getInstance();
}

void Menus::Map::OnEvent(RenderFX::Event& event)
{
    if (inputDelay > 0)
        event.consumed = true;
    else
        MenuState::OnEvent(event);
}

void Menus::Confirm::GotFocus()
{
    Dialog::GotFocus();
    confirmed = false;
}

void Menus::InGameCarRental::Hide()
{
    MenuState::Hide();
    StateMachine::getInstance()->popState();
}

void Menus::InGameWeaponShop::Hide()
{
    MenuState::Hide();
    StateMachine::getInstance()->popState();
}

void Menus::OptionVolumes::LostFocus()
{
    Options::GotFocus();
    getWidgetByIndex(7)->SetListener(0);
}

void Menus::InfoHelp::GotFocus()
{
    Infos::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->SetListener(this);
    arrows->SetPageCount(s_helpPageCount, 0, !unknown112);
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button2, true);
}

void Menus::InfoStatistics::GotFocus()
{
    Infos::GotFocus();
    static_cast<Widgets::IGMenu*>(getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button1, true);
}

void Menus::OptionControls::GotFocus()
{
    Options::GotFocus();
    static_cast<Widgets::IGMenu*>(getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button1, true);
}

void Menus::Achievement::GotFocus()
{
    MenuState::GotFocus();
    getWidgetByIndex(10)->SetListener(this);
}

void Menus::BlockingTutorial::GotFocus()
{
    MenuState::GotFocus();
    getWidgetByIndex(24)->SetListener(this);
}

void Menus::Tutorial::GotFocus()
{
    MenuState::GotFocus();
    getWidgetByIndex(23)->SetListener(this);
}

void Menus::Tutorial::Show()
{
    MenuState::Show();
    SoundManager::getInstance()->fireAndForget(106, 0, false, 0);
}

void Menus::Achievement::Show()
{
    MenuState::Show();
    SoundManager::getInstance()->fireAndForget(105, 0, false, 0);
    displayTime = 5000;
}

bool Menus::Confirm::Notify(const MenuWidget* widget, int event)
{
    MenuState::Notify(widget, event);
    MenuManager* manager = MenuManager::getInstance();
    if (widget != GetWidget())
        return false;
    if (event != 1) {
        if (exitOnConfirm)
            exitOnConfirm = false;
        return false;
    }
    confirmed = static_cast<const Widgets::Dialog*>(widget)->GetPressedButton() == 11;
    if (exitOnConfirm && confirmed)
        Application::GetInstance()->ExitApplication();
    if (exitOnConfirm)
        exitOnConfirm = false;
    manager->pop(true);
    return true;
}

bool Menus::Confirm::Confirmed() const { return confirmed; }

bool Menus::MainMenu::GameContinue() const { return gameContinue; }

namespace {

inline int settingsPageCount(const MenuManager* manager)
{
    return GSLoading::isGameLoaded() && manager->areCheatsUnlocked() ? 2 : 2;
}

}  // namespace

bool Menus::OptionVolumes::Notify(const MenuWidget* widget, int event)
{
    if (Options::Notify(widget, event))
        return true;
    Widgets::Volumes* volumes =
        static_cast<Widgets::Volumes*>(MenuManager::getInstance()->getWidgetByIndex(7));
    if (widget != volumes)
        return false;
    const int previous = selectedChannel;
    switch (event) {
    case 1:
        if (--selectedChannel < -2)
            selectedChannel = SoundManager::getInstance()->getPlaylistCount() - 1;
        break;
    case 2:
        if (++selectedChannel >= SoundManager::getInstance()->getPlaylistCount())
            selectedChannel = -2;
        break;
    default:
        return false;
    }
    if (previous == selectedChannel)
        return false;
    volumes->SetPlaylist(selectedChannel);
    volumes->UpdateLocalization();
    return true;
}

void Menus::OptionGameSettings::LostFocus()
{
    InGameMenu::LostFocus();
    MenuManager* manager = MenuManager::getInstance();
    manager->allowCheatsUnlock(false);
    manager->getWidgetByIndex(18)->SetListener(0);
    manager->getWidgetByIndex(28)->SetListener(0);
}

void Menus::ServiceWeaponShop::Refresh()
{
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Shop* shop = manager->getWidget<Widgets::Shop>(3);
    MenuWidget* cash = manager->getWidgetByIndex(16);
    Widgets::Arrows* arrows = manager->getWidget<Widgets::Arrows>(18);
    shop->Reset();
    Player* player = Player::s_player;
    const int count = MenuManager::s_WeaponShopDataCount;
    for (int i = 0; i != 4; ++i) {
        const int index = arrows->GetCurrentPage() * 4 + i;
        if (i >= count)
            break;
        const int price = static_cast<int>(MenuManager::s_WeaponShopData[index].price * scale);
        int flags;
        if (inGame || !MenuManager::s_WeaponShopData[index].restricted) {
            if (player->contextWord == 0 && (player->isRichAsCroesus() || price <= player->cash))
                flags = 7;
            else
                flags = 6;
        } else {
            flags = 4;
        }
        const int code = MenuManager::s_WeaponShopData[index].code;
        switch (MenuManager::s_WeaponShopData[index].type) {
        case 133:
            switch (code >> 16) {
            case 2:
                if (player->getMaxHealth() == player->getHealth())
                    flags &= ~1;
                break;
            case 1:
                if (player->armorContext == 200)
                    flags &= ~1;
                break;
            }
            break;
        }
        char frame[32];
        sprintf(frame, partFormat, MenuManager::s_WeaponShopData[index].frame,
                (flags & 1) ? selectedFrameSuffix : emptyText);
        shop->SetItem(i, MenuManager::s_WeaponShopData[index].textId, price, frame, flags);
    }
    shop->UpdateLocalization();
    cash->UpdateLocalization();
    arrows->UpdateLocalization();
}

void Menus::OptionGameSettings::Refresh()
{
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->SetPageCount(settingsPageCount(manager), 0, true);
}

void Menus::OptionGameSettings::GotFocus()
{
    Options::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    manager->allowCheatsUnlock(true);
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button3, true);
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->SetListener(this);
    int pageCount = 2;
    if (GSLoading::isGameLoaded() && manager->areCheatsUnlocked())
        pageCount = 2;
    arrows->SetPageCount(pageCount, 0, true);
    manager->getWidgetByIndex(28)->SetListener(this);
}

void Menus::OptionLanguage::GotFocus()
{
    Options::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button2, true);
    manager->getWidgetByIndex(9)->SetListener(this);
}

void Menus::OptionVolumes::GotFocus()
{
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Volumes* volumes = static_cast<Widgets::Volumes*>(manager->getWidgetByIndex(7));
    selectedChannel = SoundManager::getInstance()->getPlaylist();
    volumes->SetPlaylist(selectedChannel);
    volumes->SetListener(this);
    Options::GotFocus();
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button0, true);
}

void MenuState::OnEvent(RenderFX::Event& event)
{
    const int count = widgetIds.count();
    MenuManager* manager = MenuManager::getInstance();
    bool focusedButton = false;
    if (event.type == 8 && strstr(event.characterName, "btn") == event.characterName) {
        menu->SetFocus(event.GetCharacterPath(), 0);
        focusedButton = true;
    }
    for (int index = 0; index < count && !event.consumed; ++index) {
        const int id = widgetIds.elements[index];
        MenuWidget* widget;
        if (id < 0 || id >= manager->widgetCount)
            widget = 0;
        else
            widget = manager->widgets[id];
        if (widget->IsVisible())
            widget->OnEvent(event);
    }
    if (!event.consumed && !focusedButton)
        return;
    if (event.consumed) {
        manager->consumeCursor();
        return;
    }
    event.consumed = true;
    manager->consumeCursor();
}

void MenuState::UpdateLocalization()
{
    const int count = widgetIds.count();
    MenuManager* manager = MenuManager::getInstance();
    for (int i = 0; i < count; ++i) {
        const int index = widgetIds[i];
        MenuWidget* widget = index < 0 ? 0 : manager->getWidgetByIndex(index);
        widget->UpdateLocalization();
    }
}

void Menus::ServiceMissions::GotFocus()
{
    Services::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button0, true);
    ScriptManager* scriptManager = ScriptManager::getInstance();
    ScriptList scripts;
    scriptManager->getAvailableMissionScripts(scripts, false);
    const Mission* mission = StoryManager::getInstance()->mission;
    int count;
    int index;
    if (scripts.size() == 0) {
        scriptManager->getAvailableMissionScripts(scripts, true);
        Widgets::Mission* missionWidget =
            static_cast<Widgets::Mission*>(manager->getWidgetByIndex(6));
        if (scripts.size() != 0) {
            missionWidget->script = scripts[0];
            count = 0;
            missionWidget->previousScript = scripts[0];
        } else {
            missionWidget->script = ScriptManager::getInstance()->currentScript;
            count = 0;
            missionWidget->previousScript = ScriptManager::getInstance()->currentScript;
        }
    } else {
        index = 0;
        count = 0;
        for (; index < scripts.size(); ++index) {
            if (mission->mission(scripts[index]->getMissionID()))
                ++count;
        }
    }
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->SetListener(this);
    arrows->SetPageCount(count, 0, true);
}

void Menus::Dialog::GotFocus()
{
    MenuState::GotFocus();
    GetWidget()->SetListener(this);
    MenuManager::getInstance()->clearFocus();
}

void Menus::InGameCarRental::GotFocus()
{
    ServiceCarRental::GotFocus();
    Widgets::IGMenu* menu =
        static_cast<Widgets::IGMenu*>(MenuManager::getInstance()->getWidgetByIndex(1));
    menu->HideButtons();
    menu->SetTitleText(0x103f);
}

void Menus::InGameWeaponShop::GotFocus()
{
    ServiceWeaponShop::GotFocus();
    Widgets::IGMenu* menu =
        static_cast<Widgets::IGMenu*>(MenuManager::getInstance()->getWidgetByIndex(1));
    menu->HideButtons();
    menu->SetTitleText(0x3017);
}

void Menus::InfoAchievements::GotFocus()
{
    Infos::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->SetListener(this);
    arrows->SetPageCount(3, 0, !unknown112);
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button0, true);
}

void Menus::ServiceCorruption::GotFocus()
{
    Services::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button3, true);
    Widgets::Corruption* corruption =
        static_cast<Widgets::Corruption*>(manager->getWidgetByIndex(5));
    corruption->SetListener(this);
    corruption->SetWantedLevel(WantedLevelManager::getInstance()->level);
}

// GCC emits these four backwards. The jump table of Infos::Notify has to be written before the first
// use of s_helpCategories: that gives s_helpCategories and the id arrays of the Service constructors an
// anchor block of their own (docs/matches/MenuState-ServiceConstructors-research.md).
bool Menus::InfoHelp::Notify(const MenuWidget* widget, int event)
{
    if (Infos::Notify(widget, event))
        return true;

    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    if (widget != arrows || (event != 1 && event != 2))
        return false;

    const int page = arrows->GetCurrentPage();
    int firstPage = 0;
    for (int category = 0; category < sizeof(s_helpCategories) / sizeof(s_helpCategories[0]); ++category) {
        const int pageCount = s_helpCategories[category].endPage - s_helpCategories[category].firstPage;
        const int categoryPage = page - firstPage;
        if (categoryPage < pageCount) {
            Widgets::Title* title = static_cast<Widgets::Title*>(manager->getWidgetByIndex(15));
            title->SetTextId(s_helpCategories[category].title);
            title->UpdateLocalization();
            const int textId = categoryPage + s_helpCategories[category].firstPage;
            Widgets::Help* help = static_cast<Widgets::Help*>(manager->getWidgetByIndex(13));
            help->SetTextId(textId);
            const char* icon = "empty";
            for (int entry = 0;
                 entry < sizeof(s_helpSpecializedEntries) / sizeof(s_helpSpecializedEntries[0]); ++entry) {
                if (s_helpSpecializedEntries[entry].textId == textId) {
                    icon = s_helpSpecializedEntries[entry].icon;
                    break;
                }
            }
            help->SetIcon(icon);
            help->UpdateLocalization();
            break;
        }
        firstPage += pageCount;
    }
    return true;
}

bool Menus::InfoAbout::Notify(const MenuWidget* widget, int event)
{
    if (Infos::Notify(widget, event))
        return true;

    MenuManager* manager = MenuManager::getInstance();
    if (widget == manager->getWidgetByIndex(18)) {
        switch (event) {
        case 1:
        case 2: {
            int first;
            int last;
            if (static_cast<const Widgets::Arrows*>(widget)->GetCurrentPage() == 1) {
                first = 0xb000;
                last = 0xb063;
            } else {
                first = 0;
                last = 0x169;
            }
            static_cast<Widgets::About*>(MenuManager::getInstance()->getWidgetByIndex(14))->SetStringIDs(first, last);
            return true;
        }
        }
    }

    if (widget == MenuManager::getInstance()->getWidgetByIndex(14)) {
        if (event == 1) {
            Menus::Dialog* confirm = reinterpret_cast<Menus::Dialog*>(manager->getState(confirmName));
            confirm->SetMessage(0x1025 - (StoryManager::getInstance()->mission->getState() != 4));
            manager->push(confirmName, false);
            unknown113 = true;
            return true;
        }
    }
    return false;
}

bool Menus::InfoAchievements::Notify(const MenuWidget* widget, int event)
{
    if (Infos::Notify(widget, event))
        return true;

    Widgets::Arrows* arrows =
        static_cast<Widgets::Arrows*>(MenuManager::getInstance()->getWidgetByIndex(18));
    if (widget != arrows || (event != 1 && event != 2))
        return false;

    Widgets::Title* title =
        static_cast<Widgets::Title*>(MenuManager::getInstance()->getWidgetByIndex(15));
    title->SetTextId(s_achievementCategories[arrows->GetCurrentPage()].textId);
    title->SetIcon(s_achievementCategories[arrows->GetCurrentPage()].icon);
    title->UpdateLocalization();

    Widgets::Achievements* achievements =
        static_cast<Widgets::Achievements*>(MenuManager::getInstance()->getWidgetByIndex(11));
    achievements->SetCategory(arrows->GetCurrentPage());
    if (event == 1) {
        achievements->Reset();
        achievements->UpdateLocalization();
    }
    return true;
}

bool Menus::Infos::Notify(const MenuWidget* widget, int event)
{
    if (InGameMenu::Notify(widget, event))
        return true;

    MenuManager* manager = MenuManager::getInstance();
    if (!(widget == manager->getWidgetByIndex(1) && event == 2 && !MenuManager::s_swipeAction))
        return false;

    switch (static_cast<const Widgets::IGMenu*>(widget)->GetLastPressedButton()) {
    case 0:
        SoundManager::getInstance()->fireAndForget(99, 0, false, 0);
        manager->switchTo(infoAchievementsName, false);
        break;
    case 1:
        SoundManager::getInstance()->fireAndForget(99, 0, false, 0);
        manager->switchTo(infoStatisticsName, false);
        break;
    case 2:
        SoundManager::getInstance()->fireAndForget(99, 0, false, 0);
        manager->switchTo(infoHelpName, false);
        break;
    case 3:
        SoundManager::getInstance()->fireAndForget(99, 0, false, 0);
        manager->switchTo(infoAboutName, false);
        break;
    case 4:
        manager->clearFocus();
        if (GSLoading::isGameLoaded()) {
            launchTwitter(Application::GetInstance()->GetStringManager()->GetLanguage());
            return true;
        }
        break;
    }
    return true;
}

void Menus::InfoAbout::LostFocus()
{
    MenuManager::getInstance()->getMenuFX()->SetVisible(koreanChartPath, false);
    MenuManager::getInstance()->getWidgetByIndex(18)->SetListener(0);
    MenuManager::getInstance()->getWidgetByIndex(14)->SetListener(0);
}

namespace Menus {

void arrowFix()
{
    MenuManager* manager = MenuManager::getInstance();
    manager->switchTo(serviceWeaponShopName, false);
    manager->switchTo(serviceCarRentalName, false);
    manager->switchTo(serviceMissionsName, false);
}

void loadProgress()
{
    bool resume = static_cast<MainMenu*>(MenuManager::getInstance()->getState(mainMenuName))->GameContinue();
    StoryManager::getInstance()->gameLoad(!resume);
}

}  // namespace Menus

void MenuState::GotFocus()
{
    const int count = widgetIds.count();
    MenuManager* manager = MenuManager::getInstance();
    const bool animate = manager->areAnimsEnabled();
    for (int index = 0; index < 35; ++index) {
        MenuWidget* widget = index < 0 ? 0 : manager->getWidgetByIndex(index);
        if (widget->IsVisible()) {
            int entry;
            for (entry = 0; entry < count; ++entry) {
                if (index == widgetIds[entry])
                    break;
            }
            if (entry < count)
                widget->Enable();
            else if (IsModal())
                widget->Disable();
            else if (widget->AutoHide())
                widget->Hide(animate);
        }
    }
    for (int entry = 0; entry < count; ++entry) {
        const int index = widgetIds[entry];
        MenuWidget* widget = index < 0 ? 0 : manager->getWidgetByIndex(index);
        if (!widget->IsVisible())
            widget->Show();
    }
}

void Menus::InGameMenu::GotFocus()
{
    MenuState::GotFocus();
    MenuManager::getInstance()->getWidgetByIndex(1)->SetListener(this);
    if (!StateMachine::s_isInMainMenu)
        DayTime::s_dayTime.refresh = true;
    RenderFX::ClearFonts(0);
}

void Menus::Map::EnableConfirmation()
{
    MenuManager* manager = MenuManager::getInstance();
    confirmationEnabled = true;
    Dialog* dialog = static_cast<Dialog*>(manager->getState(confirmName));
    dialog->SetMessage(0x1025 - (StoryManager::getInstance()->mission->getState() != 4));
    manager->push(confirmName, false);
}

int Menus::OptionGameSettings::GetOrientation()
{
    if (GS3DStuff::b_isAutoOri)
        return 2;
    return GS3DStuff::s_orientation != 3;
}

void Menus::Map::LostFocus()
{
    MenuState::LostFocus();
    MenuManager::getInstance()->cleanupMap();
    Application::s_isInIGMFirst = false;
}

// Inferred: the event goes through an inline function that returns a button action. It leaves no
// code, but it decides the branch estimates and with them the block order. The names are not from the game.
enum ButtonAction { ACTION_NONE, ACTION_CLOSE };
static inline ButtonAction getButtonAction(int event)
{
    if (event == 1)
        return ACTION_CLOSE;
    return ACTION_NONE;
}

// Closing the menu from a deeper level, or the pending mission sound, plays the close sound.
bool Menus::InGameMenu::Notify(const MenuWidget* widget, int event)
{
    MenuManager* manager = MenuManager::getInstance();
    if (widget != manager->getWidgetByIndex(1))
        return false;
    if (getButtonAction(event) != ACTION_CLOSE)
        return false;
    const int menuDepth = manager->isInGameMenu();
    const int depth = GetDepth();
    if (menuDepth < depth || (gMissionSoundHack && !Application::s_isInIGMFirst)) {
        gMissionSoundHack = false;
        SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
    }
    manager->pop(false);
    if (Player::s_player) {
        if (Player::s_player->getVehicle()) {
            if (LevelObject::s_type[Player::s_player->getVehicle()->typeIndex] == 6) {
                SoundManager* sound = SoundManager::getInstance();
                sound->overrideEnabled = true;
                sound->playEx(1734, 0, true, 1.0f, 0, true, 1.0f, 0);
                sound->overrideEnabled = false;
            }
        }
    }
    return true;
}

void Menus::OptionGameSettings::SetOrientation(stGameSetting::eOrientation orientation)
{
    if (orientation == stGameSetting::LandscapeRight) {
        GS3DStuff::SetCurrentOrientation(glitch::video::EOO_90);
        GS3DStuff::b_isAutoOri = false;
    } else if (orientation == stGameSetting::Automatic) {
        GS3DStuff::b_isAutoOri = true;
    } else if (__builtin_expect(orientation != stGameSetting::LandscapeLeft, 0)) {
        return;
    } else {
        GS3DStuff::SetCurrentOrientation(glitch::video::EOO_270);
        GS3DStuff::b_isAutoOri = orientation;
    }
}

void Menus::OptionGameSettings::SetOrientation(int orientation)
{
    SetOrientation(static_cast<stGameSetting::eOrientation>(orientation));
}

void Menus::ServiceMissions::Show()
{
    MenuWidget* arrows = getWidgetByIndex(18);
    arrows->SetListener(this);
    _ZN7Widgets6Arrows16ResetCurrentPageEv(arrows);
    arrows->GetListener()->Notify(arrows, 1);
}

// The tutorials look their widget up in place: the accessor's result would be the second
// operand of the comparison, which retail has the other way round.
bool Menus::Tutorial::Notify(const MenuWidget* widget, int event)
{
    if (MenuState::Notify(widget, event))
        return true;
    MenuManager* manager = MenuManager::getInstance();
    MenuWidget* tutorial = 0;
    if (23 < manager->widgetCount)
        tutorial = manager->widgets[23];
    if (tutorial == widget && event == 1) {
        manager->closeTutorial();
        SoundManager::getInstance()->fireAndForget(107, 0, false, 0);
        return true;
    }
    return false;
}

bool Menus::BlockingTutorial::Notify(const MenuWidget* widget, int event)
{
    if (Tutorial::Notify(widget, event))
        return true;
    MenuManager* manager = MenuManager::getInstance();
    MenuWidget* tutorial = 0;
    if (24 < manager->widgetCount)
        tutorial = manager->widgets[24];
    if (tutorial == widget && event == 1) {
        manager->pop(true);
        SoundManager::getInstance()->fireAndForget(107, 0, false, 0);
        return true;
    }
    return false;
}

bool Menus::ServiceMissions::Notify(const MenuWidget* widget, int event)
{
    if (Services::Notify(widget, event))
        return true;
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    if (widget != arrows)
        return false;
    switch (event) {
    case 1:
    case 2:
        break;
    default:
        return false;
    }

    ScriptManager* scriptManager = ScriptManager::getInstance();
    ScriptList scripts;
    scriptManager->getAvailableMissionScripts(scripts, false);
    const Mission* mission = StoryManager::getInstance()->mission;
    Application::GetInstance();
    arrows->GetCurrentPage();

    Script* chosen = 0;
    const Structs::Mission* record = 0;
    int valid = 0;
    for (int index = 0; static_cast<unsigned int>(scripts.end() - scripts.begin()) > index
                        && arrows->GetCurrentPage() >= valid; ++index) {
        record = mission->mission(scripts[index]->getMissionID());
        if (record) {
            chosen = scripts[index];
            ++valid;
        }
    }

    Widgets::Mission* missionWidget = static_cast<Widgets::Mission*>(manager->getWidgetByIndex(6));
    if (!record && missionWidget->GetScript())
        record = mission->mission(missionWidget->GetScript()->getMissionID());
    missionWidget->SetScript(chosen);
    missionWidget->UpdateLocalization();

    Widgets::Title* title = static_cast<Widgets::Title*>(manager->getWidgetByIndex(15));
    if (record && missionWidget->Available())
        title->SetTextId(record->titleTextId);
    else
        title->SetTextId(0x1054);
    title->UpdateLocalization();
    return true;
}

// The null test keeps GCC's first range pass from merging this lookup with the next one:
// retail loads the widget table again for the second widget.
static inline MenuWidget* findWidget(const MenuManager* manager, int index)
{
    MenuWidget* widget = manager->getWidgetByIndex(index);
    if (!widget)
        return 0;
    return widget;
}

bool Menus::Map::Notify(const MenuWidget* widget, int event)
{
    if (InGameMenu::Notify(widget, event))
        return true;
    MenuManager* manager = MenuManager::getInstance();
    if (widget != manager->getWidgetByIndex(1) || event != 2)
        return false;
    switch (static_cast<const Widgets::IGMenu*>(widget)->GetLastPressedButton()) {
    case 0:
        manager->push(serviceMissionsName, false);
        break;
    case 1:
        manager->push(optionVolumesName, false);
        break;
    case 2:
        manager->push(infoAchievementsName, false);
        break;
    case 3: {
        confirmationEnabled = true;
        Dialog* dialog = static_cast<Dialog*>(manager->getState(confirmName));
        dialog->SetMessage(0x1025 - (StoryManager::getInstance()->mission->getState() != 4));
        manager->push(confirmName, false);
        break;
    }
    }
    return true;
}

bool Menus::ServiceCarRental::Notify(const MenuWidget* widget, int event)
{
    if (Services::Notify(widget, event))
        return true;
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(findWidget(manager, 18));
    Widgets::Shop* shop = static_cast<Widgets::Shop*>(findWidget(manager, 3));
    MenuWidget* cash = manager->getWidgetByIndex(16);
    if (widget == arrows) {
        if (event != 1 && event != 2)
            return false;
        shop->Reset();
        Player* player = Player::s_player;
        for (int i = 0; i < 4; ++i) {
            const int index = arrows->GetCurrentPage() * 4 + i;
            if (index >= MenuManager::s_CarRentalDataCount)
                break;
            const int price = static_cast<int>(MenuManager::s_CarRentalData[index]->price * scale);
            const char* name;
            const char* suffix;
            int flags;
            if (player->contextWord == 0 && (player->isRichAsCroesus() || price <= player->cash)) {
                flags = 7;
                name = MenuManager::s_CarRentalData[index]->frame;
                suffix = selectedFrameSuffix;
            } else {
                flags = 6;
                name = MenuManager::s_CarRentalData[index]->frame;
                suffix = emptyText;
            }
            char frame[32];
            sprintf(frame, partFormat, name, suffix);
            shop->SetItem(i, MenuManager::s_CarRentalData[index]->textId, price, frame, flags);
        }
        shop->UpdateLocalization();
        cash->UpdateLocalization();
        arrows->UpdateLocalization();
        return true;
    }
    if (widget != shop)
        return false;
    if (event == 1 && !MenuManager::s_swipeAction) {
        const int item = shop->GetSelectedItem();
        selectedVehicle = arrows->GetCurrentPage() * 4 + item;
        static_cast<Dialog*>(manager->getState(confirmName))->SetMessage(0x1029);
        manager->push(confirmName, false);
        return true;
    }
    return false;
}

bool Menus::ServiceWeaponShop::Notify(const MenuWidget* widget, int event)
{
    if (Services::Notify(widget, event))
        return true;
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(findWidget(manager, 18));
    Widgets::Shop* shop = static_cast<Widgets::Shop*>(findWidget(manager, 3));
    if (widget == arrows) {
        if (event != 1 && event != 2)
            return false;
        Refresh();
        return true;
    }
    if (widget != shop)
        return false;
    if (event == 1 && !MenuManager::s_swipeAction) {
        const int item = shop->GetSelectedItem();
        selectedWeapon = arrows->GetCurrentPage() * 4 + item;
        static_cast<Dialog*>(manager->getState(confirmName))->SetMessage(0x1028);
        manager->push(confirmName, false);
        return true;
    }
    return false;
}

bool Menus::ServiceCorruption::Notify(const MenuWidget* widget, int event)
{
    if (Services::Notify(widget, event))
        return true;
    MenuManager* manager = MenuManager::getInstance();
    Widgets::Corruption* corruption =
        static_cast<Widgets::Corruption*>(manager->getWidgetByIndex(5));
    if (widget != corruption)
        return false;
    if (event != 1)
        return false;
    SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
    int level = WantedLevelManager::getInstance()->level;
    Player* player = Player::s_player;
    if (level > 0 && (__builtin_expect(player->isRichAsCroesus(), 1) || player->cash >= 5000)) {
        --level;
        WantedLevelManager::getInstance()->forceWantedLevel(level);
        player->subCash(5000);
        corruption->SetWantedLevel(level);
        UpdateLocalization();
        return true;
    }
    return false;
}

bool Menus::Options::Notify(const MenuWidget* widget, int event)
{
    if (InGameMenu::Notify(widget, event))
        return true;
    MenuManager* manager = MenuManager::getInstance();
    const Widgets::IGMenu* menu = static_cast<const Widgets::IGMenu*>(manager->getWidgetByIndex(1));
    if (widget != menu)
        return false;
    if (event == 2 && !MenuManager::s_swipeAction) {
        SoundManager::getInstance()->fireAndForget(99, 0, false, 0);
        switch (menu->GetLastPressedButton()) {
        case 0:
            manager->switchTo(optionVolumesName, false);
            break;
        case 1:
            manager->switchTo(optionControlsName, false);
            break;
        case 2:
            manager->switchTo(optionLanguageName, false);
            break;
        case 3:
            manager->switchTo(optionGameSettingsName, false);
            break;
        }
        return true;
    }
    return false;
}

bool Menus::Services::Notify(const MenuWidget* widget, int event)
{
    gMissionSoundHack = true;
    if (InGameMenu::Notify(widget, event))
        return true;
    MenuManager* manager = MenuManager::getInstance();
    const Widgets::IGMenu* menu = static_cast<const Widgets::IGMenu*>(manager->getWidgetByIndex(1));
    if (widget != menu)
        return false;
    if (event == 2 && !MenuManager::s_swipeAction) {
        SoundManager::getInstance()->fireAndForget(99, 0, false, 0);
        switch (menu->GetLastPressedButton()) {
        case 0:
            manager->switchTo(serviceMissionsName, false);
            break;
        case 1:
            manager->switchTo(serviceWeaponShopName, false);
            break;
        case 2:
            manager->switchTo(serviceCarRentalName, false);
            break;
        case 3:
            manager->switchTo(serviceCorruptionName, false);
            break;
        }
        return true;
    }
    return false;
}

static const char numberFormat[] __attribute__((section(".rodata._ZL12numberFormat"))) =
    "%d";
static const char paddedNumberFormat[] __attribute__((section(".rodata._ZL18paddedNumberFormat"))) =
    "%d%d";

void Menus::Achievement::SetAchievement(const AchievementManager::Achievement* achievement)
{
    Widgets::Achievement* widget = static_cast<Widgets::Achievement*>(getWidgetByIndex(10));
    widget->SetTitle(achievement->title);

    char icon[16] = "achievement";
    char number[16];
    if (achievement->icon < 10)
        sprintf(number, paddedNumberFormat, 0, achievement->icon);
    else
        sprintf(number, numberFormat, achievement->icon);
    strcat(icon, number);
    widget->SetIcon(icon);
}

void Menus::Achievement::Update()
{
    displayTime = static_cast<int>(displayTime - StateMachine::getInstance()->getTimeStamp());
    ScriptManager* scripts = ScriptManager::getInstance();
    StoryManager* story = StoryManager::getInstance();
    if (displayTime < 0 || scripts->isInCinematic() ||
        (story->mission->getState() != 0 && story->mission->getState() != 4) ||
        CHudManager::s_hudManager->isAnyMessageDisplayed()) {
        MenuManager::getInstance()->pop(true);
    }
}

void MenuState::Hide()
{
    MenuManager* manager = MenuManager::getInstance();
    bool animate = manager->areAnimsEnabled() ? s_isAnimatedHide : false;
    if (depth == 1) {
        for (int index = 0; index < 35; ++index) {
            MenuWidget* widget = manager->getWidgetByIndex(index);
            if (widget && widget->IsVisible() && widget->AutoHide())
                widget->Hide(animate);
        }
    }
    depth = 0;
}

void Menus::ServiceCarRental::GotFocus()
{
    Services::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    manager->getWidgetByIndex(3)->SetListener(this);
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button2, true);
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->SetListener(this);
    arrows->SetPageCount((MenuManager::s_CarRentalDataCount - 1) / 4 + 1,
                         selectedVehicle >= 0 ? selectedVehicle / 4 : 0, true);
    RenderFX::ClearFonts(0);
}

void Menus::ServiceWeaponShop::GotFocus()
{
    Services::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    manager->getWidgetByIndex(3)->SetListener(this);
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button1, true);
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->SetListener(this);
    arrows->SetPageCount((MenuManager::s_WeaponShopDataCount - 1) / 4 + 1,
                         selectedWeapon >= 0 ? selectedWeapon / 4 : 0, true);
    RenderFX::ClearFonts(0);
}

void Menus::MainMenu::GotFocus()
{
    MenuState::GotFocus();
    Widgets::MainMenu* menu = static_cast<Widgets::MainMenu*>(getWidgetByIndex(0));
    menu->SetListener(this);
    menu->SetButtonInfo(Widgets::MainMenu::Button0, 0x102a, SaveGame::Exists(), true);
    menu->SetButtonInfo(Widgets::MainMenu::Button1, 0x1026, true, true);
    menu->SetButtonInfo(Widgets::MainMenu::Button2, 0x1033, true, true);
    menu->SetButtonInfo(Widgets::MainMenu::Button3, 0x1034, true, true);
    DayTime::s_dayTime.refresh = false;
    RenderFX::ClearFonts(0);
}

void Menus::InfoAbout::GotFocus()
{
    Infos::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1))
        ->SetActiveButton(Widgets::IGMenu::Button3, true);
    if (__builtin_expect(Application::GetInstance()->GetStringManager()->GetLanguage() == 6, 0))
        manager->getMenuFX()->SetVisible(koreanChartPath, true);
    Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(manager->getWidgetByIndex(18));
    arrows->ResetCurrentPage();
    arrows->SetPageCount(2, 0, true);
    arrows->SetListener(this);
    MenuManager::getInstance()->getWidgetByIndex(14)->SetListener(this);
}

void Menus::ServiceCarRental::Update(int elapsed)
{
    MenuState::Update(elapsed);
    if (selectedVehicle < 0)
        return;
    MenuManager* manager = MenuManager::getInstance();
    Confirm* confirmation = static_cast<Confirm*>(manager->getState(confirmName));
    if (confirmation->Confirmed()) {
        Player* player = Player::s_player;
        const int price = static_cast<int>(MenuManager::s_CarRentalData[selectedVehicle]->price * scale);
        if (player->isRichAsCroesus() || price <= player->cash) {
            Vehicle* vehicle = GameObjectManager::s_gom->CreateGameObjectFromMetatype(
                MenuManager::s_CarRentalData[selectedVehicle]->metatype);
            player->setLastUsedVehicle(vehicle);
            vehicle->showHighlight(1);
            vehicle->enable();
            vehicle->physics->SetPhysicInfo(*player->physics, 0, 0);
            vehicle->rent(true);
            vehicle->OnSpawn();
            vehicle->Stop();
            Player::s_player->parkVehicle(Player::s_player->GetPosition(), true);
            player->subCash(price);
            CHudManager::s_hudManager->cash->refresh();
            manager->getWidgetByIndex(16)->UpdateLocalization();
            SoundManager::getInstance()->fireAndForget(0x105, 0, false, 0);
        }
    } else {
        SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
    }
    selectedVehicle = -1;
}

void Menus::ServiceWeaponShop::Update(int elapsed)
{
    MenuState::Update(elapsed);
    if (selectedWeapon < 0)
        return;
    MenuManager* manager = MenuManager::getInstance();
    Confirm* confirmation = static_cast<Confirm*>(manager->getState(confirmName));
    if (confirmation->Confirmed()) {
        Player* player = Player::s_player;
        const int price = static_cast<int>(MenuManager::s_WeaponShopData[selectedWeapon].price * scale);
        if (player->isRichAsCroesus() || price <= player->cash) {
            const int code = MenuManager::s_WeaponShopData[selectedWeapon].code;
            const int value = code >> 16;
            switch (code & 0xffff) {
            case 133:
                switch (value) {
                case 1:
                    player->armorContext = 0;
                    player->addArmor(200);
                    break;
                case 2:
                    player->health = player->getMaxHealth();
                    break;
                }
                break;
            case 251: {
                WeaponManager* weapons = Application::GetInstance()->GetWeaponManager();
                const int type = weapons->unlockWeapon(value, Player::s_player->getWeaponInfos(), true);
                Weapon* previous = Player::s_player->getCurrentWeapon();
                Player::s_player->switchWeapon(type);
                if (Player::s_player->isInAVehicle()
                    && !weapons->isWeaponUsableFromVehicle(*Player::s_player, Player::s_player->getCurrentWeapon())) {
                    if (previous)
                        Player::s_player->switchWeapon(previous->getWeaponType());
                    else
                        Player::s_player->switchWeapon(1);
                }
                break;
            }
            }
            player->subCash(price);
            CHudManager::s_hudManager->cash->refresh();
            manager->getWidgetByIndex(16)->UpdateLocalization();
            SoundManager::getInstance()->fireAndForget(0x109, 0, false, 0);
            Refresh();
        }
    } else {
        SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
    }
    selectedWeapon = -1;
}

void Menus::ServiceMissions::Update(int)
{
    MenuManager* manager = MenuManager::getInstance();
    Confirm* confirmation = static_cast<Confirm*>(manager->getState(confirmName));
    if (startPending) {
        startPending = false;
        if (confirmation->Confirmed()) {
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            static_cast<Widgets::Mission*>(manager->getWidgetByIndex(6))->Start();
            arrowFix();
            manager->popTo(mapName, true, true);
            manager->closeTutorial();
            manager->missionSelected = true;
            GS3DStuff::streamingInit();
        } else {
            SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
        }
    }
    if (abortPending) {
        abortPending = false;
        if (confirmation->Confirmed()) {
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            static_cast<Widgets::Mission*>(manager->getWidgetByIndex(6))->Abort();
            arrowFix();
            manager->popTo(mapName, true, true);
            manager->closeTutorial();
            if (ScriptManager::getInstance()->isChapterStartup(ScriptManager::getInstance()->currentScript))
                manager->missionSelected = true;
        } else {
            SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
            arrowFix();
        }
    }
    if (restartPending) {
        restartPending = false;
        if (confirmation->Confirmed()) {
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            Widgets::Mission* mission = static_cast<Widgets::Mission*>(manager->getWidgetByIndex(6));
            mission->Abort();
            mission->Start();
            arrowFix();
            manager->popTo(mapName, true, true);
            manager->closeTutorial();
            manager->missionSelected = true;
            GS3DStuff::streamingInit();
        } else {
            SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
            arrowFix();
        }
    }
    if (replayPending) {
        replayPending = false;
        if (confirmation->Confirmed()) {
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            Widgets::Mission* mission = static_cast<Widgets::Mission*>(manager->getWidgetByIndex(6));
            SaveGame save;
            if (mission->previousScript == mission->script)
                mission->Abort();
            if (save.MiniSaveCurrentMissionID() != mission->script->getMissionID()) {
                mission->Start();
            } else {
                save.MiniSaveLoad();
                mission->previousScript = mission->script;
            }
            arrowFix();
            manager->popTo(mapName, true, true);
            manager->closeTutorial();
            manager->missionSelected = true;
            GS3DStuff::streamingInit();
        } else {
            SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
            arrowFix();
        }
    }
}

void Menus::InfoStatistics::OnFSCommand(const char* command, const char* args)
{
    if (strcmp(command, updateStatisticsCommand) == 0) {
        Widgets::Statistics* widget = static_cast<Widgets::Statistics*>(MenuManager::getInstance()->getWidgetByIndex(12));
        widget->Update(unknown113);
        unknown113 = false;
    }
}

void Menus::InfoAchievements::OnFSCommand(const char* command, const char* args)
{
    if (strcmp(command, updateAchievementsCommand) == 0) {
        Widgets::Achievements* widget = static_cast<Widgets::Achievements*>(MenuManager::getInstance()->getWidgetByIndex(11));
        widget->Update(unknown113);
        unknown113 = false;
    }
}

void Menus::InfoAbout::OnFSCommand(const char* command, const char* args)
{
    if (strcmp(command, updateAboutCommand) == 0) {
        Widgets::About* widget = static_cast<Widgets::About*>(MenuManager::getInstance()->getWidgetByIndex(14));
        widget->Update(unknown114);
        unknown114 = false;
    }
}

void Menus::Map::Update(int elapsed)
{
    MenuState::Update(elapsed);
    inputDelay = static_cast<int>(inputDelay - StateMachine::getInstance()->getTimeStamp());
    MenuManager* manager = MenuManager::getInstance();
    if (confirmationEnabled || Back_to_MainMenu) {
        confirmationEnabled = false;
        Confirm* confirmation = static_cast<Confirm*>(manager->getState(confirmName));
        if (confirmation->Confirmed() || Back_to_MainMenu) {
            Back_to_MainMenu = false;
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            if (StoryManager::getInstance()->mission->getState() != 4) {
                SaveGame save;
                save.SampleAndSave(SaveGame::GetDefaultFilename());
            } else {
                StoryManager::getInstance()->missionAbort();
            }
            SideMissionManager::stop(true);
            CHudManager* hud = CHudManager::s_hudManager;
            hud->message196->clearMessage(false);
            hud->message204->clearMessage(false);
            MenuManager::getInstance()->resetHasTutorialActive();
            MenuManager::getInstance()->setText(MenuManager::TextTutorial, -1, 0);
            StoryManager::getInstance()->mission->idle();
            Player::s_player->switchContext(Player::CONTEXT_0, false);
            for (int text = 0; text < MenuManager::TextCount; ++text)
                manager->setText(static_cast<MenuManager::eText>(text), -1, 0);
            manager->enableAnims(false);
            manager->popAll(false);
            StateMachine::getInstance()->popState();
            SoundManager::getInstance()->endCutscene();
            SoundManager::getInstance()->playLowFpsMusic(13, true);
            SaveGame save;
            save.SampleAndSave(SaveGame::GetDefaultFilename());
            SaveGame::s_missionInterLockID.clear();
            SaveGame::s_missionInterLockValue.clear();
            StateMachine::getInstance()->pushState<GSMainMenu>();
            if (Player::s_player->getVehicle())
                Player::s_player->moveOutOfVehicle(true);
            for (LevelObject* object = GameObjectManager::s_gom->GetFirst(2); object; object = object->next) {
                switch (object->getType()) {
                case LevelObject::TYPE_11:
                    object->clean();
                    break;
                }
            }
            Player::s_player->switchWeapon(1);
            Player::s_player->init();
            if (hud->miniMap)
                hud->miniMap->deregisterAllForMapTracking();
            Application::GetInstance()->controlManager->exit();
            CameraManager::getInstance()->updateUpVector(0.0f);
            ScriptManager::getInstance()->getScript(80, Script::TYPE_0)->run();
            return;
        }
        SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
    }
    if (manager->consumedCursors() <= 0) {
        manager->updateMap();
        manager->updateMarkers(elapsed);
    }
}

void Menus::MainMenu::Update(int elapsed)
{
    MenuState::Update(elapsed);
    if (confirmPending) {
        confirmPending = false;
        if (static_cast<Confirm*>(MenuManager::getInstance()->getState(confirmName))->Confirmed()) {
            gameContinue = false;
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            loadProgress();
            SoundManager::getInstance()->stopLowFpsMusic();
            StateMachine::getInstance()->popState();
        } else {
            SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
        }
    }
}

void Menus::InfoAbout::Update(int elapsed)
{
    Infos::Update(elapsed);
    if (unknown113) {
        unknown113 = false;
        if (static_cast<Confirm*>(MenuManager::getInstance()->getState(confirmName))->Confirmed()) {
            Widgets::About* about = static_cast<Widgets::About*>(MenuManager::getInstance()->getWidgetByIndex(14));
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            openBrowser(about->GetURL());
        } else {
            SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
        }
    }
}

void Menus::Map::GotFocus()
{
    InGameMenu::GotFocus();
    inputDelay = 250;
    focusPending = true;
    MenuManager* manager = MenuManager::getInstance();
    Widgets::IGMenu* menu = static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1));
    menu->SetButtonInfo(Widgets::IGMenu::Button0, 0x1032, true);
    menu->SetButtonInfo(Widgets::IGMenu::Button1, 0x1033, true);
    menu->SetButtonInfo(Widgets::IGMenu::Button2, 0x1034, true);
    menu->SetButtonInfo(Widgets::IGMenu::Button3, 0x100f, true);
    menu->SetTitleText(0x105b);
    menu->SetBackButtonText(0x102b);
    menu->GoToFrame(fourButtonMenuFrame);

    Widgets::Objective* objective =
        static_cast<Widgets::Objective*>(manager->getWidgetByIndex(2));
    int text = StoryManager::getInstance()->mission->getLastObjectiveText();
    if (ScriptManager::getInstance()->objectiveOverride() != 0) {
        objective->SetObjectiveText(0x3150);
    } else {
        if (text == -1)
            text = 0x105f;
        objective->SetObjectiveText(text);
    }
    manager->initMap();
    static_cast<Widgets::BlackBox*>(manager->getWidgetByIndex(29))
        ->SetState(Widgets::BlackBox::StateOne);
    menu->SetActiveButton(Widgets::IGMenu::Button5, false);
    Application::s_isInIGMFirst = true;
}

bool Menus::MainMenu::Notify(const MenuWidget* widget, int event)
{
    if (MenuState::Notify(widget, event))
        return true;

    MenuManager* manager = MenuManager::getInstance();
    if (widget != manager->getWidgetByIndex(0))
        return false;

    switch (event) {
    case 1:
        switch (static_cast<const Widgets::MainMenu*>(widget)->GetPressedButton()) {
        case 0:
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            gameContinue = true;
            loadProgress();
            SoundManager::getInstance()->stopLowFpsMusic();
            StateMachine::getInstance()->popState();
            GS3DStuff::streamingInit();
            return true;
        case 1:
            if (SaveGame::Exists()) {
                confirmPending = true;
                static_cast<Dialog*>(manager->getState(confirmName))->SetMessage(0x1027);
                manager->push(confirmName, false);
                return true;
            }
            SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
            loadProgress();
            SoundManager::getInstance()->stopLowFpsMusic();
            StateMachine::getInstance()->popState();
            return true;
        case 2:
            manager->push(optionVolumesName, false);
            break;
        case 3:
            manager->push(infoAchievementsName, false);
            break;
        }
        return true;
    case 3:
        SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
        manager->clearFocus();
        SoundManager::getInstance()->pauseAllSounds();
        SoundManager::getInstance()->stopLowFpsMusic();
        CreateGLLive(Application::GetInstance()->IGPGLLIVELanguageSwitch(
            Application::GetInstance()->GetStringManager()->GetLanguage(), true));
        return false;
    case 4:
        if (!Application::s_isIGPFinishedRelease)
            return false;
        appDebugLog(gameloftTag, igpPressedMessage);
        SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
        manager->clearFocus();
        SoundManager::getInstance()->pauseAllSounds();
        SoundManager::getInstance()->stopLowFpsMusic();
        createIGP(Application::GetInstance()->IGPGLLIVELanguageSwitch(
            Application::GetInstance()->GetStringManager()->GetLanguage(), false));
        return false;
    }
    return false;
}

template <typename T>
static inline void SafeDeleteArray(T*& pointer)
{
    delete[] pointer;
    pointer = 0;
}

Menus::OptionGameSettings::~OptionGameSettings()
{
    const int count = ScriptManager::getInstance()->getGameSettingCount();
    for (int i = 0; i < count; i++) {
        int*& scripts = chapterScripts[i];
        SafeDeleteArray(scripts);
    }
    SafeDeleteArray(chapterScripts);
    SafeDeleteArray(chapterScriptCounts);
}

// --- Android helpers ---------------------------------------------------------------------

void hideStatusBar()
{
}

void openBrowser(const char*)
{
}

int CreateGLLive(int mode)
{
    return nativeOpenGLive(mode);
}

void launchTwitter(int)
{
    nativeOpenBrowser(twitterUrl);
}

// --- Constructors ------------------------------------------------------------------

MenuState::MenuState(const char* name)
    : MenuFX::State(name), widgetIds(), unknown104(false), depth(0)
{
}

MenuState::~MenuState()
{
}

namespace Menus {

Tutorial::Tutorial(const char* name) : MenuState(name)
{
    const int ids[] = { 23 };
    widgetIds.append(ids, 1);
}

BlockingTutorial::BlockingTutorial()
    : Tutorial(blockingTutorialName)
{
    gameswf::array<int>* ids = &widgetIds;
    for (int i = 0; i < ids->size; ++i) {
        if (ids->elements[i] == 23) {
            ids->remove(i);
            break;
        }
    }
    const int widgetId = 24;
    ids->append(&widgetId, 1);
}

Achievement::Achievement()
    : MenuState(achievementName), displayTime(0)
{
    const int widgetId = 10;
    widgetIds.append(&widgetId, 1);
}

InGameMenu::InGameMenu(const char* name) : MenuState(name)
{
    const int ids[] = { 29, 1 };
    widgetIds.append(ids, 2);
}

Map::Map()
    : InGameMenu(mapName), confirmationEnabled(false), focusPending(false), inputDelay(0)
{
    const int ids[] = { 2, 4 };
    widgetIds.append(ids, 2);
}

Services::Services(const char* name) : InGameMenu(name)
{
    const int ids[] = { 17, 19 };
    widgetIds.append(ids, 2);
}

ServiceMissions::ServiceMissions()
    : Services(serviceMissionsName), startPending(false), abortPending(false),
      restartPending(false), replayPending(false)
{
    const int ids[] = { 6, 18, 15 };
    widgetIds.append(ids, 3);
}

ServiceWeaponShop::ServiceWeaponShop(const char* name)
    : Services(name), scale(1.0f), inGame(false), selectedWeapon(-1)
{
    const int ids[] = { 17, 16, 3, 18, 20 };
    widgetIds.append(ids, 5);
}

InGameWeaponShop::InGameWeaponShop()
    : ServiceWeaponShop(inGameWeaponShopName)
{
    gameswf::array<int>* ids = &widgetIds;
    for (int i = 0; i < ids->size; ++i) {
        if (ids->elements[i] == 19) {
            ids->remove(i);
            break;
        }
    }
    scale = 0.75f;
    inGame = true;
}

ServiceCarRental::ServiceCarRental(const char* name)
    : Services(name), scale(1.0f), selectedVehicle(-1)
{
    const int ids[] = { 16, 3, 18, 20 };
    widgetIds.append(ids, 4);
}

InGameCarRental::InGameCarRental()
    : ServiceCarRental(inGameCarRentalName)
{
    gameswf::array<int>* ids = &widgetIds;
    for (int i = 0; i < ids->size; ++i) {
        if (ids->elements[i] == 19) {
            ids->remove(i);
            break;
        }
    }
    scale = 0.75f;
}

ServiceCorruption::ServiceCorruption()
    : Services(serviceCorruptionName)
{
    const int ids[] = { 16, 5 };
    widgetIds.append(ids, 2);
}

Options::Options(const char* name) : InGameMenu(name)
{
    const int ids[] = { 17, 19 };
    widgetIds.append(ids, 2);
}

OptionVolumes::OptionVolumes()
    : Options(optionVolumesName), selectedChannel(-2)
{
    const int widgetId = 7;
    widgetIds.append(&widgetId, 1);
}

OptionControls::OptionControls()
    : Options(optionControlsName)
{
    const int widgetId = 8;
    widgetIds.append(&widgetId, 1);
}

OptionLanguage::OptionLanguage()
    : Options(optionLanguageName)
{
    const int widgetId = 9;
    widgetIds.append(&widgetId, 1);
}

// Reads one int array of script ids per chapter.
OptionGameSettings::OptionGameSettings()
    : Options(optionGameSettingsName)
{
    int ids[2];
    ids[0] = 18;
    ids[1] = 28;
    widgetIds.append(ids, 2);
    __builtin_memset(selections, 0, sizeof(selections));
    ResStream resource("./ChapterScripts.pyarray", 1);
    DataStream stream(resource, DataStream::LittleEndian);
    const int count = ScriptManager::getInstance()->getGameSettingCount();
    const char* const source =
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Menus\\MenuState.cpp";
    chapterScripts = static_cast<int**>(CustomAlloc(count * sizeof(int*), source, 1872, 2));
    chapterScriptCounts = static_cast<int*>(CustomAlloc(count * sizeof(int), source, 1873, 2));
    for (int i = 0; i < count; ++i) {
        const int scripts = stream.ReadInt();
        chapterScripts[i] = static_cast<int*>(CustomAlloc(scripts * sizeof(int), source, 1877, 2));
        chapterScriptCounts[i] = scripts;
        for (int j = 0; j < scripts; ++j)
            chapterScripts[i][j] = stream.ReadInt();
    }
}

Infos::Infos(const char* name)
    : InGameMenu(name), unknown112(false)
{
    const int ids[] = { 17, 19 };
    widgetIds.append(ids, 2);
}

InfoAbout::InfoAbout()
    : Infos(infoAboutName)
{
    unknown114 = true;
    const int ids[] = { 14, 18 };
    widgetIds.append(ids, 2);
}

InfoHelp::InfoHelp()
    : Infos(infoHelpName)
{
    const int ids[] = { 18, 15, 13 };
    widgetIds.append(ids, 3);
    if (s_helpPageCount == 0) {
        int count = 0;
        for (unsigned int i = 0; i < sizeof(s_helpCategories) / sizeof(s_helpCategories[0]); ++i)
            count += s_helpCategories[i].endPage - s_helpCategories[i].firstPage;
        s_helpPageCount = count;
    }
}

InfoAchievements::InfoAchievements()
    : Infos(infoAchievementsName)
{
    unknown113 = true;
    const int ids[] = { 11, 18, 15 };
    widgetIds.append(ids, 3);
}

InfoStatistics::InfoStatistics()
    : Infos(infoStatisticsName)
{
    unknown113 = true;
    const int widgetId = 12;
    widgetIds.append(&widgetId, 1);
}

Dialog::Dialog(const char* name) : MenuState(name)
{
}

Confirm::Confirm(const char* name)
    : Dialog(name), confirmed(false)
{
    const int widgetId = 21;
    widgetIds.append(&widgetId, 1);
    exitOnConfirm = false;
}

ConfirmPayment::ConfirmPayment(const char* name)
    : Confirm(name)
{
    gameswf::array<int>* ids = &widgetIds;
    for (int i = 0; i < ids->size; ++i) {
        if (ids->elements[i] == 21) {
            ids->remove(i);
            break;
        }
    }
    const int widgets[3] = {30, 16, 32};
    ids->append(widgets, 3);
}

MainMenu::MainMenu()
    : MenuState(mainMenuName), gameContinue(false), confirmPending(false)
{
    const int ids[] = { 0, 20 };
    widgetIds.append(ids, 2);
}

CarRepair::CarRepair() : ConfirmPayment(carRepairName)
{
}

CopBribe::CopBribe() : ConfirmPayment(copBribeName)
{
}

Minisave::Minisave() : Confirm(minisaveName)
{
}

Splash::Splash()
    : MenuState("Splash")
{
    const int widgetId = 25;
    widgetIds.append(&widgetId, 1);
}

}  // namespace Menus

// --- Four-button in-game menus (former menu-focus-family profile) ---------------------

namespace {
template <int first, int second, int third, int fourth, int title, bool showFifthSlot>
inline void configureFourButtonMenu(MenuManager* manager)
{
    Widgets::IGMenu* menu = static_cast<Widgets::IGMenu*>(manager->getWidgetByIndex(1));
    menu->SetButtonInfo(Widgets::IGMenu::Button0, first, true);
    menu->SetButtonInfo(Widgets::IGMenu::Button1, second, true);
    menu->SetButtonInfo(Widgets::IGMenu::Button2, third, true);
    menu->SetButtonInfo(Widgets::IGMenu::Button3, fourth, true);
    menu->SetTitleText(title);
    menu->SetBackButtonText(4140);
    menu->GoToFrame(showFifthSlot ? infosMenuFrame : fourButtonMenuFrame);
    static_cast<Widgets::BlackBox*>(manager->getWidgetByIndex(29))
        ->SetState(Widgets::BlackBox::StateZero);
}
}  // namespace

void Menus::Infos::GotFocus()
{
    InGameMenu::GotFocus();
    MenuManager* manager = MenuManager::getInstance();
    manager->getState(mapName)->GetDepth();
    configureFourButtonMenu<4200, 4201, 4202, 4116, 4156, true>(manager);
}

void Menus::Options::GotFocus()
{
    InGameMenu::GotFocus();
    configureFourButtonMenu<4119, 4115, 4100, 4126, 4155, false>(MenuManager::getInstance());
}

void Menus::Services::GotFocus()
{
    InGameMenu::GotFocus();
    configureFourButtonMenu<4162, 4158, 4159, 4161, 4154, false>(MenuManager::getInstance());
}

bool Menus::OptionGameSettings::Notify(const MenuWidget* widget, int event)
{
    if (Options::Notify(widget, event))
        return true;

    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = manager->getWidget<Widgets::Arrows>(18);
    Widgets::GameSetting* setting = manager->getWidget<Widgets::GameSetting>(28);
    const int id = s_gameSettings[arrows->GetCurrentPage()].id;
    if (widget == arrows) {
        switch (event) {
        case 1:
        case 2:
            setting->SetTitle(s_gameSettings[arrows->GetCurrentPage()].title);
            setting->SetTitleId(s_gameSettings[arrows->GetCurrentPage()].titleId);
            switch (s_gameSettings[arrows->GetCurrentPage()].type) {
            case 0:
                setting->ShowSelection();
                setting->HideButtonOk();
                switch (id) {
                case 0:
                    selections[0] = StoryManager::getInstance()->flags & 1;
                    break;
                }
                setting->SetValueId(selections[id] ? 0x102e : 0x102f);
                break;
            case 2:
                selections[id] = 0;
                setting->ShowSelection();
                setting->ShowButtonOk();
                switch (id) {
                case 1:
                    if (GS3DStuff::b_isAutoOri) {
                        selections[1] = stGameSetting::Automatic;
                        setting->SetValueId(0x1039);
                    } else {
                        int value;
                        if (GS3DStuff::s_orientation == 3) {
                            selections[1] = stGameSetting::LandscapeLeft;
                            value = 0x1037;
                        } else {
                            selections[1] = stGameSetting::LandscapeRight;
                            value = 0x1038;
                        }
                        setting->SetValueId(value);
                    }
                    break;
                }
                break;
            }
            arrows->UpdateLocalization();
            setting->UpdateLocalization();
            return true;
        }
        return false;
    }
    if (widget != setting)
        return false;

    int step = 0;
    switch (event) {
    case 1:
        switch (id) {
        case 1:
            SetOrientation(selections[1]);
            break;
        }
        goto save;
    case 2:
        if (!MenuManager::s_swipeAction)
            step = -1;
        break;
    case 3:
        if (!MenuManager::s_swipeAction)
            step = 1;
        break;
    default:
        goto save;
    }
    if (step != 0) {
        if (s_gameSettings[arrows->GetCurrentPage()].count > 0) {
            selections[id] += step;
            if (selections[id] >= s_gameSettings[arrows->GetCurrentPage()].count)
                selections[id] = 0;
            else if (selections[id] < 0)
                selections[id] = s_gameSettings[arrows->GetCurrentPage()].count - 1;
        }
        switch (s_gameSettings[arrows->GetCurrentPage()].type) {
        case 0:
            setting->SetValueId(selections[id] ? 0x102e : 0x102f);
            switch (id) {
            case 0:
                StoryManager* story = StoryManager::getInstance();
                if (selections[0])
                    story->flags |= 1;
                else
                    story->flags &= ~1u;
                break;
            }
            break;
        case 2:
            switch (id) {
            case 1:
                switch (selections[1]) {
                case stGameSetting::LandscapeLeft:
                    setting->SetValueId(0x1037);
                    break;
                case stGameSetting::LandscapeRight:
                    setting->SetValueId(0x1038);
                    break;
                case stGameSetting::Automatic:
                    setting->SetValueId(0x1039);
                    break;
                }
                break;
            }
            break;
        }
        setting->UpdateLocalization();
        return true;
    }

save:
    Preferences preferences;
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
    return false;
}

// Builds and caches the dotted path of the event's character: collects the names of the character and its
// ancestors, then joins them from the root.
// `used` makes GCC analyse the function right after its definition. Without it the inliner's order changes and
// ~MenuState calls ~State instead of inlining it.
inline __attribute__((used)) const char* RenderFX::Event::GetCharacterPath()
{
    if (!characterPath[0]) {
        const char* names[32];
        int count = 0;
        for (gameswf::character* node = character; node != 0; node = node->m_parent.get_ptr()) {
            if (node->m_name.get_buffer()[0] != 0)
                names[count++] = node->m_name.c_str();
        }

        char* path = characterPath;
        strcpy(path, "");
        while (count != 0) {
            --count;
            strcat(path, names[count]);
            if (count != 0)
                strcat(path, ".");
        }
    }
    return characterPath;
}
