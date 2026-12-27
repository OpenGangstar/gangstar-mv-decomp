// GSLoading.cpp translation unit (retail sources/Game/States/GSLoading.cpp),
// merged from gsloading-trivial and game-state-iskindof, with GSLoading::dtor
// folded in from the legacy-b pool worker, then ctor, update and draw (legacy-b)
// and StateMachine::switchState<GSSplash> (legacy-a). Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/app/GSLoading.cpp; MIT
// notice in src/game/world/WCH-LICENSE.txt. The virtual list follows the retail
// GSLoading vtable slot for slot. Miami's dtor also resets the sprite scale,
// clears text slot 1, hides the Korean splash widget (twice, as retail does)
// and clears bNoScale.
//
// draw waits until every interrupt step has run, then draws the background
// between the driver's scene calls; once the splash may be skipped it paints the
// per-language loading frame, and shows the rating widget for Japanese (5) and
// Korean (6). update runs loading steps 0-15 and switches to GSSplash after
// step 16. ctor picks the splash sprite from the current viewport width. Retail's
// update carries a stack guard, so the unit adds -fstack-protector. Unnamed
// vtable slots are placeholders; other views are partial, with provisional names.

extern "C" int sprintf(char* destination, const char* format, ...);

void* CustomAlloc(unsigned int size, const char* source, int line, int category);

inline void* operator new(unsigned int size, const char* source, int line, int category)
{
    return CustomAlloc(size, source, line, category);
}

class StateMachine;

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    T X, Y, Z;

    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
};
}
namespace ps {
// Particle-system header constant.
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

class ASprite {
public:
    ASprite(const char* path);
    void PaintFrame(int frame, int x, int y, int flags) const;
    static float s_global_scale;

private:
    unsigned char before33[33];

public:
    bool unknown33;              // +33, name provisional

private:
    unsigned char rest[18];
};

class RenderFX {
public:
    void SetVisible(const char* name, bool visible);
};

class MenuManager {
public:
    enum eText {};
    static MenuManager* getInstance();
    RenderFX* getMenuFX();
    void showTexts();
    bool setText(eText slot, int textId, int* arguments);
    bool setText(eText slot, const char* text, int* arguments);
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
};

extern bool bNoScale;
extern bool gSkipSplash;
int InterruptCount = -1;
extern int TotalInterruptCount;
ASprite* m_background1;
ASprite* m_InterruptFontDummy;

struct Viewport {
    unsigned char unknown0[20];
    int x1;                      // +20
    int y1;                      // +24
    int x2;                      // +28
    int y2;                      // +32
};

class VideoDriver {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void beginScene();   // vtable +0x14
    virtual void endScene();     // vtable +0x18

private:
    unsigned char beforeViewports[200];

public:
    Viewport** viewportsEnd;     // +204, end of the viewport stack

    Viewport* currentViewport() { return viewportsEnd[-1]; }
};

class Device {
private:
    unsigned char beforeDriver[16];

public:
    VideoDriver* driver;         // +16
};

struct StringManager {
    unsigned int unknown0;
    unsigned int language;       // +4
};

class Application {
public:
    static Application* GetInstance();
    static bool s_isInLoadingAll;

private:
    unsigned char beforeDevice[0x179bc];

public:
    Device* device;              // +0x179bc

private:
    unsigned char beforeStrings[0x179e0 - 0x179bc - 4];

public:
    StringManager* stringManager; // +0x179e0
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char* GetDefaultFilename();
    bool LoadAndApply(const char* filename);

private:
    unsigned int storage[2];
};

class GS3DStuff {
public:
    static int load(int step, int& percent);
};

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void pause(const StateMachine* machine);
    virtual void resume(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
    virtual void draw2d(const StateMachine* machine);
    virtual void sleep(const StateMachine* machine);
    virtual void wakeup(const StateMachine* machine);
    virtual bool IsKindOf(int kind);
    virtual bool isDrawable();
};

// Retail shares the header's path string with other units (0x5b76dc), so it is a
// named array here.
static const char stateMachineHeader[] = "..\\..\\..\\project_vs2008/..\\sources/StateMachine/StateMachine.h";

class StateMachine {
public:
    template<class T> T* switchState();
    void _switchState(StateBase* state);
};

template<class T> __attribute__((noinline)) T* StateMachine::switchState()
{
    T* state = new (stateMachineHeader, 87, 1) T();
    _switchState(state);
    return state;
}

class GSSplash : public StateBase {
public:
    GSSplash();

private:
    unsigned char storage[8];
};

class GSLoading : public StateBase {
public:
    GSLoading();
    virtual ~GSLoading();
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
    virtual bool IsKindOf(int kind) { return kind == 1; }

    static bool isGameLoaded();
    static void setGameLoaded(bool loaded);

private:
    static bool s_bGameLoaded;

