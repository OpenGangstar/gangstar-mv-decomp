// ScriptManager.cpp: one source for the retail translation unit ScriptManager.cpp
// (STT_FILE #11462), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges
// the bodies of the former per-function units ScriptManagerChapterIDs.cpp ...
// ScriptManagerWanted.cpp, DataPropDestructors.cpp, DataPropMetroPathFinalize.cpp
// (Data::Prop::finalize), DataPropRead.cpp and PropStrings.cpp, plus unintegrated
// exact work from the Claude pool workers misc-1 and legacy-a, on one class view.
// Functions appear in retail address order.
//
// Reconstructed from Miami retail assembly. Where an operation matches, names and
// shapes follow gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984
// (src/game/scripting/ScriptManager.cpp, src/game/world/GameObjectManager.h,
// ResStream.h, src/game/persistence/{BufferStream.h,DataStream.h,Stream.h}); the WCH
// MIT notice is retained at src/game/world/WCH-LICENSE.txt. Most bodies follow the
// Miami listing alone.
//
// Class view: ScriptManager is an IEventReceiver (vtable D1, D0, onEvent; retail object
// 1028 bytes). Offsets are those of the retail loads and stores; gaps are unobserved
// padding. Only consumed members are declared. Every other class is a partial view
// whose virtual slots that are not observed here are placeholders.
// IEventReceiver::onEvent is declared but not defined here, so this file does not emit
// the WEAK _ZTV14IEventReceiver of another TU. The ScriptManager destructor is defined
// here, so _ZTV13ScriptManager is emitted (an uncredited extra). Data::Prop is wholly
// inline, as in retail (WEAK D1, D0, finalize, read and vtable).
//
// The literals sit in separate places in retail (the TU's string block interleaves
// strings of functions not matched yet), so each is a named array in a section of its
// own; "Player" is merged with another TU's copy and stays a plain literal
// (.rodata.str1.4).
//
// Flags: one set for the whole TU. -fno-data-sections gives the static initializer and
// getInstance the section anchor that retail uses for the local .bss objects.
// -fstack-protector guards
// loadChapterStartupScriptIDs (its stream objects hold char buffers) and changes no
// other function here. -finline-limit=100 keeps the Data::Prop destructor and read out
// of loadProps and the deleting destructor while the small header helpers still
// inline; any limit from 72 to 116 gives the same object. Retail's exact inliner
// state is not known; this is the narrowest flag that reproduces it.
// Data::Prop's base-object destructor is never emitted. The
// StateMachine::pushState<GSFailure> copy is called only by ScriptManager::update.

extern "C" int strcmp(const char*, const char*);
extern "C" void* memset(void* destination, int value, unsigned int size);
extern "C" char* strdup(const char* text);
extern "C" long lrand48();
extern "C" void* memmove(void* destination, const void* source, unsigned int size);

void* CustomAlloc(unsigned int size);
void* CustomAlloc(unsigned int size, const char* file, int line, int type);
void CustomFree(void* pointer, int flags);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

inline void* operator new[](unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();
#define UNOBSERVED_SLOTS10(t)                                                   \
    UNOBSERVED_SLOT(t##0) UNOBSERVED_SLOT(t##1) UNOBSERVED_SLOT(t##2)           \
    UNOBSERVED_SLOT(t##3) UNOBSERVED_SLOT(t##4) UNOBSERVED_SLOT(t##5)           \
    UNOBSERVED_SLOT(t##6) UNOBSERVED_SLOT(t##7) UNOBSERVED_SLOT(t##8)           \
    UNOBSERVED_SLOT(t##9)

static const char dialogSoundsFile[]
    __attribute__((section(".rodata._ZL16dialogSoundsFile"))) = "./dialogSounds.array";
static const char scriptManagerFile[]
    __attribute__((section(".rodata._ZL17scriptManagerFile"))) =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\ScriptManager.cpp";
static const char chapterStartupFile[]
    __attribute__((section(".rodata._ZL18chapterStartupFile"))) = "./ScriptChapterStartup.array";
static const char achievementStateName[]
    __attribute__((section(".rodata._ZL20achievementStateName"))) = "Achievement";
static const char scriptFindMe[]
    __attribute__((section(".rodata._ZL12scriptFindMe"))) = "Me";
static const char propReadFile[]
    __attribute__((section(".rodata._ZL12propReadFile"))) =
    "..\\..\\..\\project_vs2008/..\\data\\build_data\\pydata/strct/Prop_pystruct_read.h";
static const char allScriptsFile[]
    __attribute__((section(".rodata._ZL14allScriptsFile"))) = "./allscripts_pyarray.bin";
static const char aiScriptsFile[]
    __attribute__((section(".rodata._ZL13aiScriptsFile"))) = "./AIScripts_pyarray.bin";
static const char unlockedScriptsFile[]
    __attribute__((section(".rodata._ZL19unlockedScriptsFile"))) = "./UnlockedScripts_pyarray.bin";
static const char cinematicsHudFile[]
    __attribute__((section(".rodata._ZL17cinematicsHudFile"))) = "./cinematics_hud.bsprite";
static const char propsFile[]
    __attribute__((section(".rodata._ZL9propsFile"))) = "./Props.pyarray";

// ---------------------------------------------------------------------------
// glitch views

namespace glitch {
namespace core {

template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};

template<class T> struct rect {
    rect(T left, T top, T right, T bottom) : left(left), top(top), right(right), bottom(bottom) {}

    T left;
    T top;
    T right;
    T bottom;
};

} // namespace core

namespace video {

class IVideoDriver;

struct SColor {
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : blue(blue), green(green), red(red), alpha(alpha)
    {
    }

    unsigned char blue;
    unsigned char green;
    unsigned char red;
    unsigned char alpha;
};

class C2DDriver {
public:
    void draw2DRectangle(SColor color, const core::rect<int>& position, const core::rect<int>* clip);
};

} // namespace video

namespace scene {
class ISceneNode;
} // namespace scene

namespace collada {
class CColladaFactory;
class CColladaDatabase {
public:
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* file,
                                             CColladaFactory* factory);
};
} // namespace collada

} // namespace glitch

// Shared header static; its dynamic initialisation is part of the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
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

// ---------------------------------------------------------------------------
// Streams

class IStreamBase {
public:
    virtual ~IStreamBase() {}
    virtual unsigned long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual unsigned long long read(unsigned char* destination, unsigned long long size) = 0;
    virtual unsigned long long write(const unsigned char* source, unsigned long long size) = 0;
    virtual void seek(unsigned long long position) = 0;  // +28
    virtual unsigned long long tell() const = 0;         // +32
};

class StreamReader {
public:
    template<class T> static void readAs(IStreamBase* stream, T* value);
    static bool readStringEx(IStreamBase* stream, char* text, unsigned long long length);
};

template<class T> inline void FromLittleEndian(T& value)
{
    int probe = 1;
    if (*reinterpret_cast<unsigned char*>(&probe) == 0) {
        unsigned char* first = reinterpret_cast<unsigned char*>(&value);
        unsigned char* last = first + sizeof(T) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

template<class T> inline void ReadField(IStreamBase* stream, T& value)
{
    StreamReader::readAs(stream, &value);
    FromLittleEndian(value);
}

// Generated pydata reader helper (strct/Prop_pystruct_read.h).
template<class T> inline void readPyValue(IStreamBase* stream, T& value)
{
    stream->read(reinterpret_cast<unsigned char*>(&value), sizeof(T));
    int one = 1;
    if (*reinterpret_cast<char*>(&one) == 0) {
        char* low = reinterpret_cast<char*>(&value);
        char* high = low + sizeof(T) - 1;
        while (low < high) {
            *low ^= *high;
            *high ^= *low;
            *low ^= *high;
            ++low;
            --high;
        }
    }
}

#define PY_READ_STRING(length, text, line)                                        \
    readPyValue(stream, length);                                                  \
    if (text)                                                                     \
        delete[] text;                                                            \
    text = static_cast<char*>(CustomAlloc(length + 1, propReadFile, line, 2));    \
    StreamReader::readStringEx(stream, text, length);                             \
    text[length] = 0

class FileSystemBase {
public:
    static FileSystemBase* s_fileSystemBase;

    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void close(IStreamBase*& stream);           // +20
    virtual void unknownSlot6();
    virtual IStreamBase* open(const char* filename);    // +28
};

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
    int Peek4();

private:
    Stream* stream;
    bool swapBytes;
};

// ---------------------------------------------------------------------------
// STLport vector view (trivially copyable values). push_back is inline; the
// reallocation path is a file-local helper with a single caller, which GCC inlines
// as a function called once.

template<class T> class GameAllocator {
public:
    T* allocate(unsigned int count) { return static_cast<T*>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T* pointer) { CustomFree(pointer, 0); }
};

namespace std {
template<class T, class Alloc> class vector;
} // namespace std

template<class T, class Alloc>
static void insertOverflow(std::vector<T, Alloc>& vector, T* position, const T& value);

namespace std {

template<class T, class Alloc> class vector {
public:
    unsigned int size() const { return static_cast<unsigned int>(_M_finish - _M_start); }

    void push_back(const T& value)
    {
        if (_M_finish != _M_end_of_storage) {
            *_M_finish = value;
            ++_M_finish;
        } else {
            insertOverflow(*this, _M_finish, value);
        }
    }

    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};

} // namespace std

template<class T, class Alloc>
static void insertOverflow(std::vector<T, Alloc>& vector, T* position, const T& value)
{
    const unsigned int oldSize = vector.size();
    const unsigned int length = oldSize + (oldSize < 1 ? 1 : oldSize);
    Alloc allocator;
    T* newStart = allocator.allocate(length);
    T* newFinish = newStart;
    unsigned int bytes = (char*)position - (char*)vector._M_start;
    if (__builtin_expect(bytes != 0, 0))
        newFinish = (T*)((char*)memmove(newStart, vector._M_start, bytes) + bytes);
    *newFinish = value;
    ++newFinish;
    allocator.deallocate(vector._M_start);
    vector._M_start = newStart;
    vector._M_finish = newFinish;
    vector._M_end_of_storage = newStart + length;
}

// ---------------------------------------------------------------------------
// Application, input, rendering helpers

struct GraphicsDevice {
    unsigned char unobserved00[0x10];
    glitch::video::IVideoDriver* driver;    // +0x10
    glitch::video::C2DDriver* driver2D;     // +0x14
};

class CControlManager {
public:
    void lock();
    void unlock();
    void exitSniping(bool animate, bool instant);
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void updateUpVector(float angle);
    void enterMode(int mode, class LevelObject* target, float blend, int flags);
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;
    void GetScreenScaleFactors(float& scaleX, float& scaleY) const;

    unsigned char unobserved00[0x179bc];
    GraphicsDevice* device;                 // +0x179bc
    unsigned char unobserved179c0[0x179e4 - 0x179c0];
    CControlManager* controlManager;        // +0x179e4
};

struct HudTouchRegion {
    float left;
    float top;
    float right;
    float bottom;
};

class TouchScreenBase {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12)
    virtual bool isPressedIn(const glitch::core::rect<float>& area); // +52
    virtual long getTouchIDInitiatedInRegion(const HudTouchRegion& region); // +56

    void clear();

    static TouchScreenBase* s_touchScreenBase;
};

class CLightFactory {
public:
    static glitch::collada::CColladaFactory* getInstance();
};

class GS3DStuff {
public:
    static void streamingInit();
    static void forceDespawn(int type);
    static bool IsAllStreamingDone();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int id, const glitch::core::vector3d<float>* position, bool loop, int unknown);
    void playRadio(int station);
    void stopRadio();
};

// Retail keeps the StateMachine.h string at 0x5b76dc, in another translation
// unit's string run, so it is a named array rather than a literal.
static const char stateMachineHeader[]
    __attribute__((section(".rodata._ZL18stateMachineHeader"))) =
    "..\\..\\..\\project_vs2008/..\\sources/StateMachine/StateMachine.h";

class StateBase {
};

class StateMachine {
public:
    static StateMachine* getInstance();
    // Retail keeps the copy out of line although update is its only caller.
    template <class T> __attribute__((noinline)) T* pushState();
    void _pushState(StateBase* state);

    static bool s_isInMainMenu;
};

// Header template: tagged allocation, constructor, hand-over.
template <class T> T* StateMachine::pushState()
{
    T* state = new (stateMachineHeader, 93, 1) T();
    _pushState(state);
    return state;
}

class GSFailure : public StateBase {
public:
    GSFailure();
private:
    unsigned char storage[16];
};

// ---------------------------------------------------------------------------
// Sprites, HUD and menus

class ASprite {
public:
    ASprite(const char* filename);
    virtual ~ASprite();
    void MakeImage(int module, unsigned int flags);

    unsigned char unknown04[29];
    bool cached;                            // +33
    unsigned char unknown22[52 - 34];
};

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    virtual void Update(int elapsed);       // +0
    void Draw();
    void SetAnim(int animation);
    void SetAnim(int animation, int limit);
    bool IsAnimOver(float elapsed);
    void SetPosition(float x, float y, float z);

    unsigned char unknown04[16 - 4];
    int animation;                          // +16
    unsigned char unknown14[40 - 20];
    ASprite* sprite;                        // +40
};

class ToggleButton {
public:
    unsigned char unknown00[96];
    bool toggled;                           // +96
};

class CHudManager {
public:
    static CHudManager* const s_hudManager;
    static void displayOnMinimap(class LevelObject* object, bool show, bool unknown);
    void show();
    void hide();
    void activateScreen();
    void deactivateScreen();
    bool isAnyMessageDisplayed();
    void blink(int element);

    unsigned char unknown00[36];
    ASprite* sprite;                        // +36
    unsigned char unknown28[116 - 40];
    ToggleButton* radioToggle;              // +116
};

namespace EvVButton {
struct ButtonType {
    enum Type {
        Skip = 23,
        T_FORCE_32BIT = 0x7fffffff
    };
};
} // namespace EvVButton

class VirtualButton {
public:
    VirtualButton(ASprite* sprite, int frame, EvVButton::ButtonType::Type type, bool toggle);
    virtual ~VirtualButton();
    virtual void update(double elapsed);    // +8
    virtual void hide();                    // +12
    virtual void show();                    // +16
    virtual bool isVisible() const;         // +20
    virtual void unknownSlot6();
    virtual HudTouchRegion getTouchRegion(); // +28
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void draw();                    // +60

    unsigned char unknown04[92 - 4];
};

class MenuWidget {
public:
    virtual void unknownSlot0();
    virtual void Show();                    // +4
    virtual void Hide(bool hidden);         // +8
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void UpdateLocalization();      // +24
};

class AchievementManager {
public:
    struct Achievement;

    static AchievementManager* const s_achievementManager;
    bool hasNewCompletedAchievements();
    Achievement* popCompletedAchievement();
    void pushCompletedAchievement(const Achievement* achievement);
};

class MenuState {
};

namespace Menus {
class Achievement : public MenuState {
public:
    void SetAchievement(const AchievementManager::Achievement* achievement);
};
} // namespace Menus

class MenuManager {
public:
    enum eText {
        TextCarName = 0,
        TextObjective = 2,
        TextSkipButton = 3,
        TextLoading = 22,
        ET_FORCE_32BIT = 0x7fffffff
    };

    static MenuManager* getInstance();
    bool setText(eText text, int id, int* arguments);
    int getTextId(eText text) const;
    MenuState* getState(const char* name) const;
    void hideDialogArrow();
    void resetWidgetVisibility();
    void setTutorialIds(int first, int second);
    int getDepth() const;
    void popAll(bool immediate);
    void showTutorial();
    void forceCloseTutorial();
    bool hasTutorialActive() const;

    MenuWidget* getWidgetByIndex(int index) const
    {
        return index < widgetCount ? widgets[index] : 0;
    }

private:
    unsigned char unobservedPrefix[488];
    MenuWidget** widgets;                   // +488
    int widgetCount;                        // +492
};

// ---------------------------------------------------------------------------
// Events

class IEvent {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual int getType() const;            // +8

    int unknown4;
    int unknown8;                           // +8
    int unknown12;                          // +12
};

class EventManager;

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent* event, const EventManager* manager);
};

