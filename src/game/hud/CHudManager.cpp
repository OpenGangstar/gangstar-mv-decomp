// CHudManager.cpp (retail translation unit, file symbol index 2886).
// Merged from the per-function fragments. Several of them were adapted from
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CHudManager.cpp; see src/game/world/WCH-LICENSE.txt.
// Only consumed virtual slots and observed Miami manager offsets are declared.
// -finline-limit=72 keeps the vector's _M_insert_overflow out of line in load(), as in retail.

extern "C" void* memmove(void* destination, const void* source, __SIZE_TYPE__ size);

void* CustomAlloc(unsigned int size);
void* CustomAlloc(unsigned int size, const char* file, int line, int flags);
void CustomFree(void* pointer, int flags);
void operator delete(void*) throw();

inline void* operator new(unsigned int size, const char* file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

#define HUD_MANAGER_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\CHudManager.cpp"

// The retail linker pooled this string into another unit's .rodata. This unit is built without
// per-object data sections, so the default section name is spelled out.
static const char blockingTutorialState[] __attribute__((section(".rodata._ZL21blockingTutorialState"))) =
    "BlockingTutorial";

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
}

// Shared header static; its dynamic initialisation is the TU's static initializer.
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

namespace glitch {
namespace video {
// Byte-aligned colour; assignments are copied with memcpy.
struct SColor {
    unsigned char component[4];
};
class ITexture;
} // namespace video

class IReferenceCounted {
public:
    void grab() const { ++referenceCount; }
    void drop() const;

private:
    void* vtable;               // +0
    mutable int referenceCount; // +4
};
} // namespace glitch

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr& other) : pointer(other.pointer)
    {
        if (pointer)
            reinterpret_cast<const glitch::IReferenceCounted*>(pointer)->grab();
    }
    ~intrusive_ptr()
    {
        if (pointer)
            reinterpret_cast<const glitch::IReferenceCounted*>(pointer)->drop();
    }

private:
    T* pointer;
};
} // namespace boost

// The HUD sprite sheet at CHudManager+36.
class ASprite {
public:
    ASprite(const char* fileName);
    virtual ~ASprite();
    int MakeImage(int palette, unsigned int flags);
    static void CreateRenderer(boost::intrusive_ptr<glitch::video::ITexture> texture);

    unsigned char unobserved4[8];
    boost::intrusive_ptr<glitch::video::ITexture> texture; // +12
    unsigned char unobserved16[17];
    bool flag33;                                           // +33, cleared after MakeImage
    unsigned char unobserved34[18];
};

namespace std {
template <class Iterator>
void sort(Iterator first, Iterator last);
}

// The update slot is declared but not defined here, so it is IUpdatable's
// key function and the IUpdatable vtable stays in its own translation unit.
class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed);
};

class IDrawable {
public:
    virtual ~IDrawable();
    virtual void draw2d() const = 0;
};

class ITouchable {
public:
    virtual ~ITouchable();
};

// Timer reached through Application+0x179bc, then +32; slot +16 returns
// the current time in milliseconds.
class ITimer {
public:
    virtual void unobservedSlot0();
    virtual void unobservedSlot4();
    virtual void unobservedSlot8();
    virtual void unobservedSlot12();
    virtual unsigned int getTime();
};

struct ApplicationDevice {
    unsigned char unobserved0[32];
    ITimer* timer; // +32
};

class Application {
public:
    static Application* GetInstance();
    void RegisterForDrawingOnHUD(IDrawable* drawable);
    void UnRegisterForDrawingOnHUD(IDrawable* drawable);
    void RegisterForUpdate(IUpdatable* updatable);
    void UnRegisterForUpdate(IUpdatable* updatable);
    void GetScreenScaleFactors(float& x, float& y) const;

    unsigned char unobserved0[0x179bc];
    ApplicationDevice* device; // +0x179bc
};

class Weapon {
public:
    int getWeaponType() const;
    void show();
    void hide();
};

class Character {
public:
    void stopShooting();
};

// The player's vehicle: the flag at +292 selects the health bar instead of the car bar.
class Vehicle {
public:
    unsigned char unobserved0[292];
    bool showsHealthBar; // +292
};

class Player {
public:
    static Player* s_player;

    virtual void unknownPlayerSlot0();
    virtual void unknownPlayerSlot1();
    virtual void unknownPlayerSlot2();
    virtual void unknownPlayerSlot3();
    virtual void unknownPlayerSlot4();
    virtual void unknownPlayerSlot5();
    virtual void unknownPlayerSlot6();
    virtual void unknownPlayerSlot7();
    virtual void unknownPlayerSlot8();
    virtual void unknownPlayerSlot9();
    virtual void unknownPlayerSlot10();
    virtual void unknownPlayerSlot11();
    virtual void unknownPlayerSlot12();
    virtual void unknownPlayerSlot13();
    virtual void unknownPlayerSlot14();
    virtual void unknownPlayerSlot15();
    virtual void unknownPlayerSlot16();
    virtual Vehicle* getVehicle();       // slot 17 (+68)
    virtual Weapon* getCurrentWeapon(); // slot 18 (+72)

    bool showWeaponSelector();
    bool isFreeToMove() const
    {
        if (state669)
            return false;
        return !state459;
    }
    bool canUseWeapon() const
    {
        if (!isFreeToMove())
            return false;
        return !state45a;
    }

    unsigned char unobserved4[0x449 - 4];
    bool shooting;                       // +0x449
    unsigned char unobserved44a[0x459 - 0x44a];
    bool state459;                       // +0x459
    bool state45a;                       // +0x45a
    unsigned char unobserved45b[0x669 - 0x45b];
    bool state669;                       // +0x669
};

class MenuManager {
public:
    enum eText { };
    static MenuManager* getInstance();
    int getDepth() const;
    bool isCurrentState(const char* name) const;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

// Bit 0x20 of LevelObject +4 records that the object is tracked on the map.
class LevelObject {
public:
    unsigned char unobserved0[4];
    unsigned short flags; // +4
};

struct HudTouchRegion {
    float left;
    float top;
    float right;
    float bottom;
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;

    virtual void unobservedSlot0();
    virtual void unobservedSlot4();
    virtual void unobservedSlot8();
    virtual void unobservedSlot12();
    virtual void unobservedSlot16();
    virtual void unobservedSlot20();
    virtual void unobservedSlot24();
    virtual void unobservedSlot28();
    virtual void unobservedSlot32();
    virtual void unobservedSlot36();
    virtual void unobservedSlot40();
    virtual void unobservedSlot44();
    virtual void unobservedSlot48();
    virtual void unobservedSlot52();
    virtual long getTouchIDInitiatedInRegion(const HudTouchRegion& region); // +56
    virtual long getTouchIDInRegion(const HudTouchRegion& region);          // +60

