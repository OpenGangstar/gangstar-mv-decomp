// Reconstructed from Miami retail assembly. The glf variant ignores the
// incoming sample and reads gamepad 0's accelerometer (+64/+68/+72) when the
// input manager has it enabled, negated like the iPhone variant.

namespace glf {
struct Gamepad {
    unsigned char unobserved0[64];
    float accelX;  // +64
    float accelY;  // +68
    float accelZ;  // +72
};

class InputManager {
public:
    bool IsAccelerometerEnabled() const;
    Gamepad* GetGamepad(unsigned int index);
};
}  // namespace glf

class AccelerometerBase {
public:
    void moved(float x, float y, float z);
};

class AccelerometerGlf : public AccelerometerBase {
public:
    void moved(float x, float y, float z);

private:
    unsigned char unobserved0[76];
    glf::InputManager* inputManager;  // +76
};

void AccelerometerGlf::moved(float, float, float)
{
    if (inputManager->IsAccelerometerEnabled()) {
        glf::Gamepad* pad = inputManager->GetGamepad(0);
        AccelerometerBase::moved(-pad->accelX, -pad->accelY, -pad->accelZ);
    }
}
