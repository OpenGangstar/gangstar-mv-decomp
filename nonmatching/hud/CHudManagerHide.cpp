// Adapted from Gangstar West Coast Hustle. See ../world/WCH-LICENSE.txt.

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

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
};

class CHudManager {
public:
    void hide();
};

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
    for (unsigned int index = 0;
         index < static_cast<unsigned int>(hud.resetEnd - hud.resetBegin);
         ++index) {
        hud.resetBegin[index]->reset();
    }
    hud.activeHud->hide();
    hud.hidden = true;
}
