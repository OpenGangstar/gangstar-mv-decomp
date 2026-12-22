// Reconstructed from Miami retail assembly.
// Application::_Update ticks the registered updatables, the state machine
// and the menus, and keeps the periodic FPS and memory statistics timers.

extern "C" int sprintf(char* buffer, const char* format, ...);

extern bool g_printFps;
extern bool g_printMem;
extern int gUpdateTime;

void PrintMemStats();

namespace glitch {
namespace os {

class Timer {
public:
    static unsigned int getMicroSeconds();
};

}

namespace video {

class IVideoDriver {
public:
    int getFPS() const;
    int getPrimitiveCountDrawn(unsigned int index) const;
    int getDrawCallCount() const;
    int getDrawCall2DCount() const;
};

}
}

class IUpdatable {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void update(double dt);         // +0x08
};

class StateMachine : public IUpdatable {
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void update(StateMachine* stateMachine);
};

class DeviceTimer {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual int getTime();                  // +0x0c
};

class Device {
public:
    unsigned char unknown00[16];
    glitch::video::IVideoDriver* videoDriver; // +16
    unsigned char unknown14[12];
    DeviceTimer* timer;                     // +32
};

struct ListNodeBase {
    ListNodeBase* next;
    ListNodeBase* prev;
};

struct UpdatableNode : ListNodeBase {
    IUpdatable* updatable;
};

struct UpdatableIterator {
    ListNodeBase* node;

    explicit UpdatableIterator(ListNodeBase* n) : node(n) {}
    IUpdatable* operator*() const { return static_cast<UpdatableNode*>(node)->updatable; }
    UpdatableIterator& operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator==(const UpdatableIterator& other) const { return node == other.node; }
    bool operator!=(const UpdatableIterator& other) const { return !(*this == other); }
};

struct UpdatableList {
    ListNodeBase head;

    UpdatableIterator begin() { return UpdatableIterator(head.next); }
    UpdatableIterator end() { return UpdatableIterator(&head); }
};

namespace glf {

class App {
public:
    virtual ~App();

private:
    unsigned char unknown00004[0x17998 - 4];
};

}

class Application : public glf::App {
public:
    void _Update(int dt);

private:
    int unknown17998;
    UpdatableList updatables;               // +0x1799c
    unsigned char unknown179a4[0x179bc - 0x179a4];
    Device* device;                         // +0x179bc
    unsigned char unknown179c0[0x179dc - 0x179c0];
    StateMachine* stateMachine;             // +0x179dc
};

void Application::_Update(int dt)
{
    unsigned int start = glitch::os::Timer::getMicroSeconds();
    for (UpdatableIterator it = updatables.begin(); it != updatables.end(); ++it)
        (*it)->update(dt);
    stateMachine->update(dt);
    MenuManager::getInstance()->update(stateMachine);

    glitch::video::IVideoDriver* driver = device->videoDriver;

    static int fps_time = device->timer->getTime();
    int now = device->timer->getTime();
    if (now - fps_time > 2000) {
        fps_time = now;
        if (g_printFps) {
            driver->getFPS();
            driver->getPrimitiveCountDrawn(0);
            driver->getDrawCallCount();
            driver->getDrawCall2DCount();
        }
    }

    static int mem_time = device->timer->getTime();
    now = device->timer->getTime();
    if (now - mem_time > 4000) {
        mem_time = now;
        if (g_printMem)
            PrintMemStats();
    }

    gUpdateTime += glitch::os::Timer::getMicroSeconds() - start;

    char* text = new char[100];
    sprintf(text, "-----------FPS:%d", driver->getFPS());
    delete text;
}