    unsigned int getTouchIDList(long* ids, unsigned int capacity) const;
};

// Receives the touches that no HUD element used.
class DefaultTouchReceiver {
public:
    virtual void processTouch(long id);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
};

// HUD elements: IUpdatable at +0, IDrawable at +4, ITouchable at +8.
// Primary slots: destructors +0/+4, update +8, hide +12, show +16,
// isVisible +20, isBlinking +24, getTouchRegion +28, reset +32, draw2d +36,
// processTouch +40, processTouchRelease +44, isUsed +48.
class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite* sprite, int frame, bool visible);
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void draw2d() const;
    virtual void processTouch(long id);
    virtual void processTouchRelease();
    virtual bool isUsed() const;

    void blink(bool enabled, bool restart);
    void setWasInRegionLastFrame(bool inRegion);

    static int s_dt; // elapsed milliseconds of the current update

    // Restart the fade: alpha step at +64 and alpha at +84.
    void poke()
    {
        fadeElapsed = 0;
        alpha = 255;
    }

    unsigned char unobserved12[52];
    int fadeElapsed; // +64
    unsigned char unobserved68[16];
    int alpha;       // +84
};

struct EvVButton {
    struct ButtonType {
        enum Type { };
    };
};

class Wheel : public HudElement {
public:
    Wheel(ASprite* sprite, int frame);

private:
    unsigned char unobserved88[28];
};

class VirtualButton : public HudElement {
public:
    VirtualButton(ASprite* sprite, int frame, EvVButton::ButtonType::Type type, bool visible);

private:
    unsigned char unobserved88[4];
};

class SlideControl : public HudElement {
public:
    enum SlideControlMode { };
    SlideControl(ASprite* sprite, int barFrame, int knobFrame, SlideControlMode mode);

private:
    unsigned char unobserved88[48];
};

class WantedMeter : public HudElement {
public:
    WantedMeter(ASprite* sprite, int frame);

private:
    unsigned char unobserved88[28];
};

class HitWarning : public HudElement {
public:
    HitWarning(ASprite* sprite, int frame);

private:
    unsigned char unobserved88[32];
};

class Background : public HudElement {
public:
    Background(ASprite* sprite, int frame);

private:
    unsigned char unobserved88[8];
};

class Message : public HudElement {
public:
    Message(ASprite* sprite, MenuManager::eText text, int firstFrame, int secondFrame);

private:
    unsigned char unobserved88[64];
};

class MissionObjective : public HudElement {
public:
    MissionObjective(ASprite* sprite, MenuManager::eText text, int firstFrame, int secondFrame);

private:
    unsigned char unobserved88[64];
};

class RetroEffect : public HudElement {
public:
    RetroEffect();

    unsigned char unobserved88[4];
    float intensity;              // +92
    glitch::video::SColor colorA; // +96
    glitch::video::SColor colorB; // +100
    glitch::video::SColor colorC; // +104
};

class Gauge : public HudElement {
public:
    Gauge(ASprite* sprite, int firstFrame, int secondFrame, int thirdFrame);
    void triggerFlash(int period, int duration);

    unsigned char unobserved88[33];
    bool flashRequested; // +121, read by Gauge::update
    unsigned char unobserved122[22];
};

class HealthBar : public Gauge {
public:
    HealthBar(ASprite* sprite, int firstFrame, int secondFrame, int thirdFrame);
};

class ArmorBar : public Gauge {
public:
    ArmorBar(ASprite* sprite, int firstFrame, int secondFrame, int thirdFrame);
};

class CarBar : public Gauge {
public:
    CarBar(ASprite* sprite, int firstFrame, int secondFrame, int thirdFrame);
};

class ThrowBar : public Gauge {
public:
    ThrowBar(ASprite* sprite, int firstFrame, int secondFrame, int thirdFrame);
};

class SpyGauge : public HudElement {
public:
    SpyGauge(ASprite* sprite, int firstFrame, int secondFrame, int thirdFrame, int fourthFrame,
             int fifthFrame);
    void useSpyBG();
    void useDriveBadBG();
    void useDriveWellBG();

private:
    unsigned char unobserved88[72];
};

class Cash : public HudElement {
public:
    Cash(ASprite* sprite, int text, int frame, int displayTime, int fadeTime, int mode);
    void setColor(int color);
    void addCash(int amount);

private:
    unsigned char unobserved88[56];
};

class MiniMap : public HudElement {
public:
    MiniMap(ASprite* sprite, int firstFrame, int secondFrame, int thirdFrame, int fourthFrame);
    void cleanCarForMapTracking();
    void deregisterAllForMapTracking();
    void deregisterForMapTracking(LevelObject* object);
    void registerForMapTracking(LevelObject* object, bool flag);

    unsigned char unobserved88[12];
    void* followedObject; // +100
    unsigned char unobserved104[44];
};

class AnalogStick : public HudElement {
public:
    enum Mode { Mode0 = 0, Mode1 = 1, Mode2 = 2 };
    AnalogStick(ASprite* sprite, int firstFrame, int secondFrame);
    void switchMode(Mode mode);

private:
    unsigned char unobserved88[52];
};

class AnimatedButton : public HudElement {
public:
    AnimatedButton(ASprite* sprite, int animation, EvVButton::ButtonType::Type type, bool visible);
    void setAnim(int anim);

private:
    unsigned char unobserved88[8];
};

class WeaponSelector : public HudElement {
public:
    WeaponSelector(ASprite* sprite, int frame);
    void setWeapon(Weapon* weapon);

private:
    unsigned char unobserved88[20];
};

class ToggleButton : public HudElement {
public:
    ToggleButton(ASprite* sprite, int offFrame, int onFrame);

    unsigned char unobserved88[8];
    bool toggled; // +96
};

class Radio : public HudElement {
public:
    Radio(ASprite* sprite, int firstFrame, int secondFrame, int thirdFrame, int fourthFrame,
          int fifthFrame, int sixthFrame);

    unsigned char unobserved88[28];
    unsigned int radioFlags; // +116
};

class HudScreen {
public:
    HudScreen();
    virtual ~HudScreen();

    unsigned char unobserved4[84];
    bool active; // +88
    unsigned char unobserved89[59];
};

