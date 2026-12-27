// The GSInterruptLoading.cpp translation unit (file symbol 1781,
// Game/States/GSInterruptLoading.cpp), reconstructed from Miami retail
// assembly. draw is adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/app/GSSplash.cpp, and the
// state layout from src/game/core/StateBase.h; MIT notice retained in
// src/game/rendering/WCH-LICENSE.txt.
//
// Merged from the GSInterruptLoading parts of game-state-iskindof and
// game-state-structors. ctor and draw come from the legacy-b pool worker. dtor
// and update are reconstructed from Miami retail assembly; _GLOBAL__I_ is not selectable. Names describe observed
// use only; unnamed vtable slots are placeholders.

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

void* CustomAlloc(unsigned int size, const char* source, int line, int category);

inline void* operator new(unsigned int size, const char* source, int line, int category)
{
    return CustomAlloc(size, source, line, category);
}

class StateMachine {
public:
    static bool s_isInMainMenu;
    void popState();
};

extern "C" void appDebugLog(const char* tag, const char* format, ...);

namespace glitch {
namespace video {
class CTextureManager {
public:
    void LoadLoadingScreen();
    void loadAllTexture(int& progress);
};
}
}

class ResumeManager {
public:
    void ReloadBOBuffers();
};

extern ResumeManager CResumeManager;

class ASprite {
public:
    ASprite(const char* path);
    virtual ~ASprite();
    static float s_global_scale;
    void PaintFrame(int frame, int x, int y, int flags) const;

private:
    unsigned char before33[29];

public:
    bool unknown33;  // +33, name provisional

private:
    unsigned char rest[18];
};

extern bool bNoScale;
extern ASprite* m_background1;
extern ASprite* m_InterruptFontDummy;

class RenderFX {
public:
    void SetVisible(const char* name, bool visible);
};

class MenuManager {
public:
    enum eText {};
    static MenuManager* getInstance();
    bool setText(eText slot, int textId, int* arguments);
    void showTexts();
    RenderFX* getMenuFX();
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
};

struct Viewport {
    unsigned char unknown0[20];
    int x1;  // +20
    int y1;  // +24
    int x2;  // +28
    int y2;  // +32
};

class VideoDriver {
public:
    VSLOT(0) VSLOT(1) VSLOT(2) VSLOT(3) VSLOT(4)
    virtual void beginScene();  // vtable +0x14
    virtual void endScene();    // vtable +0x18

    Viewport* currentViewport() { return viewportsEnd[-1]; }

private:
    unsigned char beforeViewports[200];

public:
    Viewport** viewportsEnd;  // +204, end of the viewport stack
};

class ITimer {
public:
    VSLOT(0) VSLOT(1) VSLOT(2)
    virtual unsigned int getRealTime();  // vtable +0xc
};

class Device {
private:
    unsigned char beforeDriver[16];

public:
    VideoDriver* driver;  // +16

private:
    unsigned char beforeTimer[12];

public:
    ITimer* timer;  // +32
};

struct StringManager {
    unsigned int unknown0;
    unsigned int language;  // +4
};

class Application {
public:
    static Application* GetInstance();

private:
    unsigned char beforeDevice[0x179bc];

public:
    Device* device;  // +0x179bc

private:
    unsigned char beforeStrings[0x179e0 - 0x179bc - 4];

public:
    StringManager* stringManager;  // +0x179e0
};

struct OverlayColor {
    OverlayColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
        : r(red), g(green), b(blue), a(alpha) {}
    unsigned char r, g, b, a;
};

class Overlay {
public:
    glitch::video::CTextureManager* getTextureManager() { return textureManager; }

    VSLOT(0) VSLOT(1) VSLOT(2)
    virtual void begin();  // vtable +0xc
    virtual void end();    // vtable +0x10
    VSLOT(5) VSLOT(6) VSLOT(7) VSLOT(8) VSLOT(9) VSLOT(10) VSLOT(11) VSLOT(12)
    VSLOT(13) VSLOT(14) VSLOT(15) VSLOT(16) VSLOT(17) VSLOT(18) VSLOT(19) VSLOT(20)
    VSLOT(21) VSLOT(22) VSLOT(23) VSLOT(24) VSLOT(25) VSLOT(26) VSLOT(27) VSLOT(28)
    VSLOT(29) VSLOT(30) VSLOT(31) VSLOT(32)
    virtual void setFlag(int value);  // vtable +0x84
    virtual void setMode(int mode);   // vtable +0x88
    VSLOT(35) VSLOT(36) VSLOT(37) VSLOT(38) VSLOT(39) VSLOT(40) VSLOT(41) VSLOT(42)
    VSLOT(43) VSLOT(44) VSLOT(45) VSLOT(46)
    virtual void setColor(OverlayColor color);  // vtable +0xbc

private:
    unsigned char beforeTextureManager[220];
    glitch::video::CTextureManager* textureManager;  // +0xe0
};

