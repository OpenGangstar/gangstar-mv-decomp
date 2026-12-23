// CWalkingHud.cpp: one source for the retail translation unit CWalkingHud.cpp
// (STT_FILE #3000), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the
// former units CWalkingHud{,Show,Hide,Near,ShowSpyGauge,Visibility}.cpp and
// WalkingHudNearCover.cpp, plus the CWalkingHud parts of HudModeStructors.cpp,
// HudVisibilityToggles.cpp and HudVisibilityQueries.cpp, on one class view. Functions
// appear in retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CWalkingHud.cpp, CWalkingHud.h and IHud.h; Miami fields and calls are
// reconstructed from retail assembly. MIT notice retained in
// src/game/world/WCH-LICENSE.txt.
//
// IHud's query virtuals are WEAK in retail, with their copies and _ZTV4IHud in
// CCameraHud.cpp. They are declared out of line here (as in CFlyingHud.cpp), so IHud
// gets a key function that is not defined in this unit and neither _ZTV4IHud nor the
// query copies are emitted. CWalkingHud's key function is show, so _ZTV11CWalkingHud is emitted here (an
// uncredited extra); its slots, read from retail, are show, hide, IHud::isVisible,
// CWalkingHud::isWalkingHud, IHud::isDrivingHud and IHud::isFlyingHud. Miami widens
// the element mask (+8) to 64 bits and keeps the manager at +16.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

struct HudTouchRegion;

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
};

class VirtualButton : public HudElement {
public:
    void setFrame(int frame);
};

// Partial Miami CHudManager layout: only the element pointers used here.
class CHudManager {
public:
    unsigned char unobserved0[40];
    HudElement* component40;
    unsigned char unobserved44[28];
    HudElement* enterCarButton;         // 72
    HudElement* enterShopButton;        // 76
    HudElement* component80;
    unsigned char unobserved84[24];
    VirtualButton* coverButton;         // 108
    HudElement* sprint;                 // 112
    unsigned char unobserved116[8];
    HudElement* minisave;               // 124
    unsigned char unobserved128[28];
    HudElement* component156;
    HudElement* component160;
    HudElement* component164;
    HudElement* component168;
    HudElement* component172;
    HudElement* spyGauge;               // 176
    HudElement* component180;
    unsigned char unobserved184[4];
    HudElement* component188;
    HudElement* component192;
    unsigned char unobserved196[12];
    HudElement* component208;
};

class PlayerPrimary {
public:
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
    virtual void unknownPlayerSlot17();
    virtual void unknownPlayerSlot18();
    virtual void unknownPlayerSlot19();
    virtual void unknownPlayerSlot20();
    virtual void unknownPlayerSlot21();
    virtual void unknownPlayerSlot22();
    virtual void unknownPlayerSlot23();
    virtual void unknownPlayerSlot24();
    virtual void unknownPlayerSlot25();
    virtual void unknownPlayerSlot26();
    virtual void unknownPlayerSlot27();
    virtual void unknownPlayerSlot28();
    virtual void unknownPlayerSlot29();
    virtual void unknownPlayerSlot30();
    virtual void unknownPlayerSlot31();
    virtual void unknownPlayerSlot32();
    virtual void unknownPlayerSlot33();
    virtual bool isInCover();  // slot 34 (+136)
};

class Player : public PlayerPrimary {
public:
    static Player* s_player;
};

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;
    virtual bool isWalkingHud() const;
    virtual bool isDrivingHud() const;
    virtual bool isFlyingHud() const;

protected:
    explicit IHud(CHudManager* hudManager) : visible(false), manager(hudManager) {}

    bool visible;                       // +4
    unsigned long long visibilityBits;  // +8
    CHudManager* manager;               // +16
};

class CWalkingHud : public IHud {
public:
    explicit CWalkingHud(CHudManager* manager);
    ~CWalkingHud();
    virtual void show();
    virtual void hide();
    virtual bool isWalkingHud() const { return true; }

    void nearCar();
    void notNearCar();
    void nearCover();
    void notNearCover();
    void nearShop();
    bool isNearShop() const;
    void notNearShop();
    void showMinisave(bool show);
    void showSpyGauge(bool show);
    void showCash(bool show);
    void showSprint(bool show);
};

CWalkingHud::CWalkingHud(CHudManager* hudManager) : IHud(hudManager)
{
    visibilityBits = 0x230003dc1ULL;
}