class CHudManager;

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;
    virtual bool isWalkingHud() const;
    virtual bool isDrivingHud() const;
    virtual bool isFlyingHud() const;
};

class CWalkingHud : public IHud {
public:
    explicit CWalkingHud(CHudManager* manager);
    ~CWalkingHud();
    virtual void show();
    virtual void hide();

    void showMinisave(bool show);
    void notNearCover();
    void nearCover();
    void showSprint(bool show);
    void showCash(bool show);
    void showSpyGauge(bool show);
    bool isNearShop() const;
    void notNearShop();
    void nearShop();
    void notNearCar();
    void nearCar();

private:
    unsigned char storage[20];
};

class CDrivingHud : public IHud {
public:
    explicit CDrivingHud(CHudManager* manager);
    ~CDrivingHud();
    virtual void show();
    virtual void hide();

    void showMinisave(bool show);
    void toggleAttackButton(bool show);
    void showCash(bool show);
    void showSpyGauge(bool show);

    unsigned char unobserved4[4];
    unsigned int componentFlags; // +8
    bool hasFlag(unsigned int flag) const { return (componentFlags & flag) != 0; }

private:
    unsigned char storage[12];
};

class CFlyingHud : public IHud {
public:
    explicit CFlyingHud(CHudManager* manager);
    ~CFlyingHud();
    virtual void show();
    virtual void hide();

    void toggleAttackButton(bool show);

private:
    unsigned char storage[20];
};

class CSniperHud : public IHud {
public:
    explicit CSniperHud(CHudManager* manager);
    ~CSniperHud();
    virtual void show();
    virtual void hide();

private:
    unsigned char storage[20];
};

class CCameraHud : public IHud {
public:
    explicit CCameraHud(CHudManager* manager);
    ~CCameraHud();
    virtual void show();
    virtual void hide();

private:
    unsigned char storage[20];
};

template <class T> class GameAllocator {
public:
    static T* allocate(unsigned int count, unsigned int& allocated)
    {
        allocated = count;
        return static_cast<T*>(CustomAlloc(count * sizeof(T)));
    }
    static void deallocate(T* pointer) { CustomFree(pointer, 0); }
};

namespace std {
struct __true_type { };

inline void* __copy_trivial(const void* first, const void* last, void* result)
{
    unsigned int bytes = static_cast<const char*>(last) - static_cast<const char*>(first);
    if (__builtin_expect(bytes != 0, 0))
        return static_cast<char*>(memmove(result, first, bytes)) + bytes;
    return result;
}

template <class T> inline const T& max(const T& a, const T& b)
{
    return a < b ? b : a;
}

// The STLport 5.1 vector members used here. The destructor releases the buffer through the game
// allocator. Every caller of _M_insert_overflow appends one element at the end, so GCC specialises
// it into a local IPA clone, as retail does (0x2b6990).
template <class T, class A> class vector {
public:
    vector() : _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    ~vector()
    {
        if (_M_start)
            CustomFree(_M_start, 0);
    }
    unsigned int size() const { return _M_finish - _M_start; }
    T& operator[](unsigned int index) { return _M_start[index]; }
    void push_back(const T& value)
    {
        if (_M_finish != _M_end_of_storage) {
            *_M_finish = value;
            ++_M_finish;
        } else {
            _M_insert_overflow(_M_finish, value, __true_type(), 1, true);
        }
    }

private:
    void _M_insert_overflow(T* position, const T& value, const __true_type&, unsigned int fillLength,
                            bool atEnd);

    T* _M_start;          // +0
    T* _M_finish;         // +4
    T* _M_end_of_storage; // +8
};

template <class T, class A>
void vector<T, A>::_M_insert_overflow(T* position, const T& value, const __true_type&,
                                      unsigned int fillLength, bool atEnd)
{
    const unsigned int oldSize = size();
    unsigned int length = oldSize + max(oldSize, fillLength);
    T* newStart = A::allocate(length, length);
    T* newFinish = static_cast<T*>(__copy_trivial(_M_start, position, newStart));
    for (unsigned int n = fillLength; n > 0; --n, ++newFinish)
        *newFinish = value;
    if (!atEnd)
        newFinish = static_cast<T*>(__copy_trivial(position, _M_finish, newFinish));
    A::deallocate(_M_start);
    _M_start = newStart;
    _M_finish = newFinish;
    _M_end_of_storage = newStart + length;
}
} // namespace std

class CHudManager : public IUpdatable {
public:
    CHudManager();
    virtual void update(double elapsed);
    virtual ~CHudManager();

    static CHudManager* s_hudManager;
    static CHudManager* setup();
    static void displayOnMinimap(LevelObject* object, bool display, bool flag);