// Adapted from WCH src/game/core/StateBase.h. The inline destructor's vtable
// store is all that survives of the state destructors.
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

class GSInterruptLoading : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSInterruptLoading();
    virtual ~GSInterruptLoading();
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
    virtual bool IsKindOf(int kind) { return kind == 5; }

    static bool IsLoading;

private:
    unsigned int unknown4;
    Overlay* overlay;  // +8
    int step;          // +12
    int progress;      // +16
    bool inMainMenu;   // +20
};

#define GSINTERRUPT_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\States\\GSInterruptLoading.cpp"
// Retail pooled this tag into Application.cpp's string data.
static const char logTag[] = "GameLoft";

bool GSInterruptLoading::IsLoading;

GSInterruptLoading::GSInterruptLoading()
{
    IsLoading = true;
}

GSInterruptLoading::~GSInterruptLoading()
{
    IsLoading = false;
}

// Paints the background and the per-language loading frame at (10, 10) between
// the driver's scene calls. During the first six steps it also drives the
// overlay object at +8 and gives it an opaque black colour.
void GSInterruptLoading::draw(const StateMachine*)
{
    Application::GetInstance()->device->driver->beginScene();
    m_background1->PaintFrame(0, 0, 0, 0);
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
    case 6:
        m_InterruptFontDummy->PaintFrame(13, 10, 10, 0);
        break;
    case 1:
        m_InterruptFontDummy->PaintFrame(9, 10, 10, 0);
        break;
    case 2:
        m_InterruptFontDummy->PaintFrame(10, 10, 10, 0);
        break;
    case 3:
        m_InterruptFontDummy->PaintFrame(11, 10, 10, 0);
        break;
    case 7:
        m_InterruptFontDummy->PaintFrame(14, 10, 10, 0);
        break;
    }
    Application::GetInstance()->device->driver->endScene();
    if (step <= 5) {
        overlay->begin();
        overlay->setMode(3);
        overlay->end();
        overlay->setFlag(0);
        overlay->setColor(OverlayColor(0, 0, 0, 255));
    }
}

// Sets bNoScale and deletes both loading sprites, reloads the splash sprite
// chosen by viewport width, then the extra font sprite, and shows text 7.
void GSInterruptLoading::ctor(const StateMachine*)
{
    bNoScale = true;
    TouchScreenBase::s_touchScreenBase->clear();
    delete m_background1;
    m_background1 = 0;
    delete m_InterruptFontDummy;
    m_InterruptFontDummy = 0;
    MenuManager::getInstance()->showTexts();
    Application::GetInstance();
    Viewport* viewport = Application::GetInstance()->device->driver->currentViewport();
    const int x2 = viewport->x2;
    const int x1 = viewport->x1;

    if (!m_background1) {
        const int width = x2 - x1;
        if (width == 800)
            m_background1 = new (GSINTERRUPT_SOURCE, 77, 1) ASprite("./splash.bsprite");
        else if (width == 854)
            m_background1 = new (GSINTERRUPT_SOURCE, 82, 1) ASprite("./splash854.bsprite");
        else
            m_background1 = new (GSINTERRUPT_SOURCE, 86, 1) ASprite("./splash.bsprite");
    }
    if (!m_InterruptFontDummy)
        m_InterruptFontDummy = new (GSINTERRUPT_SOURCE, 90, 1) ASprite("./ExtraFonts.bsprite");
    m_background1->unknown33 = false;
    m_InterruptFontDummy->unknown33 = false;
    MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(7), 0x6000, 0);
    step = 0;
}

// Loads the loading screen at step 5 and every texture at step 60, then pops the
// state and restores the main-menu flag.
void GSInterruptLoading::update(StateMachine* machine)
{
    if (step == 5)
        overlay->getTextureManager()->LoadLoadingScreen();
    appDebugLog(logTag, "---------------GSInterruptLoading::update 0.1");
    if (step == 60) {
        appDebugLog(logTag, "---------------GSInterruptLoading::update 1");
        overlay->getTextureManager()->loadAllTexture(progress);
        CResumeManager.ReloadBOBuffers();
        ++step;
        appDebugLog(logTag, "---------------GSInterruptLoading::update 2");
    } else {
        ++step;
    }
    if (step > 61) {
        machine->popState();
        StateMachine::s_isInMainMenu = inMainMenu;
    }
}

void GSInterruptLoading::dtor(const StateMachine*)
{
    ASprite::s_global_scale = 1.0f;
    MenuManager::getInstance()->setText(static_cast<MenuManager::eText>(7), -1, 0);
    TouchScreenBase::s_touchScreenBase->clear();
    bNoScale = false;
}
