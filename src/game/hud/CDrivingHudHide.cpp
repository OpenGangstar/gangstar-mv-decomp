// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CDrivingHud.cpp. License in ../rendering/WCH-LICENSE.txt.

// Observed primary interface prefix only; no instances or vtables are emitted.
class HudElement {
public:
    virtual ~HudElement() = 0;
    virtual void update(double) = 0;
    virtual void hide() = 0;
};

class CHudManager;

// Miami constructors independently establish these field offsets. The two
// flag words remain unnamed; no complete class size or hierarchy is inferred.
class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
protected:
    bool visible;
    unsigned int unknown8;
    unsigned int unknown12;
    CHudManager* manager;
};

class CDrivingHud : public IHud {
public:
    virtual void show();
    virtual void hide();
};

static inline HudElement* drivingComponent(CHudManager* manager, unsigned int offset)
{
    return *reinterpret_cast<HudElement**>(reinterpret_cast<unsigned char*>(manager) + offset);
}

void CDrivingHud::hide()
{
    visible = false;
    drivingComponent(manager, 40)->hide();
    drivingComponent(manager, 48)->hide();
    drivingComponent(manager, 52)->hide();
    drivingComponent(manager, 44)->hide();
    drivingComponent(manager, 56)->hide();
    drivingComponent(manager, 64)->hide();
    drivingComponent(manager, 68)->hide();
    drivingComponent(manager, 60)->hide();
    drivingComponent(manager, 84)->hide();
    drivingComponent(manager, 88)->hide();
    drivingComponent(manager, 92)->hide();
    drivingComponent(manager, 96)->hide();
    drivingComponent(manager, 100)->hide();
    drivingComponent(manager, 104)->hide();
    drivingComponent(manager, 156)->hide();
    drivingComponent(manager, 208)->hide();
    drivingComponent(manager, 188)->hide();
    drivingComponent(manager, 160)->hide();
    drivingComponent(manager, 164)->hide();
    drivingComponent(manager, 168)->hide();
    drivingComponent(manager, 172)->hide();
    drivingComponent(manager, 180)->hide();
    drivingComponent(manager, 116)->hide();
    drivingComponent(manager, 120)->hide();
    drivingComponent(manager, 176)->hide();
    drivingComponent(manager, 192)->hide();
    drivingComponent(manager, 148)->hide();
    drivingComponent(manager, 124)->hide();
}