class EventManager {
public:
    static EventManager* s_eventManager;
    void attach(int event, IEventReceiver* receiver);
    void detach(int event, IEventReceiver* receiver);
};

// ---------------------------------------------------------------------------
// Game objects

namespace Data {
class AnimationSet {
    unsigned char unobserved00[4];
};
} // namespace Data

class CharacterAnimator {
public:
    bool isAnimationEnded(bool mainOnly) const;

    Data::AnimationSet animationSet;        // +0
};

struct SceneNode {
    unsigned char unobserved00[0x11c];
    unsigned int flags;                     // +0x11c; bit 0 = visible
};

class LevelObject {
public:
    UNOBSERVED_SLOTS10()
    UNOBSERVED_SLOTS10(1)
    UNOBSERVED_SLOTS10(2)
    UNOBSERVED_SLOTS10(3)
    UNOBSERVED_SLOTS10(4)
    UNOBSERVED_SLOTS10(5)
    UNOBSERVED_SLOTS10(6)
    UNOBSERVED_SLOTS10(7)
    UNOBSERVED_SLOTS10(8)
    UNOBSERVED_SLOT(90) UNOBSERVED_SLOT(91) UNOBSERVED_SLOT(92)
    virtual bool isCharacterInSnipingHUD();     // +372
    UNOBSERVED_SLOT(94) UNOBSERVED_SLOT(95)
    virtual void unobservedSlot96(int, int, int, int); // +384, called with (-1, 1, 0, 6)
    UNOBSERVED_SLOT(97)

    void showHighlight(int colour);

    unsigned char unobserved04[0xc - 4];
    LevelObject* next;                      // +0xc
    SceneNode* node;                        // +0x10
};

class Character : public LevelObject {
public:
    virtual void playAnimation(int animation, float speed, int start, int layer, int blendTime,
                               int flags); // +392

    void goToIdle();
    void stopFire();
    bool isInAVehicle() const;

    unsigned char unobserved14[0x1c - 0x14];
    const char* name;                       // +0x1c
    unsigned char unobserved20[0x2c - 0x20];
    CharacterAnimator animator;             // +0x2c
};

class SavePositionInterface {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    UNOBSERVED_SLOT(4)
    virtual bool isInSnipingHUD();              // +20
    virtual void unobservedPlayerSlot6();       // +24
    UNOBSERVED_SLOT(7) UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10)
    virtual int getProperty(int property) const; // +44
    virtual void unobservedPlayerSlot12(int, int); // +48
    UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15) UNOBSERVED_SLOT(16)
    virtual class Vehicle* getVehicle();        // +68
    UNOBSERVED_SLOT(18) UNOBSERVED_SLOT(19)
    UNOBSERVED_SLOTS10(2)
    UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31) UNOBSERVED_SLOT(32) UNOBSERVED_SLOT(33)
    UNOBSERVED_SLOT(34) UNOBSERVED_SLOT(35)
    virtual class WeaponInfos* getWeaponInfos() const; // +144
};

class Player : public SavePositionInterface, public Character {
public:
    enum eContext {
        AnyContext = -1,
        EAC_FORCE_32BIT = 0x7fffffff
    };

    static Player* s_player;
    static Player* s_defaultPlayer;
    static bool s_weaponTutoPopped;
    static void switchPlayer(Player* player);
    void Respawn();
    bool hasMovementFlag(unsigned int flag) const { return (movementFlags & flag) == flag; }
    void _SetTarget(LevelObject* target, bool unknown);

    unsigned char unknown034[0x588 - 0x34];
    unsigned int movementFlags;             // +0x588
    unsigned char unknown58c[0x708 - 0x58c];
    class Vehicle* vehicle;                 // +0x708
    unsigned char unknown70c[0x715 - 0x70c];
    bool unknown715;                        // +0x715, cleared when a cinematic ends
    unsigned char unknown716[0x750 - 0x716];
    bool unknown750;                        // +0x750, makes update report a mission failure
    unsigned char unknown751[3];
    int context;                            // +0x754
};

class Vehicle : public LevelObject {
public:
    static bool s_radioOn;

    unsigned char unknown014[460 - 0x14];
    int vehicleIndex;                       // +460
    unsigned char unknown1d0[640 - 464];
    void* pedals;                           // +640
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;

    LevelObject* GetGameObjectByName(const char* name, bool respawnDead) const;
    LevelObject* GetFirst(int list);
    static bool isCharacter(const LevelObject* object);
    static bool isBoat(LevelObject* object);
    static bool isMoto(LevelObject* object);
    static bool isHelicopter(LevelObject* object);
};

class AnimationManager {
public:
    static AnimationManager* getInstance();
    static bool isSubAnimation(int animation);
    int getAnimation(const Data::AnimationSet& set, int index) const;
};

class SpawnZone {
public:
    static void EnableSpawns(bool enabled);
};

class SideMissionManager {
public:
    static void stop(bool failed);
};

class Explosion {
public:
    static float s_cameraShakeTimer;
};

class WeaponManager {
public:
    static WeaponManager* const s_weaponManager;
    bool showWeaponSelector(WeaponInfos& infos);
};

struct WantedLevelLock {
    WantedLevelLock()
        : level(0), previousLevel(0), remaining(0), duration(0), expired(false),
          keepAfterMission(false), active(true)
    {
    }

    int level;                              // +0
    int previousLevel;                      // +4
    int remaining;                          // +8
    int duration;                           // +12
    bool expired;                           // +16
    bool keepAfterMission;                  // +17
    bool active;                            // +18
    bool isRaised() const { return level > previousLevel; }
};

extern WantedLevelLock wll;

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void storeWantedLevel();
    void resetWantedLevel();
    void restoreWantedLevel();
    void lock(int level);
    void unlock();
    void setWantedLevelMin(int level);

    void* unknown00;
    int level;                              // +4
};

// The argument is evaluated first, so wll.level is read after getInstance, as in retail.
static inline bool isAboveWantedLevel(const WantedLevelManager* manager)
{
    return wll.level > manager->level;
}

// ---------------------------------------------------------------------------
// Scripts, missions and story

class IScriptCommand {
public:
    virtual void unobservedSlot0();
    virtual void unobservedSlot1();
    virtual void unobservedSlot2();
    virtual void unobservedSlot3();
    virtual void unobservedSlot4();
    virtual void unobservedSlot5();
    virtual void unobservedSlot6();
    virtual int getType() const;            // +28
    virtual void read(IStreamBase* stream); // +32
};

class Script {
public:
    enum eType {
        Normal = 0,
        AI = 1,
        TypeCount = 2,
        ET_FORCE_32BIT = 0x7fffffff
    };
    enum eState {
        Idle = 0,
        Frozen = 1,
        Running = 2,
        WaitingForChild = 3,
        Suspended = 4,
        ES_FORCE_32BIT = 0x7fffffff
    };

    Script(int commandCount, eType type);
    ~Script();
    int getState() const;
    Script* getParent() const;
    void addCommand(IScriptCommand* command);
    void nextCommand();
    void rewind(int unknown);
    void lock();
    void setState(eState state, Player::eContext context);
    void update(int elapsed);
    void freeze(int reason);
    void run();
    void rewindTo(int opcode);
    void suspend();
    void resume();
    IScriptCommand* peekCommand(int offset) const;
    int getMissionID() const;
    LevelObject* getSource() const { return source; }

    unsigned char unknown00[0x14];
    LevelObject* source;                    // +0x14
    unsigned char unknown18[32 - 0x18];
    int context;                            // +32
    bool cinematic;                         // +36
    unsigned char unknown25[40 - 37];
};

class Mission {
public:
    void message(int id);
    void update(int elapsed);
    void draw();
    void idle();
    int getState() const;                   // 4: running, 6: failed
    int failureCount() const;
    int getLastObjectiveText() const;

    int unknown00;
    int id;                                 // +4
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void missionObjective(int id, bool completed);
    bool isDetected() const;
    bool protectFailed();
    void clearProtectList();

    int flags;                              // +0; bit 0 enables the contact tutorial
    Mission* mission;                       // +4
};

struct ECinematics_hud {
    // The ARM EABI toolchain uses short enums; the stores are word-sized.
    enum EAnim { AnimNone, AnimForceWord = 0x7fffffff };
};

struct RandomAnimationEntry {
    RandomAnimationEntry() : character(0) {}

    Character* character;                   // +0
    int firstAnimation;                     // +4
    int animationCount;                     // +8
    int animation;                          // +0xc
};

