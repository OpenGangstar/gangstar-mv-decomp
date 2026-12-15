// Reconstructed from Miami retail assembly (no WCH counterpart).
// The control manager is reached through Application at +0x179e4.

class LevelObject;

class CControlManager {
public:
    LevelObject* getTarget() const;
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179e4];
    CControlManager* controlManager;    // +0x179e4
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
};

class DebugProfile {
public:
    void activate();
    void deactivate();

protected:
    unsigned char unknown00[0x0c];
};

class DP_Driving : public DebugProfile {
public:
    void activate();
    void deactivate();

private:
    LevelObject* vehicle;   // +0x0c
    int selection;          // +0x10
};

void DP_Driving::deactivate()
{
    vehicle = 0;
    DebugProfile::deactivate();
}

void DP_Driving::activate()
{
    LevelObject* target = Application::GetInstance()->controlManager->getTarget();
    if (target && GameObjectManager::isVehicle(target))
        vehicle = target;
    selection = -1;
    DebugProfile::activate();
}