    void init();
    void show();
    void hide();
    bool isVisible() const;
    void lock();
    void unlock();
    bool isLocked() const;
    void retroEffect(const glitch::video::SColor& a, const glitch::video::SColor& b,
                     const glitch::video::SColor& c);
    void showRetro(bool show);
    void retroEffect(float intensity);
    bool isMinimapVisible();
    bool isWeaponVisible() const;
    bool isInWalkHud() const;
    bool isInDriveHud() const;
    bool isInFlyHud() const;
    bool isInSniperHud() const;
    bool isInCameraHud() const;
    void activateScreen();
    void deactivateScreen();
    void pokeWeaponSelector();
    void pokeCash();
    void toggleSnipingScope(bool show);
    bool isVehicleButtonActive() const;
    bool isCoverButtonActive() const;
    void subCash(int amount);
    void addCash(int amount);
    void pokeThrowBar(bool flash);
    void pokeCarBar(bool flash);
    void pokeArmorBar(bool flash);
    void pokeHealthBar(bool flash);
    void toggleAttackButton(bool show);
    void blink(int component);
    void toggleRadioCB(bool enabled);
    void showCash(bool show);
    void useSpyBGInSpyGauge();
    void useDriveBadBGInSpyGauge();
    void useDriveWellBGInSpyGauge();
    void showSpyGauge(bool show);
    void sniping();
    void setHUDWeapon(Weapon* weapon);
    void unregUpdatableComponents();
    void regUpdatableComponents();
    void unregDrawableComponents();
    void disable();
    void regDrawableComponents();
    void enable();
    void hideSprint(bool restartTimer);
    void showSprint();
    void hideMinisave();
    void showMinisave();
    bool isNearShop() const;
    void notNearShop();
    void nearShop();
    void notNearCover();
    void nearCover();
    void notNearCar();
    void nearCar();
    void walking();
    void flying();
    void driving();
    void free();
    void load();

private:
    IHud* activeHud;                   // +4
    IHud* initialHud;                  // +8, walking HUD
    IHud* drivingHud;                  // +12
    IHud* flyingHud;                   // +16
    IHud* sniperHud;                   // +20
    IHud* cameraHud;                   // +24
    unsigned int elementsLow;          // +28
    unsigned int elementsHigh;         // +32
    ASprite* sprite;              // +36
    AnalogStick* analogStick;          // +40
    Wheel* wheel;                // +44
    VirtualButton* component48;        // +48
    VirtualButton* component52;        // +52
    VirtualButton* component56;        // +56
    VirtualButton* component60;        // +60
    VirtualButton* component64;        // +64
    VirtualButton* component68;        // +68
    VirtualButton* enterVehicleButton; // +72
    VirtualButton* enterShopButton;    // +76
    VirtualButton* component80;        // +80
    SlideControl* component84;         // +84
    SlideControl* component88;         // +88
    VirtualButton* component92;        // +92
    VirtualButton* component96;        // +96
    VirtualButton* component100;       // +100
    VirtualButton* component104;       // +104
    VirtualButton* coverButton;        // +108
    VirtualButton* component112;       // +112
    ToggleButton* component116;        // +116
    Radio* component120;               // +120
    AnimatedButton* component124;      // +124
    HudElement* snipingScope;          // +128
    Background* component132;          // +132
    VirtualButton* component136;       // +136
    VirtualButton* component140;       // +140
    HudScreen* screen;                 // +144
    AnimatedButton* radioButton;       // +148
    RetroEffect* retroOverlay;         // +152
    MiniMap* minimap;                  // +156
    HealthBar* healthBar;              // +160
    ArmorBar* armorBar;                // +164
    CarBar* carBar;                    // +168
    ThrowBar* throwBar;                // +172
    SpyGauge* spyGauge;                // +176
    Cash* cashIcon;                    // +180
    Cash* cash;                        // +184
    WantedMeter* component188;         // +188
    HitWarning* component192;          // +192
    Message* component196;             // +196
    Message* component200;             // +200
    MissionObjective* component204;    // +204
    WeaponSelector* weaponSelector;    // +208
    std::vector<HudElement*, GameAllocator<HudElement*> > resetElements; // +212
    DefaultTouchReceiver* defaultReceiver; // +224
    unsigned int sprintHiddenTime;     // +228
    bool locked;                       // +232
    bool hidden;                       // +233
};

void CHudManager::init()
{
    defaultReceiver = 0;
    activeHud = initialHud;
}

// Miami show() drops the cutscene global, clears the flash-request byte on
// the three gauges at +160..+168 and clears the manager byte at +233.
void CHudManager::show()
{
    activeHud->show();
    healthBar->flashRequested = false;
    armorBar->flashRequested = false;
    carBar->flashRequested = false;
    hidden = false;
}

namespace {

struct HudHideStorage {
    unsigned char unobservedPrefix[4];
    IHud* activeHud;
    unsigned char unobservedBeforeResetRange[204];
    HudElement** resetBegin;
    HudElement** resetEnd;
    unsigned char unobservedBeforeHidden[13];
    bool hidden;
};

typedef char CheckHudHideLayout[
    sizeof(IHud*) == 4 && sizeof(HudElement**) == 4 && sizeof(bool) == 1
    && __builtin_offsetof(HudHideStorage, activeHud) == 4
    && __builtin_offsetof(HudHideStorage, resetBegin) == 212
    && __builtin_offsetof(HudHideStorage, resetEnd) == 216
    && __builtin_offsetof(HudHideStorage, hidden) == 233 ? 1 : -1];

} // namespace

void CHudManager::hide()
{
    HudHideStorage& hud = *reinterpret_cast<HudHideStorage*>(this);
    unsigned int count = hud.resetEnd - hud.resetBegin;
    if (count != 0) {
        unsigned int index = 0;
        do {
            hud.resetBegin[index]->reset();
            ++index;
        } while (index < static_cast<unsigned int>(hud.resetEnd - hud.resetBegin));
    }
    hud.activeHud->hide();
    hud.hidden = true;
}

bool CHudManager::isVisible() const { return activeHud->isVisible(); }

void CHudManager::lock() { locked = true; }

void CHudManager::unlock() { locked = false; }

bool CHudManager::isLocked() const { return locked; }

void CHudManager::retroEffect(const glitch::video::SColor& a, const glitch::video::SColor& b,
                              const glitch::video::SColor& c)
{
    retroOverlay->show();
    RetroEffect* overlay = retroOverlay;
    overlay->colorA = a;
    overlay->colorB = b;
    overlay->colorC = c;
}

void CHudManager::showRetro(bool show)
{
    if (show)
        retroOverlay->show();
    else
        retroOverlay->hide();
}

void CHudManager::retroEffect(float intensity)
{
    retroOverlay->show();
    retroOverlay->intensity = intensity;
}

bool CHudManager::isMinimapVisible() { return minimap->isVisible(); }

bool CHudManager::isWeaponVisible() const { return weaponSelector->isVisible(); }

bool CHudManager::isInWalkHud() const { return activeHud == initialHud; }

bool CHudManager::isInDriveHud() const { return activeHud == drivingHud; }

bool CHudManager::isInFlyHud() const { return activeHud == flyingHud; }

bool CHudManager::isInSniperHud() const { return activeHud == sniperHud; }

bool CHudManager::isInCameraHud() const { return activeHud == cameraHud; }

void CHudManager::activateScreen() { screen->active = true; }

void CHudManager::deactivateScreen() { screen->active = false; }

void CHudManager::pokeWeaponSelector() { weaponSelector->poke(); }

void CHudManager::pokeCash() { cashIcon->poke(); }

void CHudManager::toggleSnipingScope(bool show)
{
    if (show)
        snipingScope->show();
    else
        snipingScope->hide();
}

bool CHudManager::isVehicleButtonActive() const { return enterVehicleButton->isVisible(); }

bool CHudManager::isCoverButtonActive() const { return coverButton->isVisible(); }

void CHudManager::subCash(int amount)
{
    cashIcon->poke();
    cash->setColor(2);
    cash->addCash(amount);
    cash->show();
    cash->poke();
}

void CHudManager::addCash(int amount)
{
    cashIcon->poke();
    cash->setColor(1);
    cash->addCash(amount);
    cash->show();
    cash->poke();
}