    unsigned int unknown4;
    int step;                    // +8
    int percent;                 // +12
};

bool GSLoading::s_bGameLoaded;

bool GSLoading::isGameLoaded()
{
    return s_bGameLoaded;
}

void GSLoading::setGameLoaded(bool loaded)
{
    s_bGameLoaded = loaded;
}

GSLoading::GSLoading() {}

GSLoading::~GSLoading() {}

#define GSLOADING_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\States\\GSLoading.cpp"
static const char widgetSplashKorean[] = "widgetSplashKorean";
static const char widgetSplashJapanese[] = "widgetSplashJapanese";
static const char loadingPercentFormat[] = "%i%%";
static const char splashSprite[] = "./splash.bsprite";
static const char extraFontsSprite[] = "./ExtraFonts.bsprite";
static const char splash960Sprite[] = "./splash960.bsprite";
static const char splash854Sprite[] = "./splash854.bsprite";

void GSLoading::draw(const StateMachine*)
{
    if (InterruptCount < TotalInterruptCount)
        return;
    Application::GetInstance()->device->driver->beginScene();
    m_background1->PaintFrame(0, 0, 0, 0);
    if (gSkipSplash) {
        switch (Application::GetInstance()->stringManager->language) {
        case 0:
            m_InterruptFontDummy->PaintFrame(8, 10, 10, 0);
            break;
        case 5:
            m_InterruptFontDummy->PaintFrame(8, 10, 10, 0);
            break;
        case 4:
            m_InterruptFontDummy->PaintFrame(12, 10, 10, 0);
            break;
        case 3:
            m_InterruptFontDummy->PaintFrame(11, 10, 10, 0);
            break;
        case 2:
            m_InterruptFontDummy->PaintFrame(10, 10, 10, 0);
            break;
        case 1:
            m_InterruptFontDummy->PaintFrame(9, 10, 10, 0);
            break;
        case 6:
            m_InterruptFontDummy->PaintFrame(13, 10, 10, 0);
            break;
        case 7:
            m_InterruptFontDummy->PaintFrame(14, 10, 10, 0);
            break;
        }
    }
    Application::GetInstance()->device->driver->endScene();
    if (Application::GetInstance()->stringManager->language == 6)
        MenuManager::getInstance()->getMenuFX()->SetVisible(widgetSplashKorean, true);
    else if (Application::GetInstance()->stringManager->language == 5)
        MenuManager::getInstance()->getMenuFX()->SetVisible(widgetSplashJapanese, true);
}

void GSLoading::dtor(const StateMachine*)
{
    ASprite::s_global_scale = 1.0f;
    MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(7), -1, 0);
    MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(8), static_cast<const char*>(0), 0);
    MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(1), -1, 0);
    s_bGameLoaded = true;
    TouchScreenBase::s_touchScreenBase->clear();
    MenuManager::getInstance()->getMenuFX()->SetVisible(widgetSplashKorean, false);
    MenuManager::getInstance()->getMenuFX()->SetVisible(widgetSplashKorean, false);
    bNoScale = false;
}

void GSLoading::update(StateMachine* machine)
{
    if (!bNoScale) {
        bNoScale = true;
        TouchScreenBase::s_touchScreenBase->clear();
        MenuManager::getInstance()->showTexts();
        m_background1->unknown33 = false;
        m_InterruptFontDummy->unknown33 = false;
    }
    MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(1), 0x6002, 0);
    if (step <= 15) {
        char text[8];
        sprintf(text, loadingPercentFormat, percent);
        MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(8), text, 0);
        step = GS3DStuff::load(step, percent);
        TouchScreenBase::s_touchScreenBase->clear();
        if (step == 16) {
            Application::s_isInLoadingAll = false;
            machine->switchState<GSSplash>();
        }
    } else {
        ++step;
    }
    if (gSkipSplash) {
        MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(7), -1, 0);
        MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(8), static_cast<const char*>(0), 0);
        MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(1), -1, 0);
    }
}

void GSLoading::ctor(const StateMachine*)
{
    bNoScale = true;
    TouchScreenBase::s_touchScreenBase->clear();
    MenuManager::getInstance()->showTexts();
    Application::GetInstance();
    Viewport* viewport = Application::GetInstance()->device->driver->currentViewport();
    const int x2 = viewport->x2;
    const int x1 = viewport->x1;

    if (!m_InterruptFontDummy)
        m_InterruptFontDummy = new (GSLOADING_SOURCE, 80, 1) ASprite(extraFontsSprite);
    if (!m_background1) {
        const int width = x2 - x1;
        if (width == 960) {
            m_background1 = new (GSLOADING_SOURCE, 85, 1) ASprite(splash960Sprite);
            ASprite::s_global_scale = 0.5f;
        } else if (width == 800) {
            m_background1 = new (GSLOADING_SOURCE, 90, 1) ASprite(splashSprite);
            ASprite::s_global_scale = 1.0f;
        } else if (width == 854) {
            m_background1 = new (GSLOADING_SOURCE, 95, 1) ASprite(splash854Sprite);
        } else {
            m_background1 = new (GSLOADING_SOURCE, 101, 1) ASprite(splashSprite);
        }
    }
    m_background1->unknown33 = false;
    m_InterruptFontDummy->unknown33 = false;
    step = 0;
    percent = 0;
    MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(7), 0x6000, 0);
    s_bGameLoaded = false;

    SaveGame save;
    save.LoadAndApply(SaveGame::GetDefaultFilename());
    MenuManager::getInstance()->getMenuFX()->SetVisible(widgetSplashKorean, false);
    MenuManager::getInstance()->getMenuFX()->SetVisible(widgetSplashKorean, false);
    InterruptCount = TotalInterruptCount;
}
