// Adapted from pinned WCH CHudManager.cpp at
// 69988911f45f44aa0abe5305ed57be7161e1d984; MIT notice in ../rendering/WCH-LICENSE.txt.
// Only observed pointer offsets are declared; this is not a complete manager layout.
class IUpdatable;
class Application {
public:
    static Application* GetInstance();
    void UnRegisterForUpdate(IUpdatable*);
};

class CHudManager {
public:
    void unregUpdatableComponents();
private:
    unsigned char unobserved0[132];
    IUpdatable* component132;
    IUpdatable* component136;
    IUpdatable* component140;
    unsigned char unobserved144[4];
    IUpdatable* component148;
    unsigned char unobserved152[4];
    IUpdatable* component156;
    IUpdatable* component160;
    IUpdatable* component164;
    IUpdatable* component168;
    IUpdatable* component172;
    IUpdatable* component176;
    IUpdatable* component180;
    unsigned char unobserved184[4];
    IUpdatable* component188;
    IUpdatable* component192;
    IUpdatable* component196;
    IUpdatable* component200;
    IUpdatable* component204;
};

void CHudManager::unregUpdatableComponents()
{
    Application* app = Application::GetInstance();
    app->UnRegisterForUpdate(component156);
    app->UnRegisterForUpdate(component160);
    app->UnRegisterForUpdate(component164);
    app->UnRegisterForUpdate(component168);
    app->UnRegisterForUpdate(component172);
    app->UnRegisterForUpdate(component180);
    app->UnRegisterForUpdate(component188);
    app->UnRegisterForUpdate(component176);
    app->UnRegisterForUpdate(component192);
    app->UnRegisterForUpdate(component136);
    app->UnRegisterForUpdate(component140);
    app->UnRegisterForUpdate(component132);
    app->UnRegisterForUpdate(component148);
    app->UnRegisterForUpdate(component196);
    app->UnRegisterForUpdate(component204);
    app->UnRegisterForUpdate(component200);
}