void CHudManager::pokeThrowBar(bool flash)
{
    throwBar->poke();
    if (flash)
        throwBar->triggerFlash(250, 1000);
    else
        throwBar->triggerFlash(0, 0);
}

void CHudManager::pokeCarBar(bool flash)
{
    carBar->poke();
    if (flash)
        carBar->triggerFlash(250, 1000);
}

void CHudManager::pokeArmorBar(bool flash)
{
    armorBar->poke();
    if (flash)
        armorBar->triggerFlash(250, 1000);
}

void CHudManager::pokeHealthBar(bool flash)
{
    healthBar->poke();
    if (flash)
        healthBar->triggerFlash(250, 1000);
}

void CHudManager::toggleAttackButton(bool show)
{
    if (activeHud->isDrivingHud())
        static_cast<CDrivingHud*>(drivingHud)->toggleAttackButton(show);
    else if (activeHud->isFlyingHud())
        static_cast<CFlyingHud*>(flyingHud)->toggleAttackButton(show);
}

void CHudManager::blink(int component)
{
    switch (component) {
    case 0:
        analogStick->blink(true, false);
        break;
    case 1:
        component88->blink(true, false);
        wheel->blink(true, false);
        break;
    case 2:
        component84->blink(true, false);
        component56->blink(true, false);
        component64->blink(true, false);
        component60->blink(true, false);
        component68->blink(true, false);
        break;
    case 3:
        component80->blink(true, false);
        break;
    case 4:
        enterVehicleButton->blink(true, true);
        break;
    case 5:
        enterShopButton->blink(true, true);
        break;
    case 6:
        weaponSelector->blink(true, false);
        break;
    case 7:
        coverButton->blink(true, false);
        break;
    case 8:
        component112->blink(true, false);
        break;
    case 9:
        component124->blink(true, true);
        break;
    }
}

void CHudManager::toggleRadioCB(bool enabled)
{
    if (enabled)
        radioButton->setAnim(43);
    else
        radioButton->setAnim(42);
}

void CHudManager::showCash(bool show)
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud*>(activeHud)->showCash(show);
    else if (activeHud)
        static_cast<CDrivingHud*>(activeHud)->showCash(show);
}

void CHudManager::useSpyBGInSpyGauge() { spyGauge->useSpyBG(); }

void CHudManager::useDriveBadBGInSpyGauge() { spyGauge->useDriveBadBG(); }

void CHudManager::useDriveWellBGInSpyGauge() { spyGauge->useDriveWellBG(); }

void CHudManager::showSpyGauge(bool show)
{
    static_cast<CWalkingHud*>(initialHud)->showSpyGauge(show);
    static_cast<CDrivingHud*>(drivingHud)->showSpyGauge(show);
}

// Weapon type 15 switches to the HUD at +24, every other weapon to +20.
void CHudManager::sniping()
{
    bool visible = activeHud->isVisible();
    activeHud->hide();
    if (Player::s_player->getCurrentWeapon()->getWeaponType() == 15)
        activeHud = cameraHud;
    else
        activeHud = sniperHud;
    if (visible)
        activeHud->show();
}

// Routes the touches to the HUD elements, passes the first unused one to the default receiver,
// then keeps the driving gauges, the weapon and the attack button in step with the player.
void CHudManager::update(double elapsed)
{
    HudElement::s_dt = static_cast<int>(elapsed);
    const Application* application = Application::GetInstance();
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    application->GetScreenScaleFactors(scaleX, scaleY);
    if (component116->toggled)
        component120->radioFlags &= ~1u;
    else
        component120->radioFlags |= 1u;

    if (!locked) {
        TouchScreenBase* screen = TouchScreenBase::s_touchScreenBase;
        long usedIds[64];
        long touchIds[64];
        unsigned int usedCount = 0;
        for (unsigned int index = 0; index < resetElements.size(); ++index) {
            HudElement* element = resetElements[index];
            HudTouchRegion region = element->getTouchRegion();
            region.left *= scaleX;
            region.top *= scaleY;
            region.right *= scaleX;
            region.bottom *= scaleY;
            const long touch = screen->getTouchIDInitiatedInRegion(region);
            if (touch != -1) {
                if (element->isVisible()) {
                    element->blink(false, false);
                    element->processTouch(touch);
                    usedIds[usedCount++] = touch;
                }
            } else if (element->isUsed()) {
                element->blink(false, false);
                element->processTouchRelease();
            }
            element->setWasInRegionLastFrame(screen->getTouchIDInRegion(region) != -1);
        }
        std::sort(usedIds, usedIds + usedCount);
        const unsigned int touchCount = screen->getTouchIDList(touchIds, 64);
        if (defaultReceiver) {
            if (touchCount > usedCount) {
                for (unsigned int index = 0; index < touchCount; ++index) {
                    if (index >= usedCount || touchIds[index] != usedIds[index]) {
                        defaultReceiver->processTouch(touchIds[index]);
                        break;
                    }
                }
            } else if (defaultReceiver->isUsed()) {
                defaultReceiver->processTouchRelease();
            }
        }
    }

    if (activeHud == drivingHud && activeHud->isVisible()) {
        const unsigned int oldFlag = static_cast<CDrivingHud*>(drivingHud)->componentFlags & 0x1000000;
        if (MenuManager::getInstance()->getDepth() == 0) {
            static_cast<CDrivingHud*>(drivingHud)->componentFlags |= 0x1000000;
            static_cast<CDrivingHud*>(drivingHud)->componentFlags |= 16;
        } else if (MenuManager::getInstance()->getDepth() != 0
                   && !MenuManager::getInstance()->isCurrentState(blockingTutorialState)) {
            static_cast<CDrivingHud*>(drivingHud)->componentFlags &= ~0x1000000u;
            static_cast<CDrivingHud*>(drivingHud)->componentFlags &= ~16u;
        }
        if (static_cast<bool>(oldFlag) != static_cast<CDrivingHud*>(drivingHud)->hasFlag(0x1000000)) {
            drivingHud->hide();
            drivingHud->show();
        }
        if (Player::s_player && Player::s_player->getVehicle() && Player::s_player->getVehicle()->showsHealthBar) {
            carBar->hide();
            healthBar->show();
        } else if (healthBar->isVisible()) {
            healthBar->hide();
            carBar->show();
        }
    }

    if (Player::s_player) {
        if (activeHud == initialHud && activeHud->isVisible()) {
            if (Player::s_player->canUseWeapon()) {
                Player::s_player->getCurrentWeapon()->show();
                component80->show();
            } else {
                if (Player::s_player->getCurrentWeapon()->getWeaponType() == 10) {
                    reinterpret_cast<Character*>(reinterpret_cast<unsigned char*>(Player::s_player) + 4)
                        ->stopShooting();
                    Player::s_player->shooting = false;
                }
                Player::s_player->getCurrentWeapon()->hide();
                component80->hide();
            }
        } else {
            toggleAttackButton(Player::s_player->showWeaponSelector()
                               && !ScriptManager::getInstance()->isInCinematic());
        }
    }
}

