// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; field names are provisional.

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

class Character {
public:
    bool canBurst() const;
    bool isInAVehicle() const;

private:
    static unsigned int currentTime()
    {
        MiamiTimer* timer = Application::GetInstance()->device->timer;
        return timer->dispatch->getTime(timer);
    }

    const void* dispatch;
    unsigned char unknown4[0x690 - 0x4];
    int burstStartTime;            // +1680
    unsigned char unknown1684[0x6bc - 0x694];
    int burstDelay;                // +1724
    unsigned char unknown1728[0x6c0 - 0x6c0];
    int burstDuration;             // +1728
};

bool Character::canBurst() const
{
    unsigned int now = currentTime();
    if (!burstStartTime || now < static_cast<unsigned int>(burstStartTime + burstDelay))
        return true;
    int multiplier = isInAVehicle() ? 5 : 1;
    return static_cast<unsigned int>(burstDelay + burstStartTime + multiplier * burstDuration) < now;
}
