// GSSplash.cpp: the splash-screen game state.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/app/GSSplash.cpp. WCH MIT notice retained in
// src/game/rendering/WCH-LICENSE.txt.
//
// ctor sets bNoScale, disables the viewport configuration and picks the
// splash sprite and sprite scale from the current viewport width. It records
// the timer and restarts the sound thread, then starts music 13. It shows
// KoreanRating for language 6 and hides the Korean splash widget twice.
// draw paints the splash background between the driver's scene calls. Once
// the splash may be skipped, every other half second it paints the
// "press to continue" frame for the current language; for Japanese (5) and
// Korean (6) it makes the rating widget visible.
// update repeats the ctor's setup on its first call, blinks texts 1 and 14
// unless gSkipSplash is set, and on a press anywhere in the current viewport
// plays sound 96, switches to GS3DStuff and sets gSkipRender to 4.
// dtor enables the viewport configuration, resets the sprite scale, clears
// text slots 15, 14 and 1, pops two menus, hides the Korean rating clip and
// the Korean splash widget (twice, as retail does) and clears bNoScale.
//
// StateBase's virtuals are declared but not defined here, so StateBase's
// vtable and inline slot functions stay in their own TU. update instantiates
// StateMachine.h's switchState<GS3DStuff>, which allocates the state through
// the tagged allocator (header line 87), constructs it and hands it to the
// state machine. Names
// describe observed use only. Unnamed vtable slots are placeholders.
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

#define VSLOT(n) virtual void slot##n();

namespace glitch {
namespace core {
template<class T> class vector3d;
template<class T> struct rect {
    rect(T x, T y, T x2, T y2) : left(x), top(y), right(x2), bottom(y2) {}
    T left, top, right, bottom;
};
}
}

void* CustomAlloc(unsigned int size, const char* source, int line, int category);

inline void* operator new(unsigned int size, const char* source, int line, int category)
{
    return CustomAlloc(size, source, line, category);
}

class StateBase;

class StateMachine {
public:
    template<class T> T* switchState();

    void _switchState(StateBase* state);
};

// A named array because retail keeps this string in another TU's .rodata.
static const char stateMachineHeader[] =
    "..\\..\\..\\project_vs2008/..\\sources/StateMachine/StateMachine.h";

template<class T> T* StateMachine::switchState()
{
    T* state = new (stateMachineHeader, 87, 1) T();
    _switchState(state);
    return state;
}

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine*);
    virtual void dtor(const StateMachine*);
    virtual void pause(const StateMachine*);
    virtual void resume(const StateMachine*);
    virtual void update(StateMachine*);
    virtual void draw(const StateMachine*);
    virtual void draw2d(const StateMachine*);
    virtual void sleep(const StateMachine*);
    virtual void wakeup(const StateMachine*);
    virtual bool IsKindOf(int);
    virtual bool isDrawable();
};

class GS3DStuff : public StateBase {
public:
    GS3DStuff();

private:
    unsigned char storage[20];
};

class ASprite {
public:
    ASprite(const char* path);
    static float s_global_scale;
    void PaintFrame(int frame, int x, int y, int flags) const;

private:
    unsigned char before33[33];

public:
    bool unknown33;              // +33, name provisional

private:
    unsigned char rest[18];
};

extern bool bNoScale;
extern bool gSkipSplash;
extern bool g_enableViewportConfig;
extern int gSkipRender;
extern ASprite* m_background1;
extern ASprite* m_InterruptFontDummy;

