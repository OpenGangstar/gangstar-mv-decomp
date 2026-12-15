// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/app/Application.cpp:36. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. The device pointer at +0x179bc and draw-all flag at
// +0x17a00 are observed in Miami. GetScreenDimensions reads the last entry of
// a driver-owned pointer array (end pointer at driver +204); the entry's
// width/height at +12/+16 are observed, their glitch type is not established.
struct ScreenSize {
    int Width;
    int Height;
};

struct ScreenTarget {
    unsigned char unknown0[12];
    ScreenSize size; // +12
};

struct VideoDriver {
    unsigned char unknown0[204];
    ScreenTarget** targetsEnd; // +204
};

struct Device {
    unsigned char unknown0[16];
    VideoDriver* driver; // +16
};

class Application {
public:
    void InitIPhoneFileSystem();
    void GetScreenDimensions(int& width, int& height) const;
    void SetDrawAll(bool drawAll);

private:
    unsigned char unknown0[0x179bc];
    Device* device;                        // +0x179bc
    unsigned char unknown179c0[0x17a00 - 0x179c0];
    bool drawAll;                          // +0x17a00
};

void Application::InitIPhoneFileSystem()
{
}

void Application::GetScreenDimensions(int& width, int& height) const
{
    // The size is copied by value, as with WCH's getScreenSize() result.
    const ScreenSize size = device->driver->targetsEnd[-1]->size;
    width = size.Width;
    height = size.Height;
}

void Application::SetDrawAll(bool value)
{
    drawAll = value;
}
