// Constructors and destructors of the Miami HUD modes.
// Adapted from gangstar-wch-decomp 69988911, src/game/hud/IHud.h and the
// CCameraHud/CDrivingHud/CWalkingHud/SniperHud files. See src/game/world/WCH-LICENSE.txt.
// Miami widens the element mask (+8) to 64 bits and keeps the manager at +16.
// Each mode's vtable is defined with its key function (show) elsewhere.

class CHudManager;

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;

protected:
    explicit IHud(CHudManager* hudManager) : visible(false), manager(hudManager) {}

    bool visible;                // +4
    unsigned long long elements; // +8
    CHudManager* manager;        // +16
};

class CCameraHud : public IHud {
public:
    explicit CCameraHud(CHudManager* manager);
    ~CCameraHud();
    virtual void show();
    virtual void hide();
};

CCameraHud::CCameraHud(CHudManager* hudManager) : IHud(hudManager)
{
    elements = 0xa0001500ULL;
}

CCameraHud::~CCameraHud() {}

class CDrivingHud : public IHud {
public:
    explicit CDrivingHud(CHudManager* manager);
    ~CDrivingHud();
    virtual void show();
    virtual void hide();
};

CDrivingHud::CDrivingHud(CHudManager* hudManager) : IHud(hudManager)
{
    elements = 0x19b03998ULL;
}

CDrivingHud::~CDrivingHud() {}

class CFlyingHud : public IHud {
public:
    explicit CFlyingHud(CHudManager* manager);
    ~CFlyingHud();
    virtual void show();
    virtual void hide();
};

CFlyingHud::CFlyingHud(CHudManager* hudManager) : IHud(hudManager)
{
    elements = 0x190f3990ULL;
}

CFlyingHud::~CFlyingHud() {}

class CWalkingHud : public IHud {
public:
    explicit CWalkingHud(CHudManager* manager);
    ~CWalkingHud();
    virtual void show();
    virtual void hide();
};

CWalkingHud::CWalkingHud(CHudManager* hudManager) : IHud(hudManager)
{
    elements = 0x230003dc1ULL;
}

CWalkingHud::~CWalkingHud() {}

class CSniperHud : public IHud {
public:
    explicit CSniperHud(CHudManager* manager);
    ~CSniperHud();
    virtual void show();
    virtual void hide();
};

CSniperHud::CSniperHud(CHudManager* hudManager) : IHud(hudManager)
{
    elements = 0x60001d00ULL;
}

CSniperHud::~CSniperHud() {}
