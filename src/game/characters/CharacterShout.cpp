// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot and field names are provisional.

struct TimerDispatch {
    void* unknown0[4];
    unsigned int (*getTime)(void*); // +16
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

class Character;
struct CharacterDispatch {
    void* unknown0[51];
    int (*playShout)(Character*, int); // +204
};

class Character {
public:
    int shout(int id);

private:
    static unsigned int currentTime()
    {
        MiamiTimer* timer = Application::GetInstance()->device->timer;
        return timer->dispatch->getTime(timer);
    }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x69c - 0x4];
    unsigned int lastShoutTime; // +1692
};

int Character::shout(int id)
{
    MiamiTimer* timer = Application::GetInstance()->device->timer;
    unsigned int now = timer->dispatch->getTime(timer);
    if (now < lastShoutTime + 2000)
        return 0;
    int result = dispatch->playShout(this, id);
    lastShoutTime = now;
    return result;
}
