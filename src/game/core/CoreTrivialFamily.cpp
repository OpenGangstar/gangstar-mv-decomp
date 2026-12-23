// Reconstructed from Miami retail assembly: the profiler scope record (four
// words) and the debug console's empty destructor.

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

// The DebugProfile hooks are defined in DebugProfile.cpp (their retail TU).

// SceneCamera::isOnWater is defined in SceneCamera.cpp (its retail TU).