typedef IScriptCommand* (*CommandCreator)(Script*);
typedef std::vector<Script*, GameAllocator<Script*> > ScriptVector;

// ---------------------------------------------------------------------------
// Props

namespace Data {

class Prop {
public:
    Prop() : name(0), file(0), parent(0) {}

    virtual ~Prop()
    {
        delete[] name;
        delete[] file;
        delete[] parent;
    }

    virtual void finalize()
    {
        if (name) {
            delete[] name;
            name = 0;
            nameLength = 0;
        }
        if (file) {
            delete[] file;
            file = 0;
            fileLength = 0;
        }
        if (parent) {
            delete[] parent;
            parent = 0;
            parentLength = 0;
        }
    }

    virtual void read(IStreamBase* stream)
    {
        PY_READ_STRING(nameLength, name, 17);
        PY_READ_STRING(fileLength, file, 27);
        PY_READ_STRING(parentLength, parent, 37);
    }

    unsigned int nameLength;                // +4
    char* name;                             // +8
    unsigned int fileLength;                // +12
    char* file;                             // +16
    unsigned int parentLength;              // +20
    char* parent;                           // +24
};

} // namespace Data

class Prop {
public:
    Prop() : node(0), name(0), group(0) {}
    Prop(glitch::scene::ISceneNode* node, const char* name, const char* group);
    // User-declared and empty: delete[] keeps the ARM EABI array cookie.
    ~Prop() {}
    Prop& operator=(const Prop& other);

    glitch::scene::ISceneNode* node;        // +0
    char* name;                             // +4
    char* group;                            // +8
};

// ---------------------------------------------------------------------------
// Script commands: only the factories that the constructor registers.

#define SCRIPT_COMMAND(name)                                                    \
    class name {                                                                \
    public:                                                                     \
        static IScriptCommand* create(Script* script);                          \
    };

namespace ScriptCommands {
SCRIPT_COMMAND(ActorAcquireTarget)
SCRIPT_COMMAND(ActorAllowCatchup)
SCRIPT_COMMAND(ActorApproachIntersection)
SCRIPT_COMMAND(ActorArrestTarget)
SCRIPT_COMMAND(ActorAttack)
SCRIPT_COMMAND(ActorBumpManeuver)
SCRIPT_COMMAND(ActorCanFight)
SCRIPT_COMMAND(ActorCombat)
SCRIPT_COMMAND(ActorCopStop)
SCRIPT_COMMAND(ActorCorrectCrash)
SCRIPT_COMMAND(ActorCutoffManeuver)
SCRIPT_COMMAND(ActorDie)
SCRIPT_COMMAND(ActorDown)
SCRIPT_COMMAND(ActorDrive)
SCRIPT_COMMAND(ActorDriveBad)
SCRIPT_COMMAND(ActorDriveRecklessly)
SCRIPT_COMMAND(ActorDriveTo)
SCRIPT_COMMAND(ActorDriveWell)
SCRIPT_COMMAND(ActorEquipMeleeWeapon)
SCRIPT_COMMAND(ActorEquipWeapon)
SCRIPT_COMMAND(ActorExitClimb)
SCRIPT_COMMAND(ActorFaceTarget)
SCRIPT_COMMAND(ActorFollow)
SCRIPT_COMMAND(ActorFollowPath)
SCRIPT_COMMAND(ActorFollowTarget)
SCRIPT_COMMAND(ActorGetIn)
SCRIPT_COMMAND(ActorGetOut)
SCRIPT_COMMAND(ActorGoTo)
SCRIPT_COMMAND(ActorGuard)
SCRIPT_COMMAND(ActorKnockOut)
SCRIPT_COMMAND(ActorLeaveCover)
SCRIPT_COMMAND(ActorLowerWeapon)
SCRIPT_COMMAND(ActorMeleeAttack)
SCRIPT_COMMAND(ActorMeleeFlinch)
SCRIPT_COMMAND(ActorMeleeHit)
SCRIPT_COMMAND(ActorMeleeKick)
SCRIPT_COMMAND(ActorMove)
SCRIPT_COMMAND(ActorPitManeuver)
SCRIPT_COMMAND(ActorRaiseWeapon)
SCRIPT_COMMAND(ActorReload)
SCRIPT_COMMAND(ActorReloadWeapon)
SCRIPT_COMMAND(ActorReposition)
SCRIPT_COMMAND(ActorRun)
SCRIPT_COMMAND(ActorRunTo)
SCRIPT_COMMAND(ActorSail)
SCRIPT_COMMAND(ActorSearchForWanted)
SCRIPT_COMMAND(ActorSetAnim)
SCRIPT_COMMAND(ActorSetAnim2)
SCRIPT_COMMAND(ActorSetMood)
SCRIPT_COMMAND(ActorSetTargetDestination)
SCRIPT_COMMAND(ActorSetWeapon)
SCRIPT_COMMAND(ActorShoot)
SCRIPT_COMMAND(ActorShutdown)
SCRIPT_COMMAND(ActorSneakFrom)
SCRIPT_COMMAND(ActorSpyTarget)
SCRIPT_COMMAND(ActorStartBurst)
SCRIPT_COMMAND(ActorStartClimb)
SCRIPT_COMMAND(ActorStartHurdle)
SCRIPT_COMMAND(ActorStayWithin)
SCRIPT_COMMAND(ActorSteerTowardDeepWater)
SCRIPT_COMMAND(ActorStop)
SCRIPT_COMMAND(ActorStopForObject)
SCRIPT_COMMAND(ActorStopShooting)
SCRIPT_COMMAND(ActorStunned)
SCRIPT_COMMAND(ActorTakeCover)
SCRIPT_COMMAND(ActorUnequipWeapon)
SCRIPT_COMMAND(ActorUpdateHurdle)
SCRIPT_COMMAND(ActorUpdateVehicleInteraction)
SCRIPT_COMMAND(ActorWaitAndSet)
SCRIPT_COMMAND(ActorWaitCurrentAnimAndSet)
SCRIPT_COMMAND(ActorWaitGetIn)
SCRIPT_COMMAND(ActorWaitGetOut)
SCRIPT_COMMAND(ActorWaitStop)
SCRIPT_COMMAND(ActorWalk)
SCRIPT_COMMAND(ActorWalkTo)
SCRIPT_COMMAND(CamDefault)
SCRIPT_COMMAND(CamSet)
SCRIPT_COMMAND(CamToggleSniperScope)
SCRIPT_COMMAND(CineExplosion)
SCRIPT_COMMAND(CineFadeIn)
SCRIPT_COMMAND(CineFadeOut)
SCRIPT_COMMAND(CineStart)
SCRIPT_COMMAND(CineStop)
SCRIPT_COMMAND(ControlsSetLock)
SCRIPT_COMMAND(Dialog)
SCRIPT_COMMAND(FactionStatus)
SCRIPT_COMMAND(GameSave)
SCRIPT_COMMAND(HudHighlight)
SCRIPT_COMMAND(ItemPlace)
SCRIPT_COMMAND(ItemRemoveAll)
SCRIPT_COMMAND(MissionChapterEndAchievement)
SCRIPT_COMMAND(MissionObjective)
SCRIPT_COMMAND(MissionStart)
SCRIPT_COMMAND(MissionStop)
SCRIPT_COMMAND(MissionStoreID)
SCRIPT_COMMAND(ObjectApplyDamage)
SCRIPT_COMMAND(ObjectDisable)
SCRIPT_COMMAND(ObjectDisableCollisions)
SCRIPT_COMMAND(ObjectEnable)
SCRIPT_COMMAND(ObjectEnableCollisions)
SCRIPT_COMMAND(ObjectMoveTo)
SCRIPT_COMMAND(ObjectPlaySFX)
SCRIPT_COMMAND(ObjectPlayVFX)
SCRIPT_COMMAND(ObjectRelease)
SCRIPT_COMMAND(ObjectSetBehavior)
SCRIPT_COMMAND(ObjectSetNearestWaterEdgeDestination)
SCRIPT_COMMAND(ObjectSetPath)
SCRIPT_COMMAND(ObjectSetProperty)
SCRIPT_COMMAND(ObjectSetRandomDestination)
SCRIPT_COMMAND(ObjectStop)
SCRIPT_COMMAND(ObjectToEscape)
SCRIPT_COMMAND(ObjectToProtect)
SCRIPT_COMMAND(PlayerRestorePosition)
SCRIPT_COMMAND(PlayerStorePosition)
SCRIPT_COMMAND(PlayerSwitch)
SCRIPT_COMMAND(PlayerWaitForTargetInSniperSight)
SCRIPT_COMMAND(PropAttach)
SCRIPT_COMMAND(RaceAddRival)
SCRIPT_COMMAND(RaceStart)
SCRIPT_COMMAND(RaceWaitEnded)
SCRIPT_COMMAND(ScriptAssign)
SCRIPT_COMMAND(ScriptLock)
SCRIPT_COMMAND(ScriptPlay)
SCRIPT_COMMAND(ScriptRewindStop)
SCRIPT_COMMAND(ScriptUnlock)
SCRIPT_COMMAND(StoryDropWanted)
SCRIPT_COMMAND(StoryLockWantedLevel)
SCRIPT_COMMAND(StoryRaiseWanted)
SCRIPT_COMMAND(StoryRemAllFail)
SCRIPT_COMMAND(StorySetWanted)
SCRIPT_COMMAND(StoryTimer)
SCRIPT_COMMAND(StoryWait)
SCRIPT_COMMAND(StoryWaitBeaten)
SCRIPT_COMMAND(StoryWaitCheckpoint)
SCRIPT_COMMAND(StoryWaitCheckpointVehicle)
SCRIPT_COMMAND(StoryWaitEscape)
SCRIPT_COMMAND(StoryWaitKilled)
SCRIPT_COMMAND(StoryWaitPhoto)
SCRIPT_COMMAND(StoryWaitStolen)
SCRIPT_COMMAND(StoryWaitWantedLevel)
SCRIPT_COMMAND(SystemDebug)
SCRIPT_COMMAND(SystemPlayMusic)
SCRIPT_COMMAND(SystemPlaySfx)
SCRIPT_COMMAND(SystemPreventSpawnInFrontOfVehicle)
SCRIPT_COMMAND(SystemRandom)
SCRIPT_COMMAND(SystemRepeatRandom)
SCRIPT_COMMAND(SystemSpawnEnable)
SCRIPT_COMMAND(SystemStopMusic)
SCRIPT_COMMAND(SystemStopSfx)
SCRIPT_COMMAND(SystemWaitForStreaming)
SCRIPT_COMMAND(TimeSet)
SCRIPT_COMMAND(TutorialHide)
SCRIPT_COMMAND(TutorialPop)
SCRIPT_COMMAND(TutorialShow)
SCRIPT_COMMAND(VarSet)
SCRIPT_COMMAND(VarWait)
SCRIPT_COMMAND(VehicleBounce)
SCRIPT_COMMAND(VehicleChasePlayer)
SCRIPT_COMMAND(VehicleDestroy)
SCRIPT_COMMAND(VehicleDriveTo)
SCRIPT_COMMAND(VehicleSetLock)
SCRIPT_COMMAND(VehicleSetSpeed)
SCRIPT_COMMAND(VehicleStartChase)
SCRIPT_COMMAND(VehicleStopChase)
} // namespace ScriptCommands

// ---------------------------------------------------------------------------
// ScriptManager

class ScriptManager : public IEventReceiver {
public:
    enum {
        COMMAND_CREATOR_COUNT = 168,
        RANDOM_ANIMATION_COUNT = 8,
        ANIM_IDLE = 91,
        SCRIPT_STORY_START = 61,
        SOUND_SKIP = 96
    };
    enum {
        STRING_RETURN_TO_CAR = 0x3067,
        STRING_RETURN_TO_BOAT = 0x3068,
        STRING_RETURN_TO_HELICOPTER = 0x3069,
        STRING_RETURN_TO_MOTO = 0x306a,
        STRING_LOSE_WANTED_LEVEL = 0x3019,
        STRING_TUTORIAL_WEAPON_1 = 0x308b,
        STRING_TUTORIAL_WEAPON_2 = 0x308c,
        STRING_TUTORIAL_CONTACT_1 = 0x3095,
        STRING_TUTORIAL_CONTACT_2 = 0x3096
    };
    // Values as used by setState and isInCinematic; the names are not in retail.
    enum State {
        StateNone = 0,
        StateStarting = 1,
        StatePlaying = 2,
        StateStopping = 3,
        StateStartingBars = 4,
        StateFading = 5,
        StateStoppingBars = 6,
        S_FORCE_32BIT = 0x7fffffff
    };