void CHudManager::setHUDWeapon(Weapon* weapon) { weaponSelector->setWeapon(weapon); }

void CHudManager::unregUpdatableComponents()
{
    Application* app = Application::GetInstance();
    app->UnRegisterForUpdate(minimap);
    app->UnRegisterForUpdate(healthBar);
    app->UnRegisterForUpdate(armorBar);
    app->UnRegisterForUpdate(carBar);
    app->UnRegisterForUpdate(throwBar);
    app->UnRegisterForUpdate(cashIcon);
    app->UnRegisterForUpdate(component188);
    app->UnRegisterForUpdate(spyGauge);
    app->UnRegisterForUpdate(component192);
    app->UnRegisterForUpdate(component136);
    app->UnRegisterForUpdate(component140);
    app->UnRegisterForUpdate(component132);
    app->UnRegisterForUpdate(radioButton);
    app->UnRegisterForUpdate(component196);
    app->UnRegisterForUpdate(component204);
    app->UnRegisterForUpdate(component200);
}

void CHudManager::regUpdatableComponents()
{
    Application* app = Application::GetInstance();
    app->RegisterForUpdate(minimap);
    app->RegisterForUpdate(healthBar);
    app->RegisterForUpdate(armorBar);
    app->RegisterForUpdate(carBar);
    app->RegisterForUpdate(throwBar);
    app->RegisterForUpdate(cashIcon);
    app->RegisterForUpdate(component188);
    app->RegisterForUpdate(spyGauge);
    app->RegisterForUpdate(component192);
    app->RegisterForUpdate(component136);
    app->RegisterForUpdate(component140);
    app->RegisterForUpdate(component132);
    app->RegisterForUpdate(radioButton);
    app->RegisterForUpdate(component196);
    app->RegisterForUpdate(component204);
    app->RegisterForUpdate(component200);
}

void CHudManager::unregDrawableComponents()
{
    Application* app = Application::GetInstance();
    for (unsigned int index = 0; index < resetElements.size(); ++index)
        app->UnRegisterForDrawingOnHUD(resetElements[index]);
    app->UnRegisterForDrawingOnHUD(healthBar);
    app->UnRegisterForDrawingOnHUD(armorBar);
    app->UnRegisterForDrawingOnHUD(carBar);
    app->UnRegisterForDrawingOnHUD(throwBar);
    app->UnRegisterForDrawingOnHUD(cashIcon);
    app->UnRegisterForDrawingOnHUD(component188);
    app->UnRegisterForDrawingOnHUD(spyGauge);
    app->UnRegisterForDrawingOnHUD(component192);
    app->UnRegisterForDrawingOnHUD(component196);
    app->UnRegisterForDrawingOnHUD(component204);
    app->UnRegisterForDrawingOnHUD(component200);
}

void CHudManager::disable()
{
    unregDrawableComponents();
    unregUpdatableComponents();
    minimap->followedObject = 0;
    if (minimap)
        minimap->deregisterAllForMapTracking();
}

void CHudManager::regDrawableComponents()
{
    Application* app = Application::GetInstance();
    for (unsigned int index = 0; index < resetElements.size(); ++index)
        app->RegisterForDrawingOnHUD(resetElements[index]);
    app->RegisterForDrawingOnHUD(healthBar);
    app->RegisterForDrawingOnHUD(armorBar);
    app->RegisterForDrawingOnHUD(carBar);
    app->RegisterForDrawingOnHUD(throwBar);
    app->RegisterForDrawingOnHUD(cashIcon);
    app->RegisterForDrawingOnHUD(component188);
    app->RegisterForDrawingOnHUD(spyGauge);
    app->RegisterForDrawingOnHUD(component192);
    app->RegisterForDrawingOnHUD(component196);
    app->RegisterForDrawingOnHUD(component204);
    app->RegisterForDrawingOnHUD(component200);
}

void CHudManager::enable()
{
    regDrawableComponents();
    regUpdatableComponents();
    if (minimap)
        minimap->cleanCarForMapTracking();
}

void CHudManager::hideSprint(bool restartTimer)
{
    if (!activeHud->isWalkingHud())
        return;
    static_cast<CWalkingHud*>(activeHud)->showSprint(false);
    if (restartTimer)
        sprintHiddenTime = Application::GetInstance()->device->timer->getTime();
}

void CHudManager::showSprint()
{
    if (!activeHud->isWalkingHud())
        return;
    if (Application::GetInstance()->device->timer->getTime() < sprintHiddenTime + 1000)
        return;
    static_cast<CWalkingHud*>(activeHud)->showSprint(true);
    sprintHiddenTime = 0;
}

void CHudManager::hideMinisave()
{
    static_cast<CWalkingHud*>(initialHud)->showMinisave(false);
    static_cast<CDrivingHud*>(drivingHud)->showMinisave(false);
}

void CHudManager::showMinisave()
{
    static_cast<CWalkingHud*>(initialHud)->showMinisave(true);
    static_cast<CDrivingHud*>(drivingHud)->showMinisave(true);
}

bool CHudManager::isNearShop() const
{
    if (activeHud->isWalkingHud())
        return static_cast<const CWalkingHud*>(activeHud)->isNearShop();
    return false;
}

void CHudManager::notNearShop()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud*>(activeHud)->notNearShop();
}

void CHudManager::nearShop()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud*>(activeHud)->nearShop();
}

void CHudManager::notNearCover()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud*>(activeHud)->notNearCover();
}

void CHudManager::nearCover()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud*>(activeHud)->nearCover();
}

void CHudManager::notNearCar()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud*>(activeHud)->notNearCar();
}

void CHudManager::nearCar()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud*>(activeHud)->nearCar();
}

