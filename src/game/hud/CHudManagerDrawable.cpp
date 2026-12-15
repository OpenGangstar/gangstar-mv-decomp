// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CHudManager.cpp:325-360. See src/game/world/WCH-LICENSE.txt.
// The reset-element count comes from an inline size() on the pointer range,
// which gives the retail index-first loop compare.
// Declaration-only interface/storage prefixes; no full runtime class or metadata claim.
class IUpdatable { public: virtual ~IUpdatable(); virtual void update(double) = 0; };
class IDrawable { public: virtual ~IDrawable(); virtual void draw2d() const = 0; };
class ITouchable { public: virtual ~ITouchable(); };
class HudElement : public IUpdatable, public IDrawable, public ITouchable {};

class Application {
public:
    static Application* GetInstance();
    void RegisterForDrawingOnHUD(IDrawable*);
    void UnRegisterForDrawingOnHUD(IDrawable*);
};

// Pointer range at manager +212/+216 (begin/end), WCH PointerVector-style.
struct HudElementRange {
    HudElement** first;
    HudElement** last;
    unsigned int size() const { return last - first; }
    HudElement* operator[](unsigned int index) const { return first[index]; }
};

class CHudManager {
public:
    void regDrawableComponents();
    void unregDrawableComponents();
private:
    unsigned char unobserved0[160];
    HudElement* component160;
    HudElement* component164;
    HudElement* component168;
    HudElement* component172;
    HudElement* component176;
    HudElement* component180;
    unsigned char unobserved184[4];
    HudElement* component188;
    HudElement* component192;
    HudElement* component196;
    HudElement* component200;
    HudElement* component204;
    unsigned char unobserved208[4];
    HudElementRange resetElements; // +212
};

void CHudManager::regDrawableComponents()
{
    Application* app = Application::GetInstance();
    for (unsigned int index = 0; index < resetElements.size(); ++index)
        app->RegisterForDrawingOnHUD(resetElements[index]);
    app->RegisterForDrawingOnHUD(component160);
    app->RegisterForDrawingOnHUD(component164);
    app->RegisterForDrawingOnHUD(component168);
    app->RegisterForDrawingOnHUD(component172);
    app->RegisterForDrawingOnHUD(component180);
    app->RegisterForDrawingOnHUD(component188);
    app->RegisterForDrawingOnHUD(component176);
    app->RegisterForDrawingOnHUD(component192);
    app->RegisterForDrawingOnHUD(component196);
    app->RegisterForDrawingOnHUD(component204);
    app->RegisterForDrawingOnHUD(component200);
}

void CHudManager::unregDrawableComponents()
{
    Application* app = Application::GetInstance();
    for (unsigned int index = 0; index < resetElements.size(); ++index)
        app->UnRegisterForDrawingOnHUD(resetElements[index]);
    app->UnRegisterForDrawingOnHUD(component160);
    app->UnRegisterForDrawingOnHUD(component164);
    app->UnRegisterForDrawingOnHUD(component168);
    app->UnRegisterForDrawingOnHUD(component172);
    app->UnRegisterForDrawingOnHUD(component180);
    app->UnRegisterForDrawingOnHUD(component188);
    app->UnRegisterForDrawingOnHUD(component176);
    app->UnRegisterForDrawingOnHUD(component192);
    app->UnRegisterForDrawingOnHUD(component196);
    app->UnRegisterForDrawingOnHUD(component204);
    app->UnRegisterForDrawingOnHUD(component200);
}