    static ScriptManager* getInstance();
    static bool debugOn;
    static LevelObject* s_me;
    static int s_fadeTime;
    static int s_fadeIntensity;
    static int s_failure;
    static int s_failureTime;
    static bool s_isInMenu;
    static bool s_bTutoCallContact;
    static bool s_useSnipingTransition;

    ScriptManager();
    virtual ~ScriptManager();
    virtual void onEvent(const IEvent* event, const EventManager* manager);

    bool registerCommandCreator(int id, CommandCreator creator);
    Prop* getProp(int index) const;
    int getDialogSound(int dialogId) const;
    void taggedKilled();
    void resume();
    bool addScript(Script* script, Script::eType type);
    Script* getScript(int id, Script::eType type) const;
    int getScriptCount(Script::eType type) const { return scriptCount[type]; }
    void skipBlockingCommands();
    bool areBlockingCommandsSkipped() const;
    bool isInCinematic() const;
    static bool isFadeVisible() { return s_fadeIntensity > 0; }
    bool isSkipButtonVisible() const;
    void setAnimBarsDown(ECinematics_hud::EAnim anim);
    void setAnimBarsUp(ECinematics_hud::EAnim anim);
    static int getFailureCause();
    ASprite* getCinematicsHudSprite() const;
    IScriptCommand* getCurrentDialog() const;
    void setCurrentDialog(IScriptCommand* dialog);
    bool canSkipDialog() const;
    void setCanSkipDialog(bool canSkip);
    void removeRandomAnimation(Character* character);
    void clearRandomAnimations();
    const Script* getSaveOnScriptEnd() const;
    void setSaveOnScriptEnd(const Script* script);
    void setLockedVehicle(Vehicle* vehicle);
    bool isChapterStartup(const Script* script) const;
    void disable();
    void WaitForStreaming(bool wait);
    void enableCinematicCombat(bool enabled) const;
    void loadChapterStartupScriptIDs();
    void unlockStoryScripts();
    void lockWantedLevel(int level, int duration, bool keepAfterMission);
    int getVehicleReturnStringID(Vehicle* vehicle) const;
    void setRandomAnimation(RandomAnimationEntry& entry, int index);
    void addRandomAnimation(Character* character, int anim, int mode);
    void updateRandomAnimations();
    void pause();
    void hideCarName();
    void playerDrives(Vehicle* vehicle);
    void hideLoading();
    void showLoading();
    void hideSkipButton();
    void showSkipButton();
    LevelObject* getVehicleToSteal() const;
    LevelObject* getFirstAvailableCheckpoint() const;
    void clearProps();
    void rewindToCineStart();
    void unlockFrozenScripts();
    void resumeScripts();
    void suspendScripts();
    void freezeRunningScripts(const Script* except, Player::eContext context, int reason);
    bool checkScreenPress();
    void drawFade() const;
    void drawCinematicBars() const;
    void resumeBlockingCommands();
    void draw();
    static LevelObject* findObject(const char* name);
    void skipCutscene();
    void message(int id);
    void handleMissionFail(int flags);
    void returnedToVehicle(Vehicle& vehicle);
    void returnToVehicle(Vehicle& vehicle);
    void loadDialogSounds();
    void reachRunningCommand(int command);
    void rewindRunningScripts(int unknown);
    void setState(State state);
    void resetStoryScripts(bool keepLocked, int id);
    bool loadScriptFile(const char* filename, Script::eType type);
    void loadScripts();
    void unload();
    void setup();
    void loadProps();
    int getAvailableMissionScripts(ScriptVector& result, bool includeCurrent) const;
    void tearDown();
    void update(int elapsed);

private:
    int savedObjective;                     // +4
    int unknown008;
    int cinematicState;                     // +12
    int commandCursor;                      // +16
    Script* currentScript;                  // +20
    bool screenPressed;                     // +24
    unsigned char unknown019[3];
    ASprite* cinematicsHudSprite;           // +28
    ASprite* introSprite;                   // +32
    AnimObject* cinematicBars;              // +36
    AnimObject* carNameAnimation;           // +40
    VirtualButton* skipButton;              // +44
    bool paused;                            // +48
    bool cineSkipped;                       // +49
    bool unknown032;                        // +50, set by the constructor
    unsigned char unknown033;
    int carNameTimer;                       // +52
    ECinematics_hud::EAnim animBarsUp;      // +56
    ECinematics_hud::EAnim animBarsDown;    // +60
    int taggedRemaining;                    // +64
    int achievementTimer;                   // +68
    CommandCreator creators[COMMAND_CREATOR_COUNT]; // +72
    Script** scripts[Script::TypeCount];    // +744
    int scriptCapacity[Script::TypeCount];  // +752
    int scriptCount[Script::TypeCount];     // +760
    int unlockedCount;                      // +768
    int* unlockedIDs;                       // +772
    int dialogSoundCount;                   // +776
    int* dialogSounds;                      // +780
    int dialogCount;                        // +784
    int* dialogIds;                         // +788
    IScriptCommand* currentDialog;          // +792
    bool skipDialog;                        // +796
    unsigned char unknown31d[3];
    const Script* saveOnScriptEnd;          // +800
    Prop* props;                            // +804
    Vehicle* lockedVehicle;                 // +808
    bool lockedVehicleFlag;                 // +812, role not established
    unsigned char unknown32d[3];
    RandomAnimationEntry randomAnimations[RANDOM_ANIMATION_COUNT]; // +816
    int chapterStartupCount;                // +944
    int* chapterStartupIDs;                 // +948
    bool waitForStreaming;                  // +952
    unsigned char unknown3b9[3];
    int storyFlags[18];                     // +956; the last one (+1024) = story unlocked
};

LevelObject* ScriptManager::s_me;
int ScriptManager::s_failure;
int ScriptManager::s_failureTime;
bool ScriptManager::s_isInMenu;
bool ScriptManager::s_bTutoCallContact;
WantedLevelLock wll;
bool bIsInCutScene;
bool bIsInOnlyCutScene;

// The achievement that the achievement widget shows.
static const AchievementManager::Achievement* g_currentAchievement;

template<class T> static inline void SafeDelete(T*& pointer)
{
    if (pointer)
        delete pointer;
    pointer = 0;
}