// Miami tolerates a missing active HUD here and then always shows the
// walking HUD.
void CHudManager::walking()
{
    bool wasVisible = true;
    if (activeHud) {
        wasVisible = activeHud->isVisible();
        activeHud->hide();
    }
    activeHud = initialHud;
    analogStick->switchMode(AnalogStick::Mode2);
    if (wasVisible)
        activeHud->show();
}

void CHudManager::flying()
{
    const bool wasVisible = activeHud->isVisible();
    activeHud->hide();
    activeHud = flyingHud;
    analogStick->switchMode(AnalogStick::Mode2);
    if (wasVisible)
        activeHud->show();
}

void CHudManager::driving()
{
    const bool wasVisible = activeHud->isVisible();
    activeHud->hide();
    activeHud = drivingHud;
    analogStick->switchMode(AnalogStick::Mode0);
    if (wasVisible)
        activeHud->show();
}

// Miami's destructor only releases the element vector's buffer; the HUD
// objects are destroyed in free().
CHudManager::~CHudManager()
{
}

void CHudManager::displayOnMinimap(LevelObject* object, bool display, bool flag)
{
    CHudManager* hud = s_hudManager;
    object->flags &= ~0x20;
    if (hud->minimap)
        hud->minimap->deregisterForMapTracking(object);
    if (display && !(object->flags & 0x20)) {
        if (hud->minimap)
            hud->minimap->registerForMapTracking(object, flag);
        object->flags |= 0x20;
    }
}

// The constructor allocates the five HUD modes through the game allocator
// with the retail source location.
CHudManager::CHudManager()
    : activeHud(0),
      initialHud(new (HUD_MANAGER_SOURCE, 61, 1) CWalkingHud(this)),
      drivingHud(new (HUD_MANAGER_SOURCE, 62, 1) CDrivingHud(this)),
      flyingHud(new (HUD_MANAGER_SOURCE, 63, 1) CFlyingHud(this)),
      sniperHud(new (HUD_MANAGER_SOURCE, 64, 1) CSniperHud(this)),
      cameraHud(new (HUD_MANAGER_SOURCE, 65, 1) CCameraHud(this)),
      elementsLow(0x800000), elementsHigh(0xc004),
      defaultReceiver(0), sprintHiddenTime(0), locked(false)
{
}

// Returns the function-local static manager, constructed on first use.
CHudManager* CHudManager::setup()
{
    static CHudManager hudman;
    return &hudman;
}

CHudManager* CHudManager::s_hudManager = setup();

// Unregisters the manager and deletes every owned HUD component and HUD
// screen, clearing each pointer. The five HUD modes have non-virtual
// destructors.
void CHudManager::free()
{
    unregDrawableComponents();
    unregUpdatableComponents();
    delete coverButton;
    coverButton = 0;
    delete component112;
    component112 = 0;
    delete screen;
    screen = 0;
    delete sprite;
    sprite = 0;
    delete analogStick;
    analogStick = 0;
    delete wheel;
    wheel = 0;
    delete component84;
    component84 = 0;
    delete component88;
    component88 = 0;
    delete component92;
    component92 = 0;
    delete component96;
    component96 = 0;
    delete component100;
    component100 = 0;
    delete component104;
    component104 = 0;
    delete enterVehicleButton;
    enterVehicleButton = 0;
    delete enterShopButton;
    enterShopButton = 0;
    delete component80;
    component80 = 0;
    delete retroOverlay;
    retroOverlay = 0;
    delete minimap;
    minimap = 0;
    delete healthBar;
    healthBar = 0;
    delete armorBar;
    armorBar = 0;
    delete carBar;
    carBar = 0;
    delete throwBar;
    throwBar = 0;
    delete spyGauge;
    spyGauge = 0;
    delete cashIcon;
    cashIcon = 0;
    delete cash;
    cash = 0;
    delete weaponSelector;
    weaponSelector = 0;
    delete snipingScope;
    snipingScope = 0;
    delete component132;
    component132 = 0;
    delete component136;
    component136 = 0;
    delete component140;
    component140 = 0;
    delete component124;
    component124 = 0;
    delete static_cast<CDrivingHud*>(drivingHud);
    drivingHud = 0;
    delete static_cast<CFlyingHud*>(flyingHud);
    flyingHud = 0;
    delete static_cast<CWalkingHud*>(initialHud);
    initialHud = 0;
    delete static_cast<CSniperHud*>(sniperHud);
    sniperHud = 0;
    delete static_cast<CCameraHud*>(cameraHud);
    cameraHud = 0;
    delete component188;
    component188 = 0;
    delete component192;
    component192 = 0;
    delete component196;
    component196 = 0;
    delete component204;
    component204 = 0;
    delete component200;
    component200 = 0;
    delete component48;
    component48 = 0;
    delete component52;
    component52 = 0;
    delete component56;
    component56 = 0;
    delete component60;
    component60 = 0;
    delete component64;
    component64 = 0;
    delete component68;
    component68 = 0;
    delete component120;
    component120 = 0;
    delete component116;
    component116 = 0;
    delete radioButton;
    radioButton = 0;
}

