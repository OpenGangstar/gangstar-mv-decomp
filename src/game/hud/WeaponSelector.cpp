// WeaponSelector.cpp: Miami translation unit (retail file symbol index 3880).
// Reconstructed from Miami retail assembly.
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.h. See src/game/world/WCH-LICENSE.txt.
// Miami chain: HudElement (88 B) <- VirtualButton (+88) <- AnimatedButton
// (animation at +92) <- WeaponSelector (animation at +100). The button
// destructors are inline; AnimatedButton's is emitted out of line here.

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

extern "C" int sprintf(char* buffer, const char* format, ...);

struct SpriteBounds {
    int left, right, top, bottom;
};

class ASprite {
public:
    const SpriteBounds& GetFrameBoundingRect(int frame) const;
    void PaintFrame(int frame, int x, int y, int flags) const;
    int GetFrameWidth(int frame) const { return GetFrameBoundingRect(frame).right - GetFrameBoundingRect(frame).left; }
};

class WeaponInfos;

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    void SetAnim(int animation);
    void Draw();
private:
    unsigned char unknown0[40];
public:
    ASprite* sprite;  // +40
};

class Weapon {
public:
    int getWeaponType() const;
    int getAmmoType() const;
    int getClip() const;
};

class WeaponManager {
public:
    static WeaponManager* s_weaponManager;
    int getAmmo(int ammoType, WeaponInfos& infos);
};