// Fields +20..+44, +52, +64, +808 and +812 keep whatever the storage holds; the only
// instance is getInstance's static object.
ScriptManager::ScriptManager()
    : savedObjective(-1), unknown008(0), cinematicState(0), commandCursor(0), paused(false),
      cineSkipped(false), unknown032(true), animBarsUp((ECinematics_hud::EAnim)1),
      animBarsDown((ECinematics_hud::EAnim)0), achievementTimer(0), unlockedCount(0), unlockedIDs(0),
      dialogSoundCount(0), dialogSounds(0), dialogCount(0), dialogIds(0), currentDialog(0),
      skipDialog(true), saveOnScriptEnd(0), props(0), chapterStartupCount(8), chapterStartupIDs(0),
      waitForStreaming(false)
{
    memset(scripts, 0, sizeof(scripts));
    memset(scriptCapacity, 0, sizeof(scriptCapacity));
    memset(scriptCount, 0, sizeof(scriptCount));
    memset(creators, 0, sizeof(creators));
    memset(storyFlags, 0, sizeof(storyFlags));

    registerCommandCreator(1, ScriptCommands::ActorAllowCatchup::create);
    registerCommandCreator(7, ScriptCommands::ActorApproachIntersection::create);
    registerCommandCreator(0, ScriptCommands::ActorAttack::create);
    registerCommandCreator(8, ScriptCommands::ActorCorrectCrash::create);
    registerCommandCreator(2, ScriptCommands::ActorDie::create);
    registerCommandCreator(3, ScriptCommands::ActorDriveBad::create);
    registerCommandCreator(4, ScriptCommands::ActorDriveTo::create);
    registerCommandCreator(5, ScriptCommands::ActorDriveRecklessly::create);
    registerCommandCreator(6, ScriptCommands::ActorDriveWell::create);
    registerCommandCreator(15, ScriptCommands::ActorFollow::create);
    registerCommandCreator(16, ScriptCommands::ActorFollowPath::create);
    registerCommandCreator(17, ScriptCommands::ActorFollowTarget::create);
    registerCommandCreator(18, ScriptCommands::ActorGoTo::create);
    registerCommandCreator(10, ScriptCommands::ActorPitManeuver::create);
    registerCommandCreator(11, ScriptCommands::ActorCutoffManeuver::create);
    registerCommandCreator(12, ScriptCommands::ActorBumpManeuver::create);
    registerCommandCreator(13, ScriptCommands::ActorCopStop::create);
    registerCommandCreator(19, ScriptCommands::ActorStartHurdle::create);
    registerCommandCreator(20, ScriptCommands::ActorUpdateHurdle::create);
    registerCommandCreator(21, ScriptCommands::ActorStartClimb::create);
    registerCommandCreator(22, ScriptCommands::ActorExitClimb::create);
    registerCommandCreator(23, ScriptCommands::ActorDrive::create);
    registerCommandCreator(24, ScriptCommands::ActorGetIn::create);
    registerCommandCreator(25, ScriptCommands::ActorGetOut::create);
    registerCommandCreator(26, ScriptCommands::ActorRunTo::create);
    registerCommandCreator(27, ScriptCommands::ActorSail::create);
    registerCommandCreator(28, ScriptCommands::ActorSetAnim::create);
    registerCommandCreator(29, ScriptCommands::ActorSetAnim2::create);
    registerCommandCreator(30, ScriptCommands::ActorSetMood::create);
    registerCommandCreator(31, ScriptCommands::ActorSetWeapon::create);
    registerCommandCreator(32, ScriptCommands::ActorShutdown::create);
    registerCommandCreator(33, ScriptCommands::ActorSpyTarget::create);
    registerCommandCreator(34, ScriptCommands::ActorStayWithin::create);
    registerCommandCreator(35, ScriptCommands::ActorSteerTowardDeepWater::create);
    registerCommandCreator(9, ScriptCommands::ActorStopForObject::create);
    registerCommandCreator(41, ScriptCommands::ActorArrestTarget::create);
    registerCommandCreator(36, ScriptCommands::ActorUpdateVehicleInteraction::create);
    registerCommandCreator(37, ScriptCommands::ActorWaitAndSet::create);
    registerCommandCreator(38, ScriptCommands::ActorWaitCurrentAnimAndSet::create);
    registerCommandCreator(39, ScriptCommands::ActorWalkTo::create);
    registerCommandCreator(40, ScriptCommands::ActorKnockOut::create);
    registerCommandCreator(42, ScriptCommands::ActorDown::create);
    registerCommandCreator(43, ScriptCommands::ActorStunned::create);
    registerCommandCreator(44, ScriptCommands::ActorSetTargetDestination::create);
    registerCommandCreator(45, ScriptCommands::ActorRaiseWeapon::create);
    registerCommandCreator(46, ScriptCommands::ActorLowerWeapon::create);
    registerCommandCreator(63, ScriptCommands::ActorMeleeHit::create);
    registerCommandCreator(64, ScriptCommands::ActorMeleeKick::create);
    registerCommandCreator(65, ScriptCommands::ActorMeleeFlinch::create);
    registerCommandCreator(66, ScriptCommands::ActorMeleeAttack::create);
    registerCommandCreator(47, ScriptCommands::ActorShoot::create);
    registerCommandCreator(48, ScriptCommands::ActorStopShooting::create);
    registerCommandCreator(49, ScriptCommands::ActorStartBurst::create);
    registerCommandCreator(50, ScriptCommands::ActorReload::create);
    registerCommandCreator(51, ScriptCommands::ActorReloadWeapon::create);
    registerCommandCreator(52, ScriptCommands::ActorEquipWeapon::create);
    registerCommandCreator(53, ScriptCommands::ActorEquipMeleeWeapon::create);
    registerCommandCreator(54, ScriptCommands::ActorUnequipWeapon::create);
    registerCommandCreator(55, ScriptCommands::ActorAcquireTarget::create);
    registerCommandCreator(56, ScriptCommands::ActorReposition::create);
    registerCommandCreator(57, ScriptCommands::ActorCombat::create);
    registerCommandCreator(58, ScriptCommands::ActorRun::create);
    registerCommandCreator(59, ScriptCommands::ActorWalk::create);
    registerCommandCreator(60, ScriptCommands::ActorStop::create);
    registerCommandCreator(61, ScriptCommands::ActorMove::create);
    registerCommandCreator(62, ScriptCommands::ActorFaceTarget::create);
    registerCommandCreator(67, ScriptCommands::ActorSearchForWanted::create);
    registerCommandCreator(68, ScriptCommands::ActorGuard::create);
    registerCommandCreator(69, ScriptCommands::ActorWaitGetIn::create);
    registerCommandCreator(70, ScriptCommands::ActorWaitGetOut::create);
    registerCommandCreator(71, ScriptCommands::ActorWaitStop::create);
    registerCommandCreator(72, ScriptCommands::ActorTakeCover::create);
    registerCommandCreator(73, ScriptCommands::ActorLeaveCover::create);
    registerCommandCreator(74, ScriptCommands::ActorSneakFrom::create);
    registerCommandCreator(75, ScriptCommands::ActorCanFight::create);
    registerCommandCreator(76, ScriptCommands::VehicleDestroy::create);
    registerCommandCreator(77, ScriptCommands::VehicleDriveTo::create);
    registerCommandCreator(78, ScriptCommands::VehicleSetSpeed::create);
    registerCommandCreator(79, ScriptCommands::VehicleChasePlayer::create);
    registerCommandCreator(80, ScriptCommands::VehicleStartChase::create);
    registerCommandCreator(81, ScriptCommands::VehicleStopChase::create);
    registerCommandCreator(82, ScriptCommands::VehicleSetLock::create);
    registerCommandCreator(83, ScriptCommands::VehicleBounce::create);
    registerCommandCreator(84, ScriptCommands::CamDefault::create);
    registerCommandCreator(85, ScriptCommands::CamSet::create);
    registerCommandCreator(86, ScriptCommands::CamToggleSniperScope::create);
    registerCommandCreator(87, ScriptCommands::ControlsSetLock::create);
    registerCommandCreator(88, ScriptCommands::CineStart::create);
    registerCommandCreator(89, ScriptCommands::CineStop::create);
    registerCommandCreator(90, ScriptCommands::CineFadeIn::create);
    registerCommandCreator(91, ScriptCommands::CineFadeOut::create);
    registerCommandCreator(92, ScriptCommands::CineExplosion::create);
    registerCommandCreator(93, ScriptCommands::Dialog::create);
    registerCommandCreator(94, ScriptCommands::GameSave::create);
    registerCommandCreator(95, ScriptCommands::HudHighlight::create);
    registerCommandCreator(96, ScriptCommands::ItemPlace::create);
    registerCommandCreator(97, ScriptCommands::ItemRemoveAll::create);
    registerCommandCreator(98, ScriptCommands::FactionStatus::create);
    registerCommandCreator(99, ScriptCommands::MissionStart::create);
    registerCommandCreator(100, ScriptCommands::MissionStop::create);
    registerCommandCreator(101, ScriptCommands::MissionObjective::create);
    registerCommandCreator(102, ScriptCommands::MissionChapterEndAchievement::create);
    registerCommandCreator(103, ScriptCommands::MissionStoreID::create);
    registerCommandCreator(104, ScriptCommands::ObjectDisable::create);
    registerCommandCreator(105, ScriptCommands::ObjectEnable::create);
    registerCommandCreator(106, ScriptCommands::ObjectMoveTo::create);
    registerCommandCreator(107, ScriptCommands::ObjectRelease::create);
    registerCommandCreator(108, ScriptCommands::ObjectSetBehavior::create);
    registerCommandCreator(109, ScriptCommands::ObjectSetProperty::create);
    registerCommandCreator(111, ScriptCommands::ObjectSetRandomDestination::create);
    registerCommandCreator(112, ScriptCommands::ObjectSetNearestWaterEdgeDestination::create);
    registerCommandCreator(110, ScriptCommands::ObjectStop::create);
    registerCommandCreator(113, ScriptCommands::ObjectToEscape::create);
    registerCommandCreator(115, ScriptCommands::ObjectToProtect::create);
    registerCommandCreator(116, ScriptCommands::ObjectEnableCollisions::create);
    registerCommandCreator(117, ScriptCommands::ObjectDisableCollisions::create);
    registerCommandCreator(118, ScriptCommands::ObjectApplyDamage::create);
    registerCommandCreator(119, ScriptCommands::ObjectSetPath::create);
    registerCommandCreator(120, ScriptCommands::ObjectPlaySFX::create);
    registerCommandCreator(121, ScriptCommands::ObjectPlayVFX::create);
    registerCommandCreator(122, ScriptCommands::PlayerSwitch::create);
    registerCommandCreator(123, ScriptCommands::PlayerWaitForTargetInSniperSight::create);
    registerCommandCreator(124, ScriptCommands::PlayerStorePosition::create);
    registerCommandCreator(125, ScriptCommands::PlayerRestorePosition::create);
    registerCommandCreator(126, ScriptCommands::PropAttach::create);
    registerCommandCreator(160, ScriptCommands::RaceAddRival::create);
    registerCommandCreator(159, ScriptCommands::RaceStart::create);
    registerCommandCreator(161, ScriptCommands::RaceWaitEnded::create);
    registerCommandCreator(127, ScriptCommands::ScriptAssign::create);
    registerCommandCreator(128, ScriptCommands::ScriptLock::create);
    registerCommandCreator(129, ScriptCommands::ScriptPlay::create);
    registerCommandCreator(130, ScriptCommands::ScriptRewindStop::create);
    registerCommandCreator(131, ScriptCommands::ScriptUnlock::create);
    registerCommandCreator(134, ScriptCommands::StorySetWanted::create);
    registerCommandCreator(135, ScriptCommands::StoryRaiseWanted::create);
    registerCommandCreator(136, ScriptCommands::StoryDropWanted::create);
    registerCommandCreator(147, ScriptCommands::StoryWaitWantedLevel::create);
    registerCommandCreator(148, ScriptCommands::StoryLockWantedLevel::create);
    registerCommandCreator(137, ScriptCommands::StoryRemAllFail::create);
    registerCommandCreator(138, ScriptCommands::StoryTimer::create);
    registerCommandCreator(139, ScriptCommands::StoryWaitEscape::create);
    registerCommandCreator(140, ScriptCommands::StoryWait::create);
    registerCommandCreator(141, ScriptCommands::StoryWaitBeaten::create);
    registerCommandCreator(142, ScriptCommands::StoryWaitCheckpoint::create);
    registerCommandCreator(143, ScriptCommands::StoryWaitCheckpointVehicle::create);
    registerCommandCreator(144, ScriptCommands::StoryWaitKilled::create);
    registerCommandCreator(145, ScriptCommands::StoryWaitPhoto::create);
    registerCommandCreator(146, ScriptCommands::StoryWaitStolen::create);
    registerCommandCreator(149, ScriptCommands::SystemPlayMusic::create);
    registerCommandCreator(155, ScriptCommands::SystemStopMusic::create);
    registerCommandCreator(150, ScriptCommands::SystemPlaySfx::create);
    registerCommandCreator(156, ScriptCommands::SystemStopSfx::create);
    registerCommandCreator(151, ScriptCommands::SystemRandom::create);
    registerCommandCreator(152, ScriptCommands::SystemRepeatRandom::create);
    registerCommandCreator(153, ScriptCommands::SystemSpawnEnable::create);
    registerCommandCreator(154, ScriptCommands::SystemPreventSpawnInFrontOfVehicle::create);
    registerCommandCreator(157, ScriptCommands::SystemWaitForStreaming::create);
    registerCommandCreator(158, ScriptCommands::SystemDebug::create);
    registerCommandCreator(162, ScriptCommands::TimeSet::create);
    registerCommandCreator(163, ScriptCommands::TutorialHide::create);
    registerCommandCreator(164, ScriptCommands::TutorialPop::create);
    registerCommandCreator(165, ScriptCommands::TutorialShow::create);
    registerCommandCreator(166, ScriptCommands::VarSet::create);
    registerCommandCreator(167, ScriptCommands::VarWait::create);
}

// The destructor body is empty; only the inline IEventReceiver base vtable store
// remains.
ScriptManager::~ScriptManager()
{
}

bool ScriptManager::registerCommandCreator(int id, CommandCreator creator)
{
    if (static_cast<unsigned int>(id) < COMMAND_CREATOR_COUNT && creators[id] == 0) {
        creators[id] = creator;
        return true;
    }
    return false;
}

Prop* ScriptManager::getProp(int index) const
{
    return &props[index];
}

int ScriptManager::getDialogSound(int dialogId) const
{
    for (int i = 0; i < dialogCount; ++i) {
        if (dialogIds[i] == dialogId) {
            return dialogSounds[i];
        }
    }
    return -1;
}

void ScriptManager::taggedKilled()
{
    if (taggedRemaining > 0)
        --taggedRemaining;
}

void ScriptManager::resume()
{
    paused = false;
}

bool ScriptManager::addScript(Script* script, Script::eType type)
{
    int count = scriptCount[type];
    if (count < scriptCapacity[type]) {
        scripts[type][count++] = script;
        scriptCount[type] = count;
        return true;
    }
    return false;
}

Script* ScriptManager::getScript(int id, Script::eType type) const
{
    if (id < 0 || id >= scriptCount[type]) {
        return 0;
    }
    return scripts[type][id];
}

void ScriptManager::skipBlockingCommands()
{
    ++commandCursor;
}

bool ScriptManager::areBlockingCommandsSkipped() const
{
    return commandCursor > 0;
}

bool ScriptManager::isInCinematic() const
{
    return cinematicState == 1 || cinematicState == 3 || cinematicState == 2 ||
           cinematicState == 4 || cinematicState == 6 || cinematicState == 5;
}

bool ScriptManager::isSkipButtonVisible() const
{
    return skipButton && skipButton->isVisible();
}

void ScriptManager::setAnimBarsDown(ECinematics_hud::EAnim anim)
{
    animBarsDown = anim;
}

void ScriptManager::setAnimBarsUp(ECinematics_hud::EAnim anim)
{
    animBarsUp = anim;
}

int ScriptManager::getFailureCause()
{
    return s_failure;
}

ASprite* ScriptManager::getCinematicsHudSprite() const
{
    return cinematicsHudSprite;
}

IScriptCommand* ScriptManager::getCurrentDialog() const
{
    return currentDialog;
}

void ScriptManager::setCurrentDialog(IScriptCommand* dialog)
{
    currentDialog = dialog;
}

bool ScriptManager::canSkipDialog() const
{
    return skipDialog;
}

void ScriptManager::setCanSkipDialog(bool canSkip)
{
    skipDialog = canSkip;
}

void ScriptManager::removeRandomAnimation(Character* character)
{
    for (int i = 0; i < RANDOM_ANIMATION_COUNT; ++i) {
        if (randomAnimations[i].character == character) {
            character->playAnimation(ANIM_IDLE, 1.0f, 0, 7, 125, 0);
            randomAnimations[i].character = 0;
            return;
        }
    }
}

void ScriptManager::clearRandomAnimations()
{
    for (int i = 0; i < RANDOM_ANIMATION_COUNT; ++i) {
        if (randomAnimations[i].character) {
            randomAnimations[i].character->playAnimation(ANIM_IDLE, 1.0f, 0, 7, 0, 0);
            randomAnimations[i].character = 0;
        }
    }
}

const Script* ScriptManager::getSaveOnScriptEnd() const
{
    return saveOnScriptEnd;
}

void ScriptManager::setSaveOnScriptEnd(const Script* script)
{
    saveOnScriptEnd = script;
}

void ScriptManager::setLockedVehicle(Vehicle* vehicle)
{
    lockedVehicle = vehicle;
    lockedVehicleFlag = false;
}

bool ScriptManager::isChapterStartup(const Script* script) const
{
    int index;
    for (index = 0; index < scriptCount[Script::Normal]; ++index) {
        if (scripts[Script::Normal][index] == script) {
            break;
        }
    }
    for (int i = 0; i < chapterStartupCount; ++i) {
        if (chapterStartupIDs[i] == index) {
            return true;
        }
    }
    return false;
}

void ScriptManager::disable()
{
}

