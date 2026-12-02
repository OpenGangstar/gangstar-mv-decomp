// Adapted from the MIT-licensed WCH HUD hide implementations at
// 69988911f45f44aa0abe5305ed57be7161e1d984; see WCH-LICENSE.txt.
// These are isolated ABI prefixes, not allocation-ready class definitions.
class CHudManager;

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
};

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;
    virtual bool isWalkingHud() const;
    virtual bool isDrivingHud() const;
    virtual bool isFlyingHud() const;
protected:
    bool visible;
    unsigned int visibilityBitsLow;
    unsigned int visibilityBitsHigh;
    CHudManager* manager;
};

class CCameraHud : public IHud {
public:
    virtual void show();
    virtual void hide();
};

class CSniperHud : public IHud {
public:
    virtual void show();
    virtual void hide();
};

// Only observed manager pointer slots are accessed; concrete component types
// and the rest of CHudManager are deliberately left undeclared.
static inline HudElement* component(CHudManager* manager, unsigned int offset)
{
    return *reinterpret_cast<HudElement**>(reinterpret_cast<unsigned char*>(manager) + offset);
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

void CSniperHud::hide()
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
    component(manager, 128)->hide();
    component(manager, 136)->hide();
    component(manager, 140)->hide();
    component(manager, 124)->hide();
}
