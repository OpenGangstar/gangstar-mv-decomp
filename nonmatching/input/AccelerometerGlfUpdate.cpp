// Reconstructed from Miami retail assembly. On desktop glf builds the
// accelerometer is emulated: while keyboard flag bit 0 (+434) is held the
// mouse position (+130/+132, scaled by the screen scale factors) is mapped to
// a tilt in [-1, 1] around the 480x320 screen centre; bit 1 forces a level
// sample through the base class, otherwise the virtual moved() gets zeros.

namespace glf {
struct Keyboard {
    unsigned char unobserved0[434];
    unsigned char emulationKeys;  // +434
};

struct Mouse {
    unsigned char unobserved0[130];
    short x;  // +130
    short y;  // +132
};

class InputManager {
public:
    Keyboard* GetKeyboard(unsigned int index);
    Mouse* GetMouse(unsigned int index);
};
}  // namespace glf

class Application {
public:
    static Application* GetInstance();
    void GetScreenScaleFactors(float& x, float& y) const;
};

class AccelerometerBase {
public:
    virtual ~AccelerometerBase();
    virtual void update(double elapsed);
    virtual void moved(float x, float y, float z);
};

class AccelerometerGlf : public AccelerometerBase {
public:
    virtual void update(double elapsed);

private:
    unsigned char unobserved4[72];
    glf::InputManager* inputManager;  // +76
};

void AccelerometerGlf::update(double elapsed)
{
    Application* application = Application::GetInstance();
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    application->GetScreenScaleFactors(scaleX, scaleY);
    glf::Keyboard* keyboard = inputManager->GetKeyboard(0);
    if (keyboard->emulationKeys & 1) {
        glf::Mouse* mouse = inputManager->GetMouse(0);
        float x = static_cast<float>(static_cast<short>(mouse->x / scaleX) - 240) / 240.0f;
        float y = static_cast<float>(static_cast<short>(mouse->y / scaleY) - 160) / 160.0f;
        AccelerometerBase::moved(x, y, 0.0f);
    } else if (keyboard->emulationKeys & 2) {
        AccelerometerBase::moved(0.0f, 0.0f, 0.0f);
    } else {
        moved(0.0f, 0.0f, 0.0f);
    }
    AccelerometerBase::update(elapsed);
}
