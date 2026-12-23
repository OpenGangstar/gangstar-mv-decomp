// CCameraHud.cpp: Miami translation unit (retail file symbol index 2794).
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CCameraHud.cpp and IHud.h.
// License retained in ../rendering/WCH-LICENSE.txt.
// Miami widens the element mask (+8) to 64 bits and keeps the manager at +16.
// The IHud queries are header-inline virtuals; retail keeps them as WEAK
// copies reached through the IHud and CCameraHud vtables.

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

class CHudManager;

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
};

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const { return visible; }
    virtual bool isWalkingHud() const { return false; }
    virtual bool isDrivingHud() const { return false; }
    virtual bool isFlyingHud() const { return false; }

protected:
    explicit IHud(CHudManager* hudManager) : visible(false), manager(hudManager) {}

    bool visible;                      // +4
    unsigned long long visibilityBits; // +8
    CHudManager* manager;              // +16
};

class CCameraHud : public IHud {
public:
    explicit CCameraHud(CHudManager* manager);
    ~CCameraHud();
    virtual void show();
    virtual void hide();
};

// Only observed manager pointer slots are accessed; concrete component types
// and the rest of CHudManager are deliberately left undeclared.
static inline HudElement* component(CHudManager* manager, unsigned int offset)
{
    return *reinterpret_cast<HudElement**>(reinterpret_cast<unsigned char*>(manager) + offset);
}

CCameraHud::CCameraHud(CHudManager* hudManager) : IHud(hudManager)
{
    visibilityBits = 0xa0001500ULL;
}

CCameraHud::~CCameraHud() {}

void CCameraHud::show()
{
    visible = true;
    if (visibilityBits & (1ULL << 0)) component(manager, 40)->show();
    if (visibilityBits & (1ULL << 5)) component(manager, 72)->show();
    if (visibilityBits & (1ULL << 26)) component(manager, 76)->show();
    if (visibilityBits & (1ULL << 6)) component(manager, 80)->show();
    if (visibilityBits & (1ULL << 7)) component(manager, 156)->show();
    if (visibilityBits & (1ULL << 10)) component(manager, 160)->show();
    if (visibilityBits & (1ULL << 29)) component(manager, 164)->show();
    if (visibilityBits & (1ULL << 27)) component(manager, 168)->show();
    if (visibilityBits & (1ULL << 13)) component(manager, 180)->show();
    if (visibilityBits & (1ULL << 12)) component(manager, 188)->show();
    if (visibilityBits & (1ULL << 8)) component(manager, 208)->show();
    if (visibilityBits & (1ULL << 25)) component(manager, 176)->show();
    if (visibilityBits & (1ULL << 28)) component(manager, 192)->show();
    if (visibilityBits & (1ULL << 31)) {
        component(manager, 132)->show();
        component(manager, 136)->show();
        component(manager, 140)->show();
    }
    if (visibilityBits & (1ULL << 32)) component(manager, 124)->show();
}

void CCameraHud::hide()
{
    visible = false;
    component(manager, 40)->hide();
    component(manager, 72)->hide();
    component(manager, 76)->hide();
    component(manager, 80)->hide();
    component(manager, 156)->hide();
    component(manager, 160)->hide();
    component(manager, 164)->hide();
    component(manager, 168)->hide();
    component(manager, 172)->hide();
    component(manager, 180)->hide();
    component(manager, 188)->hide();
    component(manager, 208)->hide();
    component(manager, 176)->hide();
    component(manager, 192)->hide();
    component(manager, 132)->hide();
    component(manager, 136)->hide();
    component(manager, 140)->hide();
    component(manager, 124)->hide();
}
