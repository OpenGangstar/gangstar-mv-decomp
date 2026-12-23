// The Radio.cpp translation unit (file symbol 3540, Game/HUD/Elements/Radio.cpp),
// reconstructed from Miami retail assembly. draw2d, show and processTouch are
// adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/Radio.cpp:14; see src/game/world/WCH-LICENSE.txt. Miami field
// offsets are 28 bytes past WCH's (SwipeButton grew).
//
// Merged from radio-lifetime and radio-members. The destructor is inline, so
// retail keeps WEAK COMDAT copies of D1 and D0 (and their thunks) and no D2.
// show is the key function, so _ZTV5Radio is emitted here. The HUD element has
// three polymorphic bases (+0 update, +4 draw, +8 touch); the slot names follow
// the retail vtable.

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

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

// The source path is a plain literal, as in WCH; it lands in the pooled
// .rodata.str1.4 at its retail address in CarBar.cpp's .rodata.
#define RADIO_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\Elements\\Radio.cpp"

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    void SetAnim(int animation);
    void Draw();

    unsigned char unknown00[40];
    ASprite* sprite;  // +40
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void lastRadioStation();
    void nextRadioStation();

    unsigned char unobserved0[556];
    int radioStation;    // +556
    unsigned int flags;  // +560: 32 custom playlist
};

struct HudRect;

class HudUpdatable {
public:
    virtual ~HudUpdatable();
    virtual void update(double elapsed) = 0;
};

class HudDrawable {
public:
    virtual ~HudDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class HudTouchable {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public HudUpdatable, public HudDrawable, public HudTouchable {
public:
    virtual ~HudElement();
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudRect* getTouchRegion();
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

protected:
    unsigned int flags;  // +12: 1 visible
    unsigned char unobserved16[28];
    ASprite* sprite;     // +44
};

class SwipeButton : public HudElement {
public:
    SwipeButton(ASprite* sprite, int frame);
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual void draw2d() const;

protected:
    unsigned char unobserved48[40];
    int swipeDirection;  // +88
};

class Radio : public SwipeButton {
public:
    Radio(ASprite* sprite, int frame, int stationAnimation, int unknown100, int unknown104,
          int disabledFrame, int mutedAnimation);
    virtual ~Radio() { delete animation; }
    virtual void show();
    virtual void processTouch(long touch);
    virtual void draw2d() const;

private:
    AnimObject* animation;    // +92
    int stationAnimation;     // +96
    int unknown100;
    int unknown104;
    int disabledFrame;        // +108
    int mutedAnimation;       // +112
    unsigned int radioFlags;  // +116
};

void Radio::draw2d() const
{
    if (flags & 1) {
        if (radioFlags & 1) {
            sprite->PaintFrame(disabledFrame, 0, 0, 0);
        } else {
            SwipeButton::draw2d();
            animation->Draw();
        }
    }
}

void Radio::show()
{
    flags |= 1;
    if (!(SoundManager::getInstance()->flags & 0x20))
        animation->SetAnim(stationAnimation + SoundManager::getInstance()->radioStation);
    else
        animation->SetAnim(mutedAnimation);
}

void Radio::processTouch(long touch)
{
    if (!(flags & 1) || (radioFlags & 1))
        return;
    SwipeButton::processTouch(touch);
    if (swipeDirection == 1)
        SoundManager::getInstance()->lastRadioStation();
    else if (swipeDirection == 2)
        SoundManager::getInstance()->nextRadioStation();
    if (!(SoundManager::getInstance()->flags & 0x20))
        animation->SetAnim(stationAnimation + SoundManager::getInstance()->radioStation);
}

Radio::Radio(ASprite* sprite, int frame, int stationAnimation, int unknown100, int unknown104,
             int disabledFrame, int mutedAnimation)
    : SwipeButton(sprite, frame), animation(new (RADIO_FILE, 20, 1) AnimObject),
      stationAnimation(stationAnimation), unknown100(unknown100), unknown104(unknown104),
      disabledFrame(disabledFrame), mutedAnimation(mutedAnimation), radioFlags(0)
{
    animation->sprite = sprite;
}
