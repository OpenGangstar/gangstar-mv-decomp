// WeaponSelector::draw2d, reconstructed from Miami retail assembly.
// isVisible is HudElement vtable slot 5 (+20).

class AnimObject {
public:
    void Draw();
};

class Player {
public:
    static Player* s_player;
    bool showWeaponSelector();
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

// HudElement's three interface bases (gangstar-wch-decomp src/game/hud/HudElement.h):
// IUpdatable at +0, IDrawable at +4, ITouchable at +8. Overriding their
// members makes GCC emit the retail non-virtual thunks (_ZThn4_ / _ZThn8_).
class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double elapsed) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable();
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

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;  // +20
    void setAlpha() const;
    void resetAlpha() const;
};

class WeaponSelector : public HudElement {
public:
    virtual void update(double elapsed);
    virtual void draw2d() const;
    void drawAmmo() const;

private:
    unsigned char unobserved12[80];
    AnimObject* weaponIcon;  // +92
    unsigned char unobserved96[4];
    AnimObject* ammoIcon;    // +100
};

void WeaponSelector::draw2d() const
{
    if (isVisible() && Player::s_player->showWeaponSelector() && !ScriptManager::getInstance()->isInCinematic()) {
        setAlpha();
        weaponIcon->Draw();
        ammoIcon->Draw();
        drawAmmo();
        resetAlpha();
    }
}
