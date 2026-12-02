// WCH matched CWalkingHud.cpp is the algorithm lead; Miami fields/calls are verified separately.
// MIT notice retained in src/game/rendering/WCH-LICENSE.txt. Partial ABI declarations only.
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

struct WalkingShowManagerPrefix {
    unsigned char unobserved0[40];
    HudElement* component40;
    unsigned char unobserved44[28];
    HudElement* component72;
    HudElement* component76;
    HudElement* component80;
    unsigned char unobserved84[24];
    HudElement* component108;
    HudElement* component112;
    unsigned char unobserved116[8];
    HudElement* component124;
    unsigned char unobserved128[28];
    HudElement* component156;
    HudElement* component160;
    HudElement* component164;
    HudElement* component168;
    HudElement* component172;
    HudElement* component176;
    HudElement* component180;
    unsigned char unobserved184[4];
    HudElement* component188;
    HudElement* component192;
    unsigned char unobserved196[12];
    HudElement* component208;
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
    unsigned long long visibilityBits;
    WalkingShowManagerPrefix* manager;
};

class CWalkingHud : public IHud {
public:
    // Base slot order remains show/hide. Undefined hide precedes the defined show
    // as derived key function, so this isolated unit need not emit a new vtable.
    virtual void hide();
    virtual void show();
};

void CWalkingHud::show()
{
    manager->component40->reset();
    visible = true;
    if (visibilityBits & (1ULL << 0))
        manager->component40->show();
    if (visibilityBits & (1ULL << 5))
        manager->component72->show();
    if (visibilityBits & (1ULL << 9))
        manager->component108->show();
    if (visibilityBits & (1ULL << 34))
        manager->component112->show();
    if (visibilityBits & (1ULL << 26))
        manager->component76->show();
    if (visibilityBits & (1ULL << 6))
        manager->component80->show();
    if (visibilityBits & (1ULL << 7))
        manager->component156->show();
    if (visibilityBits & (1ULL << 10))
        manager->component160->show();
    if (visibilityBits & (1ULL << 29))
        manager->component164->show();
    if (visibilityBits & (1ULL << 27))
        manager->component168->show();
    if (visibilityBits & (1ULL << 33))
        manager->component172->show();
    if (visibilityBits & (1ULL << 13))
        manager->component180->show();
    if (visibilityBits & (1ULL << 12))
        manager->component188->show();
    if (visibilityBits & (1ULL << 8))
        manager->component208->show();
    if (visibilityBits & (1ULL << 25))
        manager->component176->show();
    if (visibilityBits & (1ULL << 28))
        manager->component192->show();
    if (visibilityBits & (1ULL << 32))
        manager->component124->show();
}
