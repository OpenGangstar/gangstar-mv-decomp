// Reconstructed from Miami retail assembly.

namespace glitch {
namespace video {
enum E_ORIENTATION {
    EOO_0,
    EOO_1,
    EOO_2,
    EOO_3
};

class IVideoDriver {
public:
    void setOrientation(E_ORIENTATION orientation);
};
}
}

class ITimer {
public:
    virtual ~ITimer();
    virtual void unknownVirtual2();
    virtual unsigned int getTime();     // slot 3
};

struct DeviceContext {
    unsigned char unknown0[16];
    glitch::video::IVideoDriver* driver;    // +16
    unsigned char unknown20[12];
    ITimer* timer;                          // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    DeviceContext* device;                  // +0x179bc
};

class TouchScreenBase {
public:
    void clear();
    static TouchScreenBase* s_touchScreenBase;
};

class StateMachine;

class GS3DStuff {
public:
    static void SetCurrentOrientation(glitch::video::E_ORIENTATION orientation);
    void wakeup(const StateMachine* machine);
    void resume(const StateMachine* machine);

    static int s_orientation;
    static unsigned int s_lastTime;
};

void GS3DStuff::SetCurrentOrientation(glitch::video::E_ORIENTATION orientation)
{
    s_orientation = orientation;
    Application::GetInstance()->device->driver->setOrientation(
        s_orientation == glitch::video::EOO_3 ? glitch::video::EOO_0 : glitch::video::EOO_2);
}

void GS3DStuff::wakeup(const StateMachine*)
{
    s_lastTime = Application::GetInstance()->device->timer->getTime() - 1;
    TouchScreenBase::s_touchScreenBase->clear();
}

void GS3DStuff::resume(const StateMachine*)
{
    s_lastTime = Application::GetInstance()->device->timer->getTime() - 1;
    TouchScreenBase::s_touchScreenBase->clear();
}
