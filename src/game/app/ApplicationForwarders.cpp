// Reconstructed from Miami retail assembly.
// Application entry helpers that forward to shared initialisation and sound code.

namespace glitch {
class IDevice;
namespace core {
template <class T> struct position2d {
    T X;
    T Y;
};
}
}

class SoundManager {
public:
    static SoundManager* getInstance();
    void stopAllSounds(int unknown);
};

extern "C" void appDestroy();

class Application {
public:
    void Init(glitch::IDevice* device);
    void InitWin32(glitch::IDevice* device);
    void GetScreenDimensions(int& width, int& height) const;
    void getScreenCenter(glitch::core::position2d<int>& center) const;
    void ExitApplication();
};

void Application::InitWin32(glitch::IDevice* device)
{
    Init(device);
}

void Application::getScreenCenter(glitch::core::position2d<int>& center) const
{
    int width;
    int height;
    GetScreenDimensions(width, height);
    center.X = width >> 1;
    center.Y = height >> 1;
}

void Application::ExitApplication()
{
    SoundManager::getInstance()->stopAllSounds(0);
    appDestroy();
}
