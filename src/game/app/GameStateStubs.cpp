// Reconstructed from Miami retail assembly.
// Empty Miami state hooks and Application profiling/orientation stubs.
class StateMachine;
namespace glf { enum Orientation { OrientationUnknown }; }

class Application {
public:
    void BeginProfilerEvent(const char* name);
    void EndProfilerEvent();
    void SetOrientation(glf::Orientation orientation);
};

void Application::BeginProfilerEvent(const char*)
{
}

void Application::EndProfilerEvent()
{
}

void Application::SetOrientation(glf::Orientation)
{
}