class RenderFX {
public:
    void SetVisible(const char* name, bool visible);
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void playLowFpsMusic(int id, bool loop);
    void fireAndForget(int id, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

class MenuManager {
public:
    enum eText {};
    static MenuManager* getInstance();
    bool setText(eText slot, int textId, int* arguments);
    void showTexts();
    void pop(bool animate);
    RenderFX* getMenuFX();
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
    VSLOT(0) VSLOT(1) VSLOT(2) VSLOT(3) VSLOT(4) VSLOT(5) VSLOT(6)
    VSLOT(7) VSLOT(8) VSLOT(9) VSLOT(10) VSLOT(11) VSLOT(12)
    virtual bool isRegionPressed(const glitch::core::rect<float>& region); // vtable +0x34
};

struct Viewport {
    unsigned char unknown0[20];
    int x1;                      // +20
    int y1;                      // +24
    int x2;                      // +28
    int y2;                      // +32
};

class VideoDriver {
public:
    VSLOT(0) VSLOT(1) VSLOT(2) VSLOT(3) VSLOT(4)
    virtual void beginScene();   // vtable +0x14
    virtual void endScene();     // vtable +0x18

private:
    unsigned char beforeViewports[200];

public:
    Viewport** viewportsEnd;     // +204, end of the viewport stack

    Viewport* currentViewport() { return viewportsEnd[-1]; }
};

class ITimer {
public:
    VSLOT(0) VSLOT(1) VSLOT(2)
    virtual unsigned int getRealTime(); // vtable +0xc
};

class Device {
private:
    unsigned char beforeDriver[16];

public:
    VideoDriver* driver;         // +16

private:
    unsigned char beforeTimer[12];

public:
    ITimer* timer;               // +32
};

struct GameSettings {
    unsigned int unknown0;
    int language;                // +4, 5 Japanese, 6 Korean
};

class Application {
public:
    static Application* GetInstance();

private:
    unsigned char beforeDevice[0x179bc];

public:
    Device* device;              // +0x179bc

private:
    unsigned int unknown179c0[8];

public:
    GameSettings* settings;      // +0x179e0, name provisional

    void startSoundThread();
    void stopSoundThread();
};

class GSSplash : public StateBase {
public:
    GSSplash();
    virtual ~GSSplash();
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
    virtual bool IsKindOf(int kind) { return kind == 2; }

private:
    unsigned int unknown4;
    unsigned int startTime;      // +8
};

#define GSSPLASH_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\States\\GSSplash.cpp"
static const char splashSprite[] = "./splash.bsprite";
static const char extraFontsSprite[] = "./ExtraFonts.bsprite";
static const char splash960Sprite[] = "./splash960.bsprite";
static const char splash854Sprite[] = "./splash854.bsprite";
static const char widgetSplashKorean[] = "widgetSplashKorean";
static const char japaneseRatingWidget[] = "widgetSplashJapanese";
static const char koreanRatingClip[] = "KoreanRating";

GSSplash::GSSplash() {}

GSSplash::~GSSplash() {}

void GSSplash::draw(const StateMachine*)
{
    Application::GetInstance()->device->driver->beginScene();
    m_background1->PaintFrame(0, 0, 0, 0);
    if (gSkipSplash && (Application::GetInstance()->device->timer->getRealTime() & 0x200)) {
        switch (Application::GetInstance()->settings->language) {
        case 6:
            m_InterruptFontDummy->PaintFrame(6, 150, 240, 0);
            break;
        case 5:
            m_InterruptFontDummy->PaintFrame(5, 150, 240, 0);
            break;
        case 4:
            m_InterruptFontDummy->PaintFrame(4, 150, 240, 0);
            break;
        case 3:
            m_InterruptFontDummy->PaintFrame(3, 150, 240, 0);
            break;
        case 2:
            m_InterruptFontDummy->PaintFrame(2, 150, 240, 0);
            break;
        case 1:
            m_InterruptFontDummy->PaintFrame(1, 150, 240, 0);
            break;
        case 0:
            m_InterruptFontDummy->PaintFrame(0, 150, 240, 0);
            break;
        case 7:
            m_InterruptFontDummy->PaintFrame(7, 150, 240, 0);
            break;
        }
    }
    Application::GetInstance()->device->driver->endScene();
    if (Application::GetInstance()->settings->language == 6)
        MenuManager::getInstance()->getMenuFX()->SetVisible(widgetSplashKorean, true);
    else if (Application::GetInstance()->settings->language == 5)
        MenuManager::getInstance()->getMenuFX()->SetVisible(japaneseRatingWidget, true);
}

void GSSplash::update(StateMachine* machine)
{
    if (!bNoScale) {
        bNoScale = true;
        g_enableViewportConfig = false;
        TouchScreenBase::s_touchScreenBase->clear();
        MenuManager::getInstance()->showTexts();
        m_background1->unknown33 = false;
        m_InterruptFontDummy->unknown33 = false;
        SoundManager::getInstance()->playLowFpsMusic(13, true);
    }
    if (!gSkipSplash)
        MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(1), 0x6002, 0);
    if (Application::GetInstance()->device->timer->getRealTime() & 0x200) {
        if (!gSkipSplash)
            MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(14), 0x6001, 0);
    } else {
        if (!gSkipSplash)
            MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(14), -1, 0);
    }
    TouchScreenBase* touchScreen = TouchScreenBase::s_touchScreenBase;
    Viewport* viewport = Application::GetInstance()->device->driver->currentViewport();
    float width = viewport->x2 - viewport->x1;
    viewport = Application::GetInstance()->device->driver->currentViewport();
    float height = viewport->y2 - viewport->y1;
    const glitch::core::rect<float> region(0, 0, width, height);
    if (touchScreen->isRegionPressed(region)) {
        SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
        machine->switchState<GS3DStuff>();
        gSkipRender = 4;
    }
}

