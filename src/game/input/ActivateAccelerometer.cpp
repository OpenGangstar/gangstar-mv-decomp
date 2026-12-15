// Reconstructed from Miami retail assembly. The accelerometer is sampled at
// 30 Hz (interval 1/30 s).

namespace glf {
class InputManager {
public:
    void EnableAccelerometer(bool enable, float interval);
};

class App {
public:
    InputManager* GetInputMgr();
};
}  // namespace glf

class Application : public glf::App {
public:
    static Application* GetInstance();
};

void activateAccelerometer(bool enable)
{
    Application::GetInstance()->GetInputMgr()->EnableAccelerometer(enable, 1.0f / 30.0f);
}