class IEvent {
public:
    explicit IEvent(int id) : eventID(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

private:
    int eventID;
};

class EvVirtualButton : public IEvent {
public:
    EvVirtualButton(int action, int button) : IEvent(13), m_action(action), m_button(button) {}
    virtual void keyFunction();

private:
    int m_action;  // +8
    int m_button;  // +12
};

class EventManager {
public:
    static EventManager* s_eventManager;
    void raise(const IEvent& event);
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    virtual void unknownTouchScreenSlot0();
    virtual void unknownTouchScreenSlot1();
    virtual void unknownTouchScreenSlot2();
    virtual void unknownTouchScreenSlot3();
    virtual void unknownTouchScreenSlot4();
    virtual void unknownTouchScreenSlot5();
    virtual void unknownTouchScreenSlot6();
    virtual void unknownTouchScreenSlot7();
    virtual void unknownTouchScreenSlot8();
    virtual void unknownTouchScreenSlot9();
    virtual void unknownTouchScreenSlot10();
    virtual void unknownTouchScreenSlot11();
    virtual void unknownTouchScreenSlot12();
    virtual void unknownTouchScreenSlot13();
    virtual void unknownTouchScreenSlot14();
    virtual void unknownTouchScreenSlot15();
    virtual void unknownTouchScreenSlot16();
    virtual void unknownTouchScreenSlot17();
    virtual void unknownTouchScreenSlot18();
    virtual void unknownTouchScreenSlot19();
    virtual int getSwipeDirection(long id);  // slot 20 (+80)
};

class Player {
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
    virtual void unknownPlayerSlot34();
    virtual void unknownPlayerSlot35();
    virtual WeaponInfos& getWeaponInfos();  // slot 36 (+144)
    static Player* s_player;
    bool showWeaponSelector();
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

void* CustomAlloc(unsigned int size, const char* file, int line, int flags);

inline void* operator new(unsigned int size, const char* file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

#define WEAPON_SELECTOR_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\Elements\\WeaponSelector.cpp"

namespace EvVButton {
namespace ButtonType {
enum Type { Type0 };
}
}

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable() {}
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class ITouchable {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

// irr::core::vector2d<f32> / rect<f32> shapes for the touch region.
struct vector2df {
    vector2df(float x, float y) : X(x), Y(y) {}
    vector2df(const vector2df& other) : X(other.X), Y(other.Y) {}
    vector2df& operator=(const vector2df& other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }
    float X;
    float Y;
};

struct HudTouchRegion {
    HudTouchRegion(float x, float y, float x2, float y2) : UpperLeftCorner(x, y), LowerRightCorner(x2, y2) {}
    vector2df UpperLeftCorner;
    vector2df LowerRightCorner;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion() const;
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;
    void setAlpha() const;
    void resetAlpha() const;

protected:
    unsigned int flags;          // +12
    HudTouchRegion touchRegion;  // +16
    float unknown32;
    float unknown36;
    bool wasInRegionLastFrame;   // +40
    ASprite* sprite;             // +44
    int frame;                   // +48
    int unknown52;
    int unknown56;
    int unknown60;
    int touchTime;               // +64
    unsigned char unobserved68[16];
    int alpha;                   // +84
};

class VirtualButton : public HudElement {
public:
    virtual void update(double elapsed);
    virtual ~VirtualButton() {}
protected:
    int buttonType;  // +88; the raised button id
};

class AnimatedButton : public VirtualButton {
public:
    AnimatedButton(ASprite* sprite, int frame, EvVButton::ButtonType::Type type, bool hand);
    virtual void update(double elapsed);
    virtual ~AnimatedButton() __attribute__((noinline))
    {
        delete animation;
        animation = 0;
    }
protected:
    AnimObject* animation;  // +92
    Weapon* weapon;         // +96
};

// update is the key function (not matched), so the vtable stays external.
// The touchable (+8) and drawable (+4) overrides get the retail non-virtual
// thunks.
class WeaponSelector : public AnimatedButton {
public:
    WeaponSelector(ASprite* sprite, int frame);
    virtual void update(double elapsed);
    virtual ~WeaponSelector();
    virtual bool isVisible() const;
    virtual void processTouch(long id);
    virtual void processTouchRelease();
    virtual void draw2d() const;
    void drawNumber(int number, int& x, int y, int spacing) const;
    void drawAmmo() const;
    void setWeapon(Weapon* weapon);
private:
    AnimObject* selectorAnimation;  // +100
    int swipe;                      // +104
};

bool WeaponSelector::isVisible() const
{
    if (!(flags & 1))
        return false;
    if (!Player::s_player->showWeaponSelector())
        return false;
    return !ScriptManager::getInstance()->isInCinematic();
}

// The weapon selector raises virtual-button events (id 13) while it is
// visible: button 7/8 on release (8 after a swipe), and its own button id
// on touch with action 0 (first touch) or 1 (held). flags: 1 = visible,
// 2 = touched.
void WeaponSelector::processTouchRelease()
{
    if ((flags & 1) && (flags & 2)) {
        if (swipe == 2)
            EventManager::s_eventManager->raise(EvVirtualButton(2, 8));
        else
            EventManager::s_eventManager->raise(EvVirtualButton(2, 7));
    }
    if (flags & 1) {
        flags &= ~2;
        touchTime = 0;
        alpha = 255;
    }
}

void WeaponSelector::processTouch(long id)
{
    if (!(flags & 1))
        return;
    if (flags & 2) {
        int direction = TouchScreenBase::s_touchScreenBase->getSwipeDirection(id);
        if (direction)
            swipe = direction;
        EventManager::s_eventManager->raise(EvVirtualButton(1, buttonType));
    } else {
        EventManager::s_eventManager->raise(EvVirtualButton(0, buttonType));
        swipe = 0;
    }
    if (flags & 1)
        flags |= 2;
}

// Picks the selector icon animation from the weapon type.
void WeaponSelector::setWeapon(Weapon* newWeapon)
{
    weapon = newWeapon;
    if (!newWeapon)
        return;
    switch (newWeapon->getWeaponType()) {
    case 15: selectorAnimation->SetAnim(24); break;
    case 1: selectorAnimation->SetAnim(15); break;
    case 2: selectorAnimation->SetAnim(55); break;
    case 3: selectorAnimation->SetAnim(16); break;
    case 4: selectorAnimation->SetAnim(59); break;
    case 5: selectorAnimation->SetAnim(23); break;
    case 6: selectorAnimation->SetAnim(21); break;
    case 7: selectorAnimation->SetAnim(17); break;
    case 8: selectorAnimation->SetAnim(22); break;
    case 9: selectorAnimation->SetAnim(18); break;
    case 10: selectorAnimation->SetAnim(56); break;
    case 11: selectorAnimation->SetAnim(19); break;
    case 12: selectorAnimation->SetAnim(57); break;
    case 13: selectorAnimation->SetAnim(58); break;
    case 14: selectorAnimation->SetAnim(20); break;
    }
}

WeaponSelector::WeaponSelector(ASprite* sprite, int frame)
    : AnimatedButton(sprite, frame, static_cast<EvVButton::ButtonType::Type>(6), true)
{
    weapon = 0;
    unknown56 = 2000;
    unknown60 = 1000;
    unknown52 = 100;
    selectorAnimation = new (WEAPON_SELECTOR_SOURCE, 24, 1) AnimObject();
    selectorAnimation->sprite = sprite;
    selectorAnimation->SetAnim(15);
    touchRegion = HudTouchRegion(touchRegion.UpperLeftCorner.X - 25.0f, touchRegion.UpperLeftCorner.Y - 20.0f,
                                 touchRegion.LowerRightCorner.X + 25.0f, touchRegion.LowerRightCorner.Y + 20.0f);
}

static const char numberFormat[] = "%i";    // 0x5b78f4

// Paints up to five digits from right to left; x moves to the left edge.
void WeaponSelector::drawNumber(int number, int& x, int y, int spacing) const
{
    signed char text[8];
    sprintf(reinterpret_cast<char*>(text), numberFormat, number);
    int last = -1;
    int i;
    for (i = 0; text[i] && i < 5; ++i)
        last = i;
    for (i = last; i >= 0; --i) {
        int frame = text[i] - 6;
        x -= sprite->GetFrameWidth(frame) + spacing;
        sprite->PaintFrame(frame, x, y, 0);
    }
}

// Reserve ammunition, the separator and the clip. Weapon type 10 shows one round less.
void WeaponSelector::drawAmmo() const
{
    if (!weapon)
        return;
    int ammoType = weapon->getAmmoType();
    if (ammoType >= 0 && ammoType != 9 && weapon->getWeaponType() != 4) {
        int ammo = WeaponManager::s_weaponManager->getAmmo(ammoType, Player::s_player->getWeaponInfos());
        int x = 457;
        int clip = weapon->getClip();
        drawNumber(ammo, x, 65, -2);
        x += 2 - sprite->GetFrameWidth(41);
        sprite->PaintFrame(41, x, 65, 0);
        if (weapon->getWeaponType() == 10 && clip > 0)
            drawNumber(clip - 1, x, 65, -2);
        else
            drawNumber(clip, x, 65, -2);
    }
}

WeaponSelector::~WeaponSelector()
{
    delete selectorAnimation;
    selectorAnimation = 0;
}

void WeaponSelector::draw2d() const
{
    if (isVisible() && Player::s_player->showWeaponSelector() && !ScriptManager::getInstance()->isInCinematic()) {
        setAlpha();
        animation->Draw();
        selectorAnimation->Draw();
        drawAmmo();
        resetAlpha();
    }
}