void ScriptManager::WaitForStreaming(bool wait)
{
    waitForStreaming = wait;
    GS3DStuff::streamingInit();
}

void ScriptManager::enableCinematicCombat(bool enabled) const
{
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
        if (GameObjectManager::isCharacter(object))
            reinterpret_cast<bool*>(object)[0x45e] = enabled;
    }
}

void ScriptManager::loadChapterStartupScriptIDs()
{
    ResStream buffer(chapterStartupFile, 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    chapterStartupCount = stream.ReadInt();
    chapterStartupIDs = (int*)CustomAlloc(chapterStartupCount * sizeof(int),
        scriptManagerFile, 1835, 2);
    for (int i = 0; i < chapterStartupCount; ++i)
        chapterStartupIDs[i] = stream.ReadInt();
    stream.Close();
}

void ScriptManager::loadDialogSounds()
{
    IStreamBase* stream = FileSystemBase::s_fileSystemBase->open(dialogSoundsFile);
    ReadField(stream, dialogCount);
    if (dialogCount) {
        dialogIds = (int*)CustomAlloc(dialogCount * sizeof(int), scriptManagerFile, 541, 2);
        for (int i = 0; i < dialogCount; ++i) {
            StreamReader::readAs(stream, &dialogIds[i]);
            FromLittleEndian(dialogIds[i]);
        }
    }
    ReadField(stream, dialogSoundCount);
    if (dialogSoundCount) {
        dialogSounds = (int*)CustomAlloc(dialogSoundCount * sizeof(int), scriptManagerFile, 554, 2);
        for (int i = 0; i < dialogSoundCount; ++i) {
            StreamReader::readAs(stream, &dialogSounds[i]);
            FromLittleEndian(dialogSounds[i]);
        }
    }
    FileSystemBase::s_fileSystemBase->close(stream);
}

void ScriptManager::unlockStoryScripts()
{
    if (storyFlags[17]) {
        getScript(SCRIPT_STORY_START, Script::Normal)->run();
    } else {
        if (unlockedCount > 0) {
            for (int i = 0; i < unlockedCount; ++i) {
                scripts[Script::Normal][unlockedIDs[i]]->run();
            }
        }
    }
}

void ScriptManager::lockWantedLevel(int level, int duration, bool keepAfterMission)
{
    wll.level = level;
    wll.previousLevel = WantedLevelManager::getInstance()->level;
    wll.duration = duration;
    wll.keepAfterMission = keepAfterMission;
    wll.active = true;
    wll.expired = false;
}

int ScriptManager::getVehicleReturnStringID(Vehicle* vehicle) const
{
    if (GameObjectManager::isBoat(vehicle)) {
        return STRING_RETURN_TO_BOAT;
    }
    if (GameObjectManager::isMoto(vehicle)) {
        return STRING_RETURN_TO_MOTO;
    }
    if (GameObjectManager::isHelicopter(vehicle)) {
        return STRING_RETURN_TO_HELICOPTER;
    }
    return STRING_RETURN_TO_CAR;
}

void ScriptManager::setRandomAnimation(RandomAnimationEntry& entry, int index)
{
    Character* object = entry.character;
    for (int i = 2; i >= 0; --i)
        entry.animation = lrand48() % entry.animationCount + entry.firstAnimation;
    object->playAnimation(entry.animation, 1.0f, 0, 6, 300, 0);
}

void ScriptManager::addRandomAnimation(Character* character, int anim, int mode)
{
    for (int i = 0; i < RANDOM_ANIMATION_COUNT; ++i) {
        if (!randomAnimations[i].character) {
            removeRandomAnimation(character);
            randomAnimations[i].character = character;
            randomAnimations[i].firstAnimation = anim;
            randomAnimations[i].animationCount = mode;
            setRandomAnimation(randomAnimations[i], -1);
            return;
        }
    }
}

void ScriptManager::updateRandomAnimations()
{
    AnimationManager* animations = AnimationManager::getInstance();
    for (int i = 0; i < RANDOM_ANIMATION_COUNT; ++i) {
        RandomAnimationEntry& entry = randomAnimations[i];
        if (!entry.character)
            continue;
        CharacterAnimator& animator = entry.character->animator;
        int animation = animations->getAnimation(animator.animationSet, entry.animation);
        if (animator.isAnimationEnded(!AnimationManager::isSubAnimation(animation)))
            setRandomAnimation(entry, -1);
    }
}

void ScriptManager::pause()
{
    paused = true;
    if (achievementTimer) {
        achievementTimer = 0;
        MenuManager::getInstance()->getWidgetByIndex(10)->Hide(true);
    }
}

void ScriptManager::hideCarName()
{
    carNameAnimation->SetAnim(-1);
    MenuManager::getInstance()->setText(MenuManager::TextCarName, -1, 0);
}

// Miami calls hideCarName where WCH inlines the equivalent reset.
void ScriptManager::playerDrives(Vehicle* vehicle)
{
    if (!vehicle || isInCinematic()) {
        hideCarName();
        carNameTimer = 0;
    } else if (vehicle->vehicleIndex != -1) {
        carNameAnimation->SetAnim(25);
        carNameTimer = 3000;
    }
}

void ScriptManager::hideLoading()
{
    MenuManager::getInstance()->setText(MenuManager::TextLoading, -1, 0);
}

void ScriptManager::showLoading()
{
    if (!StateMachine::s_isInMainMenu)
        MenuManager::getInstance()->setText(MenuManager::TextLoading, 0x6000, 0);
}

void ScriptManager::hideSkipButton()
{
    if (skipButton) {
        skipButton->hide();
        MenuManager::getInstance()->setText(MenuManager::TextSkipButton, -1, 0);
    }
}

void ScriptManager::showSkipButton()
{
    if (skipButton) {
        skipButton->show();
        MenuManager::getInstance()->setText(MenuManager::TextSkipButton, 4141, 0);
    }
}

// The command argument is unused: every running script advances one command.
void ScriptManager::reachRunningCommand(int)
{
    Script** running =
        (Script**)CustomAlloc(scriptCount[Script::Normal] * sizeof(Script*), scriptManagerFile, 1521, 2);
    int runningCount = 0;
    for (int i = 0; i < scriptCount[Script::Normal]; ++i) {
        // A switch, not an if: GCC predicts `== constant` as unlikely and would then
        // duplicate the loop latch.
        switch (scripts[Script::Normal][i]->getState()) {
        case Script::Running:
            running[runningCount++] = scripts[Script::Normal][i];
            break;
        default:
            break;
        }
    }
    for (int i = 0; i < runningCount; ++i)
        running[i]->nextCommand();
    if (running)
        delete[] running;
}

LevelObject* ScriptManager::getVehicleToSteal() const
{
    for (int i = 0; i < scriptCount[Script::Normal]; ++i) {
        Script* script = scripts[Script::Normal][i];
        if (script->getState() == Script::Running) {
            IScriptCommand* command = script->peekCommand(0);
            if (command && command->getType() == 146) {
                return script->source;
            }
        }
    }
    return 0;
}

// WCH tests opcodes 64 and 105 on a plain command record; Miami asks the command
// object for its type through a virtual call and tests 142 and 143.
LevelObject* ScriptManager::getFirstAvailableCheckpoint() const
{
    for (int i = 0; i < scriptCount[Script::Normal]; ++i) {
        Script* script = scripts[Script::Normal][i];
        if (script->getState() != Script::Running)
            continue;
        // Retail tests the second type even when the command is null.
        IScriptCommand* command = script->peekCommand(0);
        if ((command && command->getType() == 142) || command->getType() == 143)
            return script->getSource();
    }
    return 0;
}

void ScriptManager::clearProps()
{
    delete[] props;
    props = 0;
}

void ScriptManager::rewindToCineStart()
{
    s_fadeTime = -999;
    s_fadeIntensity = -999;
    int context = Player::s_player->context;
    for (int i = 0; i < scriptCount[Script::Normal]; ++i) {
        if (scripts[Script::Normal][i]->context == context && scripts[Script::Normal][i]->cinematic &&
            scripts[Script::Normal][i]->getState() == 2)
            scripts[Script::Normal][i]->rewindTo(88);
    }
}

void ScriptManager::unlockFrozenScripts()
{
    int context = Player::s_player->context;
    for (int i = 0; i < scriptCount[Script::Normal]; ++i) {
        if (scripts[Script::Normal][i]->getState() == Script::Frozen &&
            scripts[Script::Normal][i]->context == context)
            scripts[Script::Normal][i]->setState(Script::Running, Player::AnyContext);
    }
}

void ScriptManager::resumeScripts()
{
    for (int i = 0; i < scriptCount[Script::Normal]; ++i) {
        if (scripts[Script::Normal][i]->getState() == Script::Suspended) {
            scripts[Script::Normal][i]->resume();
        }
    }
}

void ScriptManager::suspendScripts()
{
    for (int i = 0; i < scriptCount[Script::Normal]; ++i) {
        if (scripts[Script::Normal][i]->getState() == Script::Running) {
            scripts[Script::Normal][i]->suspend();
        }
    }
}

void ScriptManager::rewindRunningScripts(int unknown)
{
    StoryManager::getInstance()->mission->idle();
    s_fadeTime = -999;
    s_fadeIntensity = -999;
    if (lockedVehicle) {
        lockedVehicle->showHighlight(-1);
        CHudManager::displayOnMinimap(lockedVehicle, false, true);
        lockedVehicle = 0;
        resumeScripts();
    }
    if (wll.keepAfterMission) {
        wll.keepAfterMission = false;
        resumeScripts();
    }

    int context = Player::s_player->context;
    for (int i = 0; i < scriptCount[Script::Normal]; ++i) {
        if (scripts[Script::Normal][i]->context != context)
            continue;
        switch (scripts[Script::Normal][i]->getState()) {
        case Script::Running:
            scripts[Script::Normal][i]->rewind(unknown);
            if (scripts[Script::Normal][i]->getParent())
                scripts[Script::Normal][i]->setState(Script::Idle, Player::AnyContext);
            else
                scripts[Script::Normal][i]->setState(Script::Running, Player::AnyContext);
            break;
        case Script::Frozen:
        case Script::WaitingForChild:
            scripts[Script::Normal][i]->rewind(unknown);
            scripts[Script::Normal][i]->setState(Script::Running, Player::AnyContext);
            break;
        default:
            break;
        }
    }

    if (Player::s_player->isInAVehicle()) {
        if (GameObjectManager::isHelicopter(Player::s_player->getVehicle()))
            CameraManager::getInstance()->enterMode(2, Player::s_player->getVehicle(), 0.0f, 0);
        else
            CameraManager::getInstance()->enterMode(1, Player::s_player->getVehicle(), 0.0f, 0);
    } else {
        CameraManager::getInstance()->enterMode(0, Player::s_player, 0.0f, 0);
    }
}

void ScriptManager::freezeRunningScripts(const Script* except, Player::eContext context, int reason)
{
    if (Player* player = Player::s_player) {
        if (context == Player::AnyContext)
            context = (Player::eContext)player->context;
    }

    for (int i = 0; i < scriptCount[Script::Normal]; ++i) {
        if (scripts[Script::Normal][i] != except &&
            scripts[Script::Normal][i]->getState() == Script::Running &&
            scripts[Script::Normal][i]->context == context)
            scripts[Script::Normal][i]->freeze(reason);
    }
}

bool ScriptManager::checkScreenPress()
{
    int width;
    int height;
    Application* application = Application::GetInstance();
    TouchScreenBase* touchScreen = TouchScreenBase::s_touchScreenBase;
    application->GetScreenDimensions(width, height);
    glitch::core::rect<float> area(0, 0, width, height);
    screenPressed = touchScreen->isPressedIn(area);
    touchScreen->clear();
    return screenPressed;
}

void ScriptManager::drawFade() const
{
    int width;
    int height;
    Application* application = Application::GetInstance();
    glitch::video::C2DDriver* driver = application->device->driver2D;
    application->GetScreenDimensions(width, height);
    driver->draw2DRectangle(glitch::video::SColor((unsigned char)s_fadeIntensity, 0, 0, 0),
                            glitch::core::rect<int>(0, 0, width, height), 0);
}

void ScriptManager::drawCinematicBars() const
{
    cinematicBars->Draw();
}

// Miami's resumeBlockingCommands reaches the mission through StoryManager.
void ScriptManager::resumeBlockingCommands()
{
    if (commandCursor > 0) {
        if (commandCursor == 1)
            StoryManager::getInstance()->mission->update(0);
        --commandCursor;
    }
}

// Trace calls that are empty in the release build. Their number and places are inferred from the
// block order: GCC gives retail's order only if the default label and state 3 each start with a
// statement that disappears after inlining. The name and argument are not in retail.
static inline void traceState(int) {}

void ScriptManager::setState(State state)
{
    if (cinematicState == state)
        return;
    Application* application = Application::GetInstance();
    switch (state) {
    default:
        traceState(state);
        break;
    case StatePlaying:
    case StateFading:
        break;
    case StateStartingBars:
        cinematicBars->animation = -1;
        // fall through
    case StateStarting: {
        bIsInOnlyCutScene = true;
        screenPressed = false;
        CHudManager::s_hudManager->hide();
        showSkipButton();
        Player::s_player->_SetTarget(0, false);
        Player::s_player->goToIdle();
        Player::s_player->unobservedPlayerSlot12(68, 0);
        Player::s_player->unobservedPlayerSlot6();
        CHudManager::s_hudManager->deactivateScreen();
        CameraManager::getInstance()->updateUpVector(0.0f);
        application->controlManager->lock();
        WantedLevelManager::getInstance()->storeWantedLevel();
        WantedLevelManager::getInstance()->resetWantedLevel();
        WantedLevelManager::getInstance()->lock(0);
        GS3DStuff::forceDespawn(3);
        GS3DStuff::forceDespawn(4);
        GS3DStuff::forceDespawn(5);
        GS3DStuff::forceDespawn(6);
        GS3DStuff::forceDespawn(8);
        GS3DStuff::forceDespawn(11);
        for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
            if (GameObjectManager::isCharacter(object))
                static_cast<Character*>(object)->stopFire();
        }
        Player::s_player->stopFire();
        enableCinematicCombat(false);
        MenuManager::getInstance()->forceCloseTutorial();
        Vehicle* vehicle = Player::s_player->vehicle;
        if (vehicle && vehicle->node && (vehicle->node->flags & 1) && vehicle->pedals)
            StoryManager::getInstance()->mission->getState();
        break;
    }
    case StateNone: {
        bIsInOnlyCutScene = false;
        CHudManager::s_hudManager->show();
        CHudManager::s_hudManager->activateScreen();
        Player::s_player->unobservedSlot96(-1, 1, 0, 6);
        application->controlManager->unlock();
        if ((StoryManager::getInstance()->flags & 1) &&
            StoryManager::getInstance()->mission->failureCount() > 0 && !s_bTutoCallContact &&
            Player::s_player == Player::s_defaultPlayer) {
            s_bTutoCallContact = true;
            MenuManager::getInstance()->setTutorialIds(STRING_TUTORIAL_CONTACT_1,
                                                       STRING_TUTORIAL_CONTACT_2);
            if (MenuManager::getInstance()->getDepth() > 0)
                MenuManager::getInstance()->popAll(false);
            MenuManager::getInstance()->showTutorial();
        }
        break;
    }
    case StateStopping:
        traceState(state);
    case StateStoppingBars:
        bIsInOnlyCutScene = false;
        bIsInCutScene = false;
        hideSkipButton();
        if (cineSkipped) {
            resumeBlockingCommands();
            cineSkipped = false;
        }
        WantedLevelManager::getInstance()->unlock();
        WantedLevelManager::getInstance()->restoreWantedLevel();
        Player::s_player->unknown715 = false;
        if (MenuManager::getInstance()->hasTutorialActive())
            MenuManager::getInstance()->showTutorial();
        break;
    }
    cinematicState = state;
}

