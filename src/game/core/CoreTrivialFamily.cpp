// Reconstructed from Miami retail assembly: empty debug hooks, the profiler
// scope record (four words) and SceneCamera's land-only water query.

class MyProfilerScope {
public:
    MyProfilerScope(const char* name, const char* file, const char* function, unsigned int line);
    ~MyProfilerScope();

private:
    const char* name;      // +0
    const char* file;      // +4
    const char* function;  // +8
    unsigned int line;     // +12
};

MyProfilerScope::MyProfilerScope(const char* scopeName, const char* scopeFile, const char* scopeFunction, unsigned int scopeLine)
    : name(scopeName), file(scopeFile), function(scopeFunction), line(scopeLine)
{
}

MyProfilerScope::~MyProfilerScope()
{
}

class DebugConsole {
public:
    ~DebugConsole();
};

DebugConsole::~DebugConsole()
{
}

namespace glitch {
namespace video {
class IVideoDriver;
}

struct SEvent {
    struct SKeyInput {
        wchar_t Char;
        int Key;
        bool PressedDown : 1;
        bool Shift : 1;
        bool Control : 1;
    };
};
}  // namespace glitch

class DebugProfile {
public:
    void activate();
    void deactivate();
    void showHelp();
    void onKeyboardInput(glitch::SEvent::SKeyInput input);
    void draw(glitch::video::IVideoDriver* driver);
    void draw2D(glitch::video::IVideoDriver* driver);

private:
    void* vtable;
    bool active;  // +4
};

void DebugProfile::activate()
{
    active = true;
}

void DebugProfile::deactivate()
{
    active = false;
}

void DebugProfile::showHelp()
{
}

void DebugProfile::onKeyboardInput(glitch::SEvent::SKeyInput)
{
}

void DebugProfile::draw(glitch::video::IVideoDriver*)
{
}

void DebugProfile::draw2D(glitch::video::IVideoDriver*)
{
}

class SceneCamera {
public:
    bool isOnWater() const;
};

bool SceneCamera::isOnWater() const
{
    return false;
}