// Creates the sprite sheet and every HUD component, then lists the elements that take part in
// touch handling and drawing.
void CHudManager::load()
{
    sprite = new (HUD_MANAGER_SOURCE, 115, 1) ASprite("./huds.bsprite");
    sprite->MakeImage(0, 0);
    sprite->flag33 = false;
    sprite->CreateRenderer(sprite->texture);
    analogStick = new (HUD_MANAGER_SOURCE, 121, 1) AnalogStick(sprite, 0, 1);
    wheel = new (HUD_MANAGER_SOURCE, 122, 1) Wheel(sprite, 123);
    component48 = new (HUD_MANAGER_SOURCE, 125, 1)
        VirtualButton(sprite, 113, static_cast<EvVButton::ButtonType::Type>(2), true);
    component52 = new (HUD_MANAGER_SOURCE, 126, 1)
        VirtualButton(sprite, 112, static_cast<EvVButton::ButtonType::Type>(0), true);
    component56 = new (HUD_MANAGER_SOURCE, 127, 1)
        VirtualButton(sprite, 114, static_cast<EvVButton::ButtonType::Type>(4), true);
    component60 = new (HUD_MANAGER_SOURCE, 128, 1)
        VirtualButton(sprite, 115, static_cast<EvVButton::ButtonType::Type>(5), true);
    component64 = new (HUD_MANAGER_SOURCE, 129, 1)
        VirtualButton(sprite, 182, static_cast<EvVButton::ButtonType::Type>(4), true);
    component68 = new (HUD_MANAGER_SOURCE, 130, 1)
        VirtualButton(sprite, 183, static_cast<EvVButton::ButtonType::Type>(5), true);
    component84 = new (HUD_MANAGER_SOURCE, 132, 1)
        SlideControl(sprite, 108, 109, static_cast<SlideControl::SlideControlMode>(1));
    component88 = new (HUD_MANAGER_SOURCE, 133, 1)
        SlideControl(sprite, 110, 111, static_cast<SlideControl::SlideControlMode>(0));
    component92 = new (HUD_MANAGER_SOURCE, 135, 1)
        VirtualButton(sprite, 106, static_cast<EvVButton::ButtonType::Type>(2), true);
    component96 = new (HUD_MANAGER_SOURCE, 136, 1)
        VirtualButton(sprite, 107, static_cast<EvVButton::ButtonType::Type>(0), true);
    component100 = new (HUD_MANAGER_SOURCE, 137, 1)
        VirtualButton(sprite, 181, static_cast<EvVButton::ButtonType::Type>(2), true);
    component104 = new (HUD_MANAGER_SOURCE, 138, 1)
        VirtualButton(sprite, 180, static_cast<EvVButton::ButtonType::Type>(0), true);
    coverButton = new (HUD_MANAGER_SOURCE, 140, 1)
        VirtualButton(sprite, 185, static_cast<EvVButton::ButtonType::Type>(14), true);
    component112 = new (HUD_MANAGER_SOURCE, 141, 1)
        VirtualButton(sprite, 204, static_cast<EvVButton::ButtonType::Type>(15), true);
    enterShopButton = new (HUD_MANAGER_SOURCE, 143, 1)
        VirtualButton(sprite, 119, static_cast<EvVButton::ButtonType::Type>(3), true);
    enterVehicleButton = new (HUD_MANAGER_SOURCE, 145, 1)
        VirtualButton(sprite, 2, static_cast<EvVButton::ButtonType::Type>(2), true);
    component80 = new (HUD_MANAGER_SOURCE, 146, 1)
        VirtualButton(sprite, 3, static_cast<EvVButton::ButtonType::Type>(0), true);
    radioButton = new (HUD_MANAGER_SOURCE, 150, 1)
        AnimatedButton(sprite, 42, static_cast<EvVButton::ButtonType::Type>(13), false);
    retroOverlay = new (HUD_MANAGER_SOURCE, 152, 1) RetroEffect();
    minimap = new (HUD_MANAGER_SOURCE, 154, 1) MiniMap(sprite, 5, 6, 7, 25);
    healthBar = new (HUD_MANAGER_SOURCE, 159, 1) HealthBar(sprite, 26, 27, 28);
    armorBar = new (HUD_MANAGER_SOURCE, 163, 1) ArmorBar(sprite, 29, 30, 31);
    carBar = new (HUD_MANAGER_SOURCE, 167, 1) CarBar(sprite, 120, 121, 122);
    throwBar = new (HUD_MANAGER_SOURCE, 171, 1) ThrowBar(sprite, 202, 203, -1);
    spyGauge = new (HUD_MANAGER_SOURCE, 176, 1) SpyGauge(sprite, 148, 149, 151, 117, 184);
    cashIcon = new (HUD_MANAGER_SOURCE, 182, 1) Cash(sprite, 17, 97, 5000, 500, 0);
    cash = new (HUD_MANAGER_SOURCE, 184, 1) Cash(sprite, 4, 115, 3000, 500, 0);
    component188 = new (HUD_MANAGER_SOURCE, 187, 1) WantedMeter(sprite, 1);
    component116 = new (HUD_MANAGER_SOURCE, 189, 1) ToggleButton(sprite, 153, 155);
    component120 = new (HUD_MANAGER_SOURCE, 190, 1) Radio(sprite, 152, 26, 32, 37, 154, 31);
    weaponSelector = new (HUD_MANAGER_SOURCE, 193, 1) WeaponSelector(sprite, 0);
    component192 = new (HUD_MANAGER_SOURCE, 195, 1) HitWarning(sprite, 124);
    snipingScope = new (HUD_MANAGER_SOURCE, 197, 1) HudElement(sprite, 138, false);
    component136 = new (HUD_MANAGER_SOURCE, 198, 1)
        VirtualButton(sprite, 141, static_cast<EvVButton::ButtonType::Type>(12), true);
    component140 = new (HUD_MANAGER_SOURCE, 199, 1)
        VirtualButton(sprite, 140, static_cast<EvVButton::ButtonType::Type>(0), true);
    component132 = new (HUD_MANAGER_SOURCE, 200, 1) Background(sprite, 139);
    component196 = new (HUD_MANAGER_SOURCE, 202, 1)
        Message(sprite, static_cast<MenuManager::eText>(9), 12, 14);
    component204 = new (HUD_MANAGER_SOURCE, 203, 1)
        MissionObjective(sprite, static_cast<MenuManager::eText>(10), 60, 61);
    component200 = new (HUD_MANAGER_SOURCE, 204, 1)
        Message(sprite, static_cast<MenuManager::eText>(11), -2, -3);
    component124 = new (HUD_MANAGER_SOURCE, 206, 1)
        AnimatedButton(sprite, 54, static_cast<EvVButton::ButtonType::Type>(16), false);
    screen = new (HUD_MANAGER_SOURCE, 208, 1) HudScreen();

    resetElements.push_back(minimap);
    resetElements.push_back(retroOverlay);
    resetElements.push_back(snipingScope);
    resetElements.push_back(component132);
    resetElements.push_back(analogStick);
    resetElements.push_back(wheel);
    resetElements.push_back(component48);
    resetElements.push_back(component52);
    resetElements.push_back(component56);
    resetElements.push_back(component60);
    resetElements.push_back(component64);
    resetElements.push_back(component68);
    resetElements.push_back(component84);
    resetElements.push_back(component88);
    resetElements.push_back(component92);
    resetElements.push_back(component96);
    resetElements.push_back(component100);
    resetElements.push_back(component104);
    resetElements.push_back(coverButton);
    resetElements.push_back(component112);
    resetElements.push_back(enterVehicleButton);
    resetElements.push_back(enterShopButton);
    resetElements.push_back(component80);
    resetElements.push_back(weaponSelector);
    resetElements.push_back(component116);
    resetElements.push_back(component120);
    resetElements.push_back(component136);
    resetElements.push_back(component140);
    resetElements.push_back(radioButton);
    resetElements.push_back(component124);
    resetElements.push_back(cash);
    activeHud = initialHud;
}