void ScriptManager::draw()
{
    if (paused)
        return;

    int width, height;
    Application::GetInstance()->GetScreenDimensions(width, height);
    if (isInCinematic())
        drawCinematicBars();
    if (s_fadeIntensity != -999) {
        if (s_fadeIntensity > 255)
            s_fadeIntensity = 255;
        else if (s_fadeIntensity < 0)
            s_fadeIntensity = 0;
        drawFade();
    }
    if (carNameAnimation->animation != -1)
        carNameAnimation->Draw();
    if (StoryManager::getInstance())
        StoryManager::getInstance()->mission->draw();
    if (skipButton->isVisible())
        skipButton->draw();
}

// Miami's findObject is static. It resolves "Player" and "Me", then asks the
// game-object manager, and finally matches the default and the current player by
// name. It returns the Character part (+4) of a player.
LevelObject* ScriptManager::findObject(const char* name)
{
    if (strcmp(name, "Player") == 0)
        return Player::s_player;
    if (strcmp(name, scriptFindMe) == 0)
        return s_me;

    LevelObject* object = GameObjectManager::s_gom->GetGameObjectByName(name, false);
    if (object)
        return object;
    Player* player = Player::s_defaultPlayer;
    if (strcmp(player->name, name) == 0)
        return static_cast<Character*>(player);
    player = Player::s_player;
    if (strcmp(player->name, name) == 0)
        return static_cast<Character*>(player);
    return object;
}

void ScriptManager::skipCutscene()
{
    bool skipped = cineSkipped;
    if (skipped || cinematicState != 2) {
        return;
    }
    SoundManager::getInstance()->fireAndForget(SOUND_SKIP, 0, false, skipped);
    hideSkipButton();
    rewindToCineStart();
    skipBlockingCommands();
    cineSkipped = true;
    StoryManager::getInstance()->mission->update(0);
    GS3DStuff::streamingInit();
}

void ScriptManager::onEvent(const IEvent* event, const EventManager*)
{
    if (event->getType() == 13 && event->unknown12 == 23 && event->unknown8 == 2) {
        skipCutscene();
        screenPressed = false;
    }
}

void ScriptManager::message(int id)
{
    StoryManager::getInstance()->mission->message(id);
}

ScriptManager* ScriptManager::getInstance()
{
    static ScriptManager scrmgr;
    return &scrmgr;
}

void ScriptManager::handleMissionFail(int flags)
{
    if (isChapterStartup(currentScript)) {
        Player::switchPlayer(Player::s_defaultPlayer);
        if (flags & 4)
            Player::s_player->Respawn();
        return;
    }

    Script* script;
    if (flags & 4) {
        Player::s_player->Respawn();
        script = getInstance()->getScript(103, Script::Normal);
    } else if (flags & 2) {
        Player::s_player->Respawn();
        script = getInstance()->getScript(102, Script::Normal);
    } else {
        script = getInstance()->getScript(104, Script::Normal);
    }
    script->run();
    getInstance()->freezeRunningScripts(script, Player::AnyContext, -1);
}

void ScriptManager::returnedToVehicle(Vehicle& vehicle)
{
    StoryManager::getInstance()->missionObjective(getInstance()->savedObjective, false);
    vehicle.showHighlight(-1);
    CHudManager::displayOnMinimap(&vehicle, false, true);
}

void ScriptManager::returnToVehicle(Vehicle& vehicle)
{
    ScriptManager* manager = getInstance();
    manager->savedObjective = StoryManager::getInstance()->mission->getLastObjectiveText();
    StoryManager* story = StoryManager::getInstance();
    story->missionObjective(getInstance()->getVehicleReturnStringID(&vehicle), false);
    vehicle.showHighlight(1);
    CHudManager::displayOnMinimap(&vehicle, true, true);
}

// s_failure bits: 1 mission failed, 4 arrested, 2 player lost, 8 protected target lost,
// 16 player detected. handleMissionFail tests bits 2 and 4.
// The split of the long conditions (which tests share an if, which are nested, and which case
// comes first) is inferred from retail's block order and register choice.
void ScriptManager::update(int elapsed)
{
    if (paused)
        return;
    if (waitForStreaming) {
        waitForStreaming = !GS3DStuff::IsAllStreamingDone();
        if (!waitForStreaming)
            hideLoading();
        return;
    }

    if (lockedVehicle) {
        if (lockedVehicle != Player::s_player->getVehicle() ||
            (Player::s_player->movementFlags & 0x40000000) ||
            Player::s_player->getProperty(108) || Player::s_player->getProperty(107)) {
            if (!lockedVehicleFlag) {
                lockedVehicleFlag = true;
                getInstance()->returnToVehicle(*lockedVehicle);
                getInstance()->suspendScripts();
            }
        } else if (lockedVehicleFlag) {
            getInstance()->returnedToVehicle(*lockedVehicle);
            getInstance()->resumeScripts();
            lockedVehicleFlag = false;
        }
    }

    if (!lockedVehicleFlag && wll.keepAfterMission) {
        if (isAboveWantedLevel(WantedLevelManager::getInstance()) && !wll.expired) {
            wll.expired = true;
            savedObjective = StoryManager::getInstance()->mission->getLastObjectiveText();
            StoryManager::getInstance()->missionObjective(STRING_LOSE_WANTED_LEVEL, false);
            getInstance()->suspendScripts();
        } else if ((wll.isRaised() || wll.active) &&
                   !isAboveWantedLevel(WantedLevelManager::getInstance())) {
            if (wll.active)
                savedObjective = StoryManager::getInstance()->mission->getLastObjectiveText();
            WantedLevelManager::getInstance()->setWantedLevelMin(1);
            wll.remaining = wll.duration;
        } else if (wll.remaining > 0) {
            if (wll.remaining == wll.duration) {
                StoryManager::getInstance()->missionObjective(savedObjective, false);
                wll.expired = false;
                getInstance()->resumeScripts();
            }
            wll.remaining -= elapsed;
            if (wll.remaining <= 0)
                WantedLevelManager::getInstance()->setWantedLevelMin(0);
        }
        wll.active = false;
        wll.previousLevel = WantedLevelManager::getInstance()->level;
    }

    MenuManager* menu = MenuManager::getInstance();
    if (carNameAnimation->animation != -1) {
        carNameTimer -= elapsed;
        if (carNameTimer > 0 && !isInCinematic() && !isFadeVisible()) {
            if (!carNameAnimation->IsAnimOver(elapsed)) {
                carNameAnimation->Update(elapsed);
            } else if (menu->getTextId(MenuManager::TextCarName) == -1) {
                Vehicle* vehicle = Player::s_player->getVehicle();
                if (vehicle)
                    menu->setText(MenuManager::TextCarName, vehicle->vehicleIndex, 0);
            }
        } else {
            menu->setText(MenuManager::TextCarName, -1, 0);
            carNameTimer = 0;
            carNameAnimation->SetAnim(-1);
        }
    }

    Application* application = Application::GetInstance();
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    application->GetScreenScaleFactors(scaleX, scaleY);
    if (isInCinematic() && !s_isInMenu) {
        updateRandomAnimations();
        skipButton->update(0.0);
        TouchScreenBase* touchScreen = TouchScreenBase::s_touchScreenBase;
        HudTouchRegion region = skipButton->getTouchRegion();
        region.left *= scaleX;
        region.top *= scaleY;
        region.right *= scaleX;
        region.bottom *= scaleY;
        if (touchScreen->getTouchIDInitiatedInRegion(region) == -1)
            checkScreenPress();
    }

    if (cinematicState == StateStarting) {
        if (Player::s_player->isInSnipingHUD())
            Application::GetInstance()->controlManager->exitSniping(s_useSnipingTransition, true);
        cinematicBars->SetAnim(animBarsDown, 0);
        if (cinematicBars->IsAnimOver(elapsed))
            setState(StatePlaying);
        if (Player::s_player->getVehicle() && CHudManager::s_hudManager->radioToggle->toggled)
            SoundManager::getInstance()->stopRadio();
    } else if (cinematicState == StateStopping) {
        cinematicBars->SetAnim(animBarsUp, 0);
        if (cinematicBars->IsAnimOver(elapsed)) {
            setState(StateNone);
            clearRandomAnimations();
            SpawnZone::EnableSpawns(true);
        }
        if (Player::s_player->getVehicle() && CHudManager::s_hudManager->radioToggle->toggled) {
            SoundManager::getInstance()->playRadio(-1);
            Player::s_player->getVehicle()->s_radioOn = true;
        }
    } else if (cinematicState == StateStartingBars) {
        setState(StateFading);
    } else if (cinematicState == StateStoppingBars) {
        setState(StateNone);
    } else if (cinematicState == StatePlaying) {
        if (cinematicBars->animation != -1 && cinematicBars->animation != animBarsDown)
            cinematicBars->SetAnim(animBarsDown, 0);
    }

    if (!cinematicBars->IsAnimOver(elapsed))
        cinematicBars->Update(elapsed);

    Mission* mission = StoryManager::getInstance()->mission;
    if (!s_failure) {
        if (Player::s_player->hasMovementFlag(0x4000) &&
            !Player::s_player->hasMovementFlag(0x2000) &&
            !Player::s_player->isCharacterInSnipingHUD())
            s_failure |= 5;
        else if (mission->getState() == 6)
            s_failure |= 1;
        else if (Player::s_player->unknown750)
            s_failure |= 2;
        else if (mission->getState() == 4 && StoryManager::getInstance()->protectFailed())
            s_failure |= 8;
        else if (mission->getState() == 4 && StoryManager::getInstance()->isDetected())
            s_failure |= 16;

        if (s_failure) {
            StoryManager::getInstance()->clearProtectList();
            getInstance()->setState(StateNone);
            SideMissionManager::stop(false);
            menu->popAll(false);
            Explosion::s_cameraShakeTimer = 0.0f;
            menu->setText(MenuManager::TextObjective, -1, 0);
            menu->hideDialogArrow();
            hideCarName();
            if (Player::s_player->isInSnipingHUD())
                Application::GetInstance()->controlManager->exitSniping(false, true);
            StateMachine::getInstance()->pushState<GSFailure>();
        }
    } else {
        Player* player = Player::s_player;
        rewindRunningScripts(130);
        if (player != Player::s_defaultPlayer) {
            Player::switchPlayer(player);
            handleMissionFail(s_failure);
        }
        s_failure = 0;
    }

    if (!s_failure) {
        StoryManager::getInstance()->mission->update(elapsed);
        for (int i = 0; i < scriptCount[Script::Normal]; ++i) {
            // A switch, as in reachRunningCommand: an if would duplicate the loop latch.
            switch (scripts[Script::Normal][i]->getState()) {
            case Script::Running:
                scripts[Script::Normal][i]->update(elapsed);
                break;
            default:
                break;
            }
        }
    }

    if (AchievementManager::s_achievementManager->hasNewCompletedAchievements()) {
        if (!isInCinematic()) {
            if (achievementTimer <= 0) {
                g_currentAchievement =
                    AchievementManager::s_achievementManager->popCompletedAchievement();
                MenuWidget* widget = menu->getWidgetByIndex(10);
                static_cast<Menus::Achievement*>(menu->getState(achievementStateName))
                    ->SetAchievement(g_currentAchievement);
                widget->Show();
                widget->UpdateLocalization();
                SoundManager::getInstance()->fireAndForget(105, 0, false, 0);
                achievementTimer = 5000;
                menu->resetWidgetVisibility();
            }
        }
    }
    if (achievementTimer > 0) {
        achievementTimer -= elapsed;
        if (achievementTimer <= 0 || isInCinematic()) {
            achievementTimer = 0;
            menu->getWidgetByIndex(10)->Hide(true);
            if (isInCinematic() && g_currentAchievement)
                AchievementManager::s_achievementManager->pushCompletedAchievement(g_currentAchievement);
            g_currentAchievement = 0;
        }
    }

    if ((StoryManager::getInstance()->flags & 1) && menu->getDepth() <= 0 && !isInCinematic() &&
        (mission->getState() == 0 || mission->getState() == 4) && carNameTimer <= 0 &&
        !CHudManager::s_hudManager->isAnyMessageDisplayed()) {
        if (!Player::s_weaponTutoPopped &&
            WeaponManager::s_weaponManager->showWeaponSelector(*Player::s_player->getWeaponInfos())) {
            MenuManager::getInstance()->setTutorialIds(STRING_TUTORIAL_WEAPON_1,
                                                       STRING_TUTORIAL_WEAPON_2);
            MenuManager::getInstance()->showTutorial();
            CHudManager::s_hudManager->blink(6);
            Player::s_weaponTutoPopped = true;
        }
    }
    setCanSkipDialog(true);
}

