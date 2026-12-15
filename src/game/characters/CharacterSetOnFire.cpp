// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot and field names are provisional.

class Character;

struct TimerDispatch {
    void* unknown0[4];
    int (*getTime)(void*); // +16
};
struct MiamiTimer {
    const TimerDispatch* dispatch;
};
struct MiamiDevice {
    unsigned char unknown0[0x20];
    MiamiTimer* timer; // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    MiamiDevice* device; // +0x179bc
};

struct SceneNodeView {
    unsigned char unknown0[0x11c];
    unsigned int flags; // +284
};

struct CharacterDispatch {
    void* unknown0[34];
    bool (*isDead)(Character*); // +136
};

class Character {
public:
    void setOnFire();
    void showFireSplash();
    void shout(int id);

private:
    bool isVisible() const
    {
        return sceneNode && (sceneNode->flags & 1);
    }

    static int currentTime()
    {
        MiamiTimer* timer = Application::GetInstance()->device->timer;
        return timer->dispatch->getTime(timer);
    }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x10 - 0x4];
    SceneNodeView* sceneNode;    // +16
    unsigned char unknown20[0x6e4 - 0x14];
    bool onFire;                 // +1764
    bool burning;                // +1765
    unsigned char unknown1766[2];
    int fireStartTime;           // +1768
    int fireTime;                // +1772
};

void Character::setOnFire()
{
    if (isVisible()) {
        onFire = true;
        showFireSplash();
        fireStartTime = currentTime();
        fireTime = currentTime();
        burning = true;
        if (!dispatch->isDead(this))
            shout(15);
    }
}
