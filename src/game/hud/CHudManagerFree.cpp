// Reconstructed from Miami retail assembly.
// CHudManager::free unregisters the manager and deletes every owned HUD
// component and HUD screen, clearing each pointer. Component names are
// offsets; the five HUD screens have non-virtual destructors.

// Owned HUD components share a virtual destructor in slots +0/+4.
class Component {
public:
    virtual ~Component();
};

class CDrivingHud { public: ~CDrivingHud(); };
class CFlyingHud { public: ~CFlyingHud(); };
class CWalkingHud { public: ~CWalkingHud(); };
class CSniperHud { public: ~CSniperHud(); };
class CCameraHud { public: ~CCameraHud(); };

void operator delete(void*) throw();

class CHudManager {
public:
    void free();
    void unregDrawableComponents();
    void unregUpdatableComponents();

private:
    unsigned char unobserved0[8];
    CWalkingHud* walkingHud; // +8
    CDrivingHud* drivingHud; // +12
    CFlyingHud* flyingHud; // +16
    CSniperHud* sniperHud; // +20
    CCameraHud* cameraHud; // +24
    unsigned char unobserved28[8];
    Component* component36; // +36
    Component* component40; // +40
    Component* component44; // +44
    Component* component48; // +48
    Component* component52; // +52
    Component* component56; // +56
    Component* component60; // +60
    Component* component64; // +64
    Component* component68; // +68
    Component* component72; // +72
    Component* component76; // +76
    Component* component80; // +80
    Component* component84; // +84
    Component* component88; // +88
    Component* component92; // +92
    Component* component96; // +96
    Component* component100; // +100
    Component* component104; // +104
    Component* component108; // +108
    Component* component112; // +112
    Component* component116; // +116
    Component* component120; // +120
    Component* component124; // +124
    Component* component128; // +128
    Component* component132; // +132
    Component* component136; // +136
    Component* component140; // +140
    Component* component144; // +144
    Component* component148; // +148
    Component* component152; // +152
    Component* component156; // +156
    Component* component160; // +160
    Component* component164; // +164
    Component* component168; // +168
    Component* component172; // +172
    Component* component176; // +176
    Component* component180; // +180
    Component* component184; // +184
    Component* component188; // +188
    Component* component192; // +192
    Component* component196; // +196
    Component* component200; // +200
    Component* component204; // +204
    Component* component208; // +208
};

void CHudManager::free()
{
    unregDrawableComponents();
    unregUpdatableComponents();
    delete component108;
    component108 = 0;
    delete component112;
    component112 = 0;
    delete component144;
    component144 = 0;
    delete component36;
    component36 = 0;
    delete component40;
    component40 = 0;
    delete component44;
    component44 = 0;
    delete component84;
    component84 = 0;
    delete component88;
    component88 = 0;
    delete component92;
    component92 = 0;
    delete component96;
    component96 = 0;
    delete component100;
    component100 = 0;
    delete component104;
    component104 = 0;
    delete component72;
    component72 = 0;
    delete component76;
    component76 = 0;
    delete component80;
    component80 = 0;
    delete component152;
    component152 = 0;
    delete component156;
    component156 = 0;
    delete component160;
    component160 = 0;
    delete component164;
    component164 = 0;
    delete component168;
    component168 = 0;
    delete component172;
    component172 = 0;
    delete component176;
    component176 = 0;
    delete component180;
    component180 = 0;
    delete component184;
    component184 = 0;
    delete component208;
    component208 = 0;
    delete component128;
    component128 = 0;
    delete component132;
    component132 = 0;
    delete component136;
    component136 = 0;
    delete component140;
    component140 = 0;
    delete component124;
    component124 = 0;
    delete drivingHud;
    drivingHud = 0;
    delete flyingHud;
    flyingHud = 0;
    delete walkingHud;
    walkingHud = 0;
    delete sniperHud;
    sniperHud = 0;
    delete cameraHud;
    cameraHud = 0;
    delete component188;
    component188 = 0;
    delete component192;
    component192 = 0;
    delete component196;
    component196 = 0;
    delete component204;
    component204 = 0;
    delete component200;
    component200 = 0;
    delete component48;
    component48 = 0;
    delete component52;
    component52 = 0;
    delete component56;
    component56 = 0;
    delete component60;
    component60 = 0;
    delete component64;
    component64 = 0;
    delete component68;
    component68 = 0;
    delete component120;
    component120 = 0;
    delete component116;
    component116 = 0;
    delete component148;
    component148 = 0;
}