void ScriptManager::resetStoryScripts(bool keepLocked, int id)
{
    int count = getScriptCount(Script::Normal);
    for (int i = 0; i < count; ++i) {
        Script* script = getScript(i, Script::Normal);
        if (script) {
            script->rewind(-1);
            script->lock();
            if (i == id)
                script->setState(Script::Running, Player::AnyContext);
        }
    }
    if (!keepLocked)
        getInstance()->unlockStoryScripts();
}

// Inferred only from the branch estimates that retail's spill slots need; retail holds no
// trace of these names. GCC inlines them after it has estimated the branches, so a test of a
// constant result leaves no code but keeps its effect on the block frequencies.
template <typename T>
struct ScriptLoadOptions {
    static int level() { return 1; }
    static void reportMissing() {}
};
extern template struct ScriptLoadOptions<int>;

static inline int getLevel(int (*level)())
{
    return level();
}

static inline void report(void (*reporter)())
{
    reporter();
}

bool ScriptManager::loadScriptFile(const char* filename, Script::eType type)
{
    IStreamBase* stream = FileSystemBase::s_fileSystemBase->open(filename);
    if (!stream) {
        report(ScriptLoadOptions<int>::reportMissing);
        return false;
    }
    ReadField(stream, scriptCapacity[type]);
    if (scriptCapacity[type] > 0) {
        if (getLevel(ScriptLoadOptions<int>::level) > 0) {
            scripts[type] = (Script**)CustomAlloc(scriptCapacity[type] * sizeof(Script*),
                                                  scriptManagerFile, 463, 2);
            memset(scripts[type], 0, scriptCapacity[type] * sizeof(Script*));
            bool valid = true;
            for (int i = 0; i < scriptCapacity[type] && valid; ++i) {
                int commandCount;
                ReadField(stream, commandCount);
                Script* script = new (scriptManagerFile, 473, 1) Script(commandCount, type);
                for (int j = 0; j < commandCount; ++j) {
                    // Each command starts with its type, which the command reads again itself.
                    unsigned long long position = stream->tell();
                    int id = -1;
                    // Inferred: a redundant null test, removed by GCC after the branch estimates.
                    if (this)
                        ReadField(stream, id);
                    stream->seek(position);
                    if (static_cast<unsigned int>(id) < COMMAND_CREATOR_COUNT && creators[id]) {
                        IScriptCommand* command = creators[id](script);
                        command->read(stream);
                        script->addCommand(command);
                    } else {
                        valid = false;
                        break;
                    }
                }
                addScript(script, type);
            }
        }
    }
    FileSystemBase::s_fileSystemBase->close(stream);
    return scriptCapacity[type] == scriptCount[type];
}

void ScriptManager::loadScripts()
{
    loadScriptFile(allScriptsFile, Script::Normal);
    loadScriptFile(aiScriptsFile, Script::AI);

    IStreamBase* stream = FileSystemBase::s_fileSystemBase->open(unlockedScriptsFile);
    ReadField(stream, unlockedCount);
    if (unlockedCount) {
        unlockedIDs = (int*)CustomAlloc(unlockedCount * sizeof(int), scriptManagerFile, 522, 2);
        for (int i = 0; i < unlockedCount; ++i) {
            StreamReader::readAs(stream, &unlockedIDs[i]);
            FromLittleEndian(unlockedIDs[i]);
        }
    }
    FileSystemBase::s_fileSystemBase->close(stream);
}

// Miami keeps two script arrays (normal and AI) with their capacities and counts.
void ScriptManager::unload()
{
    clearProps();
    carNameAnimation->SetAnim(-1);
    cinematicBars->SetAnim(-1);
    for (int type = 0; type < Script::TypeCount; ++type) {
        if (scripts[type]) {
            for (int i = 0; i < scriptCount[type]; ++i)
                SafeDelete(scripts[type][i]);
            if (scripts[type])
                delete[] scripts[type];
            scripts[type] = 0;
        }
        scriptCapacity[type] = 0;
        scriptCount[type] = 0;
    }
    if (chapterStartupIDs)
        delete[] chapterStartupIDs;
    chapterStartupIDs = 0;
    s_me = 0;
    s_fadeIntensity = -999;
    s_fadeTime = -999;
    s_failure = 0;
    s_failureTime = 0;
}

// Retail source lines of the original allocations.
#define GAME_NEW(line) new (scriptManagerFile, line, 1)

void ScriptManager::setup()
{
    carNameAnimation = GAME_NEW(353) AnimObject();
    carNameAnimation->sprite = CHudManager::s_hudManager->sprite;
    carNameAnimation->SetPosition(0, 0, 0);

    cinematicsHudSprite = GAME_NEW(357) ASprite(cinematicsHudFile);
    cinematicsHudSprite->MakeImage(0, 0);
    cinematicsHudSprite->cached = false;

    cinematicBars = GAME_NEW(361) AnimObject();
    cinematicBars->sprite = cinematicsHudSprite;
    cinematicBars->SetPosition(0, 0, 0);

    skipButton = GAME_NEW(378) VirtualButton(cinematicsHudSprite, 1, EvVButton::ButtonType::Skip, false);
    skipButton->hide();
    EventManager::s_eventManager->attach(13, this);
}

Prop& Prop::operator=(const Prop& other)
{
    if (this != &other) {
        node = other.node;
        name = strdup(other.name);
        group = strdup(other.group);
    }
    return *this;
}

Prop::Prop(glitch::scene::ISceneNode* sceneNode, const char* propName, const char* propGroup)
{
    node = sceneNode;
    name = strdup(propName);
    group = strdup(propGroup);
}

void ScriptManager::loadProps()
{
    glitch::video::IVideoDriver* driver = Application::GetInstance()->device->driver;
    Data::Prop data;
    IStreamBase* stream = FileSystemBase::s_fileSystemBase->open(propsFile);
    int count;
    ReadField(stream, count);
    props = new (scriptManagerFile, 575, 2) Prop[count];
    for (int i = 0; i < count; ++i) {
        data.read(stream);
        glitch::scene::ISceneNode* node = glitch::collada::CColladaDatabase::constructScene(
            driver, data.file, CLightFactory::getInstance());
        props[i] = Prop(node, data.name, data.parent);
    }
    FileSystemBase::s_fileSystemBase->close(stream);
}

int ScriptManager::getAvailableMissionScripts(ScriptVector& result, bool includeCurrent) const
{
    Mission* current = StoryManager::getInstance()->mission;
    for (int i = 0; i < scriptCount[Script::Normal]; ++i) {
        if (scripts[Script::Normal][i]->getState() != 2)
            continue;
        IScriptCommand* command = scripts[Script::Normal][i]->peekCommand(0);
        int missionID = scripts[Script::Normal][i]->getMissionID();
        bool available = false;
        if (missionID != -1 && missionID != current->id) {
            if (command && (command->getType() == 142 || command->getType() == 128))
                available = true;
        }
        if (!available && includeCurrent && missionID != -1 && missionID == current->id)
            available = true;
        if (available)
            result.push_back(scripts[Script::Normal][i]);
    }
    return result.size();
}

void ScriptManager::tearDown()
{
    unload();
    delete skipButton;
    skipButton = 0;
    SafeDelete(carNameAnimation);
    SafeDelete(cinematicBars);
    delete cinematicsHudSprite;
    cinematicsHudSprite = 0;
    delete introSprite;
    introSprite = 0;
    for (int type = 0; type < Script::TypeCount; ++type) {
        if (scripts[type]) {
            for (int i = 0; i < scriptCount[type]; ++i)
                SafeDelete(scripts[type][i]);
            if (scripts[type])
                delete[] scripts[type];
            scripts[type] = 0;
        }
    }
    EventManager::s_eventManager->detach(13, this);
}

// Retail keeps these globals in one .data block. The verifier places each initialized global by
// itself, so each one names its own section here; the attribute changes no code.
#define OWN_DATA_SECTION(symbol) __attribute__((section(".data." #symbol)))

bool ScriptManager::debugOn OWN_DATA_SECTION(_ZN13ScriptManager7debugOnE) = true;
int ScriptManager::s_fadeIntensity OWN_DATA_SECTION(_ZN13ScriptManager15s_fadeIntensityE) = -999;
int ScriptManager::s_fadeTime OWN_DATA_SECTION(_ZN13ScriptManager10s_fadeTimeE) = -999;
bool ScriptManager::s_useSnipingTransition OWN_DATA_SECTION(_ZN13ScriptManager22s_useSnipingTransitionE) = true;
