// Reconstructed from Miami retail assembly.
// Empty Miami state hooks and Application profiling/orientation stubs.
class StateMachine;
namespace glf { enum Orientation { OrientationUnknown }; }

class GSIGP {
public:
    void ctor(const StateMachine*);
    void update(StateMachine*);
    void draw(const StateMachine*);
};

void GSIGP::ctor(const StateMachine*)
{
}

void GSIGP::update(StateMachine*)
{
}

void GSIGP::draw(const StateMachine*)
{
}

class GSMinisave {
public:
    void draw(const StateMachine*);
    void draw2d(const StateMachine*);
};

void GSMinisave::draw(const StateMachine*)
{
}

void GSMinisave::draw2d(const StateMachine*)
{
}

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
