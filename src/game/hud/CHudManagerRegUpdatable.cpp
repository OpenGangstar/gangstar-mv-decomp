// Adapted from pinned WCH CHudManager.cpp at
// 69988911f45f44aa0abe5305ed57be7161e1d984; MIT notice in ../rendering/WCH-LICENSE.txt.
// Only observed pointer offsets are declared; this is not a complete manager layout.
class IUpdatable;
class Application {
public:
    static Application* GetInstance();
    void RegisterForUpdate(IUpdatable*);
};

class CHudManager {
public:
    void regUpdatableComponents();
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

void CHudManager::regUpdatableComponents()
{
    Application* app = Application::GetInstance();
    app->RegisterForUpdate(component156);
    app->RegisterForUpdate(component160);
    app->RegisterForUpdate(component164);
    app->RegisterForUpdate(component168);
    app->RegisterForUpdate(component172);
    app->RegisterForUpdate(component180);
    app->RegisterForUpdate(component188);
    app->RegisterForUpdate(component176);
    app->RegisterForUpdate(component192);
    app->RegisterForUpdate(component136);
    app->RegisterForUpdate(component140);
    app->RegisterForUpdate(component132);
    app->RegisterForUpdate(component148);
    app->RegisterForUpdate(component196);
    app->RegisterForUpdate(component204);
    app->RegisterForUpdate(component200);
}
