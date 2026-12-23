// CHudManager.cpp (retail translation unit, file symbol index 2886).
// Merged from the per-function fragments. Several of them were adapted from
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CHudManager.cpp; see src/game/world/WCH-LICENSE.txt.
// Only consumed virtual slots and observed Miami manager offsets are declared.
// CHudManager::blink stays in its bespoke-profile unit (hud-manager-blink).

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
namespace video {
// Byte-aligned colour; assignments are copied with memcpy.
struct SColor {
    unsigned char component[4];
};
} // namespace video
} // namespace glitch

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
// isVisible +20, isBlinking +24, getTouchRegion +28, reset +32,
// processTouch +40, processTouchRelease +44, isUsed +48.
class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void unobservedSlot36();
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
    unsigned char unobserved88[4];
    float value92;   // +92, retro overlay intensity
};

class RetroOverlay : public HudElement {
public:
    glitch::video::SColor colorA; // +96
    glitch::video::SColor colorB; // +100
    glitch::video::SColor colorC; // +104
};

class Gauge : public HudElement {
public:
    void triggerFlash(int period, int duration);

    unsigned char unobserved96[25];
    bool flashRequested; // +121, read by Gauge::update
};

class SpyGauge : public HudElement {
public:
    void useSpyBG();
    void useDriveBadBG();
    void useDriveWellBG();
};

class Cash : public HudElement {
public:
    void setColor(int color);
    void addCash(int amount);
};

class MiniMap : public HudElement {
public:
    void cleanCarForMapTracking();
    void deregisterAllForMapTracking();
    void deregisterForMapTracking(LevelObject* object);
    void registerForMapTracking(LevelObject* object, bool flag);

    unsigned char unobserved96[4];
    void* followedObject; // +100
};

class AnalogStick : public HudElement {
public:
    enum Mode { Mode0 = 0, Mode1 = 1, Mode2 = 2 };
    void switchMode(Mode mode);
};

class AnimatedButton : public HudElement {
public:
    void setAnim(int anim);
};

class WeaponSelector : public HudElement {
public:
    void setWeapon(Weapon* weapon);
};

class RadioToggle : public HudElement {
public:
    bool toggled; // +96
};

class Radio : public HudElement {
public:
    unsigned char unobserved96[20];
    unsigned int radioFlags; // +116
};

class HudScreen {
public:
    virtual ~HudScreen();

    unsigned char unobserved4[84];
    bool active; // +88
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

// Element vector at +212..+220: the destructor releases its buffer through
// the game allocator. Its inline size() gives the retail index-first compare.
struct HudElementVector {
    HudElementVector() : first(0), last(0) {}
    ~HudElementVector()
    {
        if (first)
            CustomFree(first, 0);
    }
    unsigned int size() const { return last - first; }
    HudElement* operator[](unsigned int index) const { return first[index]; }

    HudElement** first; // +0
    HudElement** last;  // +4
};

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

private:
    IHud* activeHud;                   // +4
    IHud* initialHud;                  // +8, walking HUD
    IHud* drivingHud;                  // +12
    IHud* flyingHud;                   // +16
    IHud* sniperHud;                   // +20
    IHud* cameraHud;                   // +24
    unsigned int elementsLow;          // +28
    unsigned int elementsHigh;         // +32
    HudElement* component36;           // +36
    AnalogStick* analogStick;          // +40
    HudElement* component44;           // +44
    HudElement* component48;           // +48
    HudElement* component52;           // +52
    HudElement* component56;           // +56
    HudElement* component60;           // +60
    HudElement* component64;           // +64
    HudElement* component68;           // +68
    HudElement* enterVehicleButton;    // +72
    HudElement* enterShopButton;       // +76
    HudElement* component80;           // +80
    HudElement* component84;           // +84
    HudElement* component88;           // +88
    HudElement* component92;           // +92
    HudElement* component96;           // +96
    HudElement* component100;          // +100
    HudElement* component104;          // +104
    HudElement* coverButton;           // +108
    HudElement* component112;          // +112
    RadioToggle* component116;         // +116
    Radio* component120;               // +120
    HudElement* component124;          // +124
    HudElement* snipingScope;          // +128
    HudElement* component132;          // +132
    HudElement* component136;          // +136
    HudElement* component140;          // +140
    HudScreen* screen;                 // +144
    AnimatedButton* radioButton;       // +148
    RetroOverlay* retroOverlay;        // +152
    MiniMap* minimap;                  // +156
    Gauge* healthBar;                  // +160
    Gauge* armorBar;                   // +164
    Gauge* carBar;                     // +168
    Gauge* throwBar;                   // +172
    SpyGauge* spyGauge;                // +176
    HudElement* cashIcon;              // +180
    Cash* cash;                        // +184
    HudElement* component188;          // +188
    HudElement* component192;          // +192
    HudElement* component196;          // +196
    HudElement* component200;          // +200
    HudElement* component204;          // +204
    WeaponSelector* weaponSelector;    // +208
    HudElementVector resetElements;    // +212
    int unknown220;                    // +220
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
    RetroOverlay* overlay = retroOverlay;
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
    retroOverlay->value92 = intensity;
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
      unknown220(0), defaultReceiver(0), sprintHiddenTime(0), locked(false)
{
}

// Returns the function-local static manager, constructed on first use.
CHudManager* CHudManager::setup()
{
    static CHudManager hudman;
    return &hudman;
}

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
    delete component36;
    component36 = 0;
    delete analogStick;
    analogStick = 0;
    delete component44;
    component44 = 0;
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
