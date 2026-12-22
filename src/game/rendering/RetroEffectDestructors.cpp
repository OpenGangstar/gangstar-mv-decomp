// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/HitWarning.cpp class declarations (HudElement hierarchy).
// See src/game/world/WCH-LICENSE.txt. RetroEffect reconstructed from Miami retail assembly.

class ASprite;
struct HudTouchRegion;

namespace glitch { namespace video { class CMaterial; } }

namespace boost {
template <class T> class intrusive_ptr {
public:
    ~intrusive_ptr();
private:
    T* px;
};
}

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double) = 0;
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
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite* sprite, int firstFrame, bool);
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool);
    virtual void processTouch(long);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

private:
    unsigned char baseStorage[76];
};

class RetroEffect : public HudElement {
public:
    virtual void update(double);
    virtual ~RetroEffect();
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

private:
    boost::intrusive_ptr<glitch::video::CMaterial> m_material; // +88
};

typedef char RetroEffectMaterialOffset[sizeof(HudElement) == 88 ? 1 : -1];

void operator delete(void*) throw();

RetroEffect::~RetroEffect()
{
}
