// Reconstructed from Miami retail assembly. The timer is the device timer
// reached through Application (+0x179bc device, +0x20 timer, slot 4).

class ITimer {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual unsigned int getRealTime() const;   // +16
};

struct Device {
    unsigned char unknown00[0x20];
    ITimer* timer;                              // +0x20
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179bc];
    Device* device;                             // +0x179bc
};

class Molotov {
public:
    void startTimer();

private:
    unsigned char unknown00[0x5c];
    unsigned int timerStart;                    // +0x5c
};

void Molotov::startTimer()
{
    timerStart = Application::GetInstance()->device->timer->getRealTime();
}
