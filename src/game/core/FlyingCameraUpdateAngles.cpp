// Reconstructed from Miami retail assembly. Touch drags are converted to a
// percentage of the current render target (width +12, height +16; the x drag
// is measured against the height because the view is rotated) and then to
// yaw (+120) and pitch (+124) speeds.

struct RenderTarget {
    unsigned char unobserved0[12];
    int width;   // +12
    int height;  // +16
};

struct VideoDriver {
    unsigned char unobserved0[200];
    RenderTarget** targetsBegin;  // +200
    RenderTarget** targetsEnd;    // +204

    RenderTarget* currentTarget() const { return targetsEnd[-1]; }
};

struct Device {
    unsigned char unobserved0[16];
    VideoDriver* driver;  // +16
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179bc];
    Device* device;  // +0x179bc
};

class FlyingCamera {
public:
    void updateAngles(int x, int y);

private:
    unsigned char unobserved0[120];
    float yawSpeed;    // +120
    float pitchSpeed;  // +124
};

void FlyingCamera::updateAngles(int x, int y)
{
    RenderTarget* target = Application::GetInstance()->device->driver->currentTarget();
    float relativeY = static_cast<float>(y) / static_cast<float>(target->width) * 100.0f;
    float relativeX = static_cast<float>(x) / static_cast<float>(target->height) * 100.0f;
    yawSpeed = relativeX * 1000.0f / 1000.0f;
    pitchSpeed = relativeY * -600.0f / 1000.0f;
}
