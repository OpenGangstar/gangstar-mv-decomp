// Signature/order lead: pinned WCH CWalkingHud.cpp; Miami offsets from actual ELF.
// MIT notice: src/game/rendering/WCH-LICENSE.txt.
// Partial ABI slices only; unknown spans are not recovered class members.
class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
};

struct WalkingHudManagerPrefix {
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

class CWalkingHud {
public:
    virtual void show();
    virtual void hide();
private:
    bool visible;
    unsigned char unobserved5[11];
    WalkingHudManagerPrefix* manager;
};

void CWalkingHud::hide()
{
    visible = false;
    manager->component40->hide();
    manager->component72->hide();
    manager->component108->hide();
    manager->component112->hide();
    manager->component76->hide();
    manager->component80->hide();
    manager->component156->hide();
    manager->component160->hide();
    manager->component164->hide();
    manager->component168->hide();
    manager->component172->hide();
    manager->component180->hide();
    manager->component188->hide();
    manager->component208->hide();
    manager->component176->hide();
    manager->component192->hide();
    manager->component124->hide();
}