void GSSplash::dtor(const StateMachine*)
{
    g_enableViewportConfig = true;
    ASprite::s_global_scale = 1.0f;
    TouchScreenBase::s_touchScreenBase->clear();
    MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(15), -1, 0);
    MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(14), -1, 0);
    MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(1), -1, 0);
    MenuManager::getInstance()->pop(true);
    MenuManager::getInstance()->pop(true);
    MenuManager::getInstance()->getMenuFX()->SetVisible(koreanRatingClip, false);
    MenuManager::getInstance()->getMenuFX()->SetVisible(widgetSplashKorean, false);
    MenuManager::getInstance()->getMenuFX()->SetVisible(widgetSplashKorean, false);
    bNoScale = false;
}

void GSSplash::ctor(const StateMachine*)
{
    bNoScale = true;
    g_enableViewportConfig = false;
    TouchScreenBase::s_touchScreenBase->clear();
    MenuManager::getInstance()->showTexts();
    Application::GetInstance();
    Viewport* viewport = Application::GetInstance()->device->driver->currentViewport();
    const int x2 = viewport->x2;
    const int x1 = viewport->x1;

    if (!m_InterruptFontDummy)
        m_InterruptFontDummy = new (GSSPLASH_SOURCE, 50, 1) ASprite(extraFontsSprite);
    if (!m_background1) {
        const int width = x2 - x1;
        if (width == 960) {
            m_background1 = new (GSSPLASH_SOURCE, 55, 1) ASprite(splash960Sprite);
            ASprite::s_global_scale = 0.5f;
        } else if (width == 800) {
            m_background1 = new (GSSPLASH_SOURCE, 60, 1) ASprite(splashSprite);
            ASprite::s_global_scale = 0.65f;
        } else if (width == 854) {
            m_background1 = new (GSSPLASH_SOURCE, 65, 1) ASprite(splash854Sprite);
        } else {
            m_background1 = new (GSSPLASH_SOURCE, 70, 1) ASprite(splashSprite);
        }
    }
    m_background1->unknown33 = false;
    m_InterruptFontDummy->unknown33 = false;
    startTime = Application::GetInstance()->device->timer->getRealTime();
    Application::GetInstance()->startSoundThread();
    Application::GetInstance()->stopSoundThread();
    SoundManager::getInstance()->playLowFpsMusic(13, true);
    if (Application::GetInstance()->settings->language == 6)
        MenuManager::getInstance()->getMenuFX()->SetVisible(koreanRatingClip, true);
    MenuManager::getInstance()->getMenuFX()->SetVisible(widgetSplashKorean, false);
    MenuManager::getInstance()->getMenuFX()->SetVisible(widgetSplashKorean, false);
}