CWalkingHud::~CWalkingHud() {}

void CWalkingHud::show()
{
    manager->component40->reset();
    visible = true;
    if (visibilityBits & (1ULL << 0))
        manager->component40->show();
    if (visibilityBits & (1ULL << 5))
        manager->enterCarButton->show();
    if (visibilityBits & (1ULL << 9))
        manager->coverButton->show();
    if (visibilityBits & (1ULL << 34))
        manager->sprint->show();
    if (visibilityBits & (1ULL << 26))
        manager->enterShopButton->show();
    if (visibilityBits & (1ULL << 6))
        manager->component80->show();
    if (visibilityBits & (1ULL << 7))
        manager->component156->show();
    if (visibilityBits & (1ULL << 10))
        manager->component160->show();
    if (visibilityBits & (1ULL << 29))
        manager->component164->show();
    if (visibilityBits & (1ULL << 27))
        manager->component168->show();
    if (visibilityBits & (1ULL << 33))
        manager->component172->show();
    if (visibilityBits & (1ULL << 13))
        manager->component180->show();
    if (visibilityBits & (1ULL << 12))
        manager->component188->show();
    if (visibilityBits & (1ULL << 8))
        manager->component208->show();
    if (visibilityBits & (1ULL << 25))
        manager->spyGauge->show();
    if (visibilityBits & (1ULL << 28))
        manager->component192->show();
    if (visibilityBits & (1ULL << 32))
        manager->minisave->show();
}

void CWalkingHud::hide()
{
    visible = false;
    manager->component40->hide();
    manager->enterCarButton->hide();
    manager->coverButton->hide();
    manager->sprint->hide();
    manager->enterShopButton->hide();
    manager->component80->hide();
    manager->component156->hide();
    manager->component160->hide();
    manager->component164->hide();
    manager->component168->hide();
    manager->component172->hide();
    manager->component180->hide();
    manager->component188->hide();
    manager->component208->hide();
    manager->spyGauge->hide();
    manager->component192->hide();
    manager->minisave->hide();
}

void CWalkingHud::nearCar()
{
    if (isVisible())
        manager->enterCarButton->show();
    visibilityBits |= 0x20ULL;
}

void CWalkingHud::notNearCar()
{
    manager->enterCarButton->hide();
    visibilityBits &= ~0x20ULL;
}

void CWalkingHud::notNearCover()
{
    manager->coverButton->hide();
    visibilityBits &= ~0x200ULL;
}

void CWalkingHud::nearShop()
{
    if (isVisible())
        manager->enterShopButton->show();
    visibilityBits |= 0x04000000ULL;
}

bool CWalkingHud::isNearShop() const
{
    return manager->enterShopButton->isVisible();
}

void CWalkingHud::notNearShop()
{
    manager->enterShopButton->hide();
    visibilityBits &= ~0x04000000ULL;
}

void CWalkingHud::showMinisave(bool show)
{
    if (show) {
        if (isVisible())
            manager->minisave->show();
        visibilityBits |= 1ULL << 32;
    } else {
        manager->minisave->hide();
        visibilityBits &= ~(1ULL << 32);
    }
}

void CWalkingHud::showSpyGauge(bool show)
{
    if (show) {
        manager->spyGauge->show();
        visibilityBits |= 0x02000000ULL;
    } else {
        manager->spyGauge->hide();
        visibilityBits &= ~0x02000000ULL;
    }
}

void CWalkingHud::showCash(bool show)
{
    if (show)
        visibilityBits |= 1ULL << 13;
    else
        visibilityBits &= ~(1ULL << 13);
}

void CWalkingHud::showSprint(bool show)
{
    if (show) {
        if (isVisible())
            manager->sprint->show();
        visibilityBits |= 1ULL << 34;
    } else {
        manager->sprint->hide();
        visibilityBits &= ~(1ULL << 34);
    }
}

// Swaps the cover button frame (186 when the player can take cover, 185 otherwise),
// shows it while the HUD is visible and always marks the cover state.
void CWalkingHud::nearCover()
{
    if (isVisible()) {
        if (Player::s_player->isInCover())
            manager->coverButton->setFrame(186);
        else
            manager->coverButton->setFrame(185);
        manager->coverButton->show();
    }
    visibilityBits |= 0x200ULL;
}
