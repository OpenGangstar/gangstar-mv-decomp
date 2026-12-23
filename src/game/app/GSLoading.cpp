// GSLoading.cpp translation unit (retail sources/Game/States/GSLoading.cpp),
// merged from gsloading-trivial and game-state-iskindof, with GSLoading::dtor
// folded in from the legacy-b pool worker. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/app/GSLoading.cpp; MIT
// notice in src/game/world/WCH-LICENSE.txt. The virtual list follows the retail
// GSLoading vtable slot for slot. Miami's dtor also resets the sprite scale,
// clears text slot 1, hides the Korean splash widget (twice, as retail does)
// and clears bNoScale.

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
    static float s_global_scale;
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
    bool setText(eText slot, int textId, int* arguments);
    bool setText(eText slot, const char* text, int* arguments);
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
};

extern bool bNoScale;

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
};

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

static const char widgetSplashKorean[] = "widgetSplashKorean";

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
