// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/core/FPSCamera.cpp:83. See src/game/world/WCH-LICENSE.txt.
// Miami resets the sniping zoom state in place instead of calling the
// control manager, then restores the 50 degree field of view.

class CameraManager {
public:
    static CameraManager* getInstance();
    void setFOV(float degrees);
};

class FPSCamera {
public:
    void exit();

    unsigned char unknown0[0x20];
    bool entered;           // +0x20
    unsigned char unknown33[0x0f];
    float unknown48;        // +0x30
    float unknown52;        // +0x34
    float unknown56;        // +0x38
    float unknown60;        // +0x3c
    float fov;              // +0x40
    float zoomStep;         // +0x44
};

void FPSCamera::exit()
{
    const int zero = 0;
    *reinterpret_cast<int*>(&unknown52) = zero;
    fov = 50.0f;
    zoomStep = 0.1f;
    *reinterpret_cast<int*>(&unknown56) = zero;
    *reinterpret_cast<int*>(&unknown60) = zero;
    *reinterpret_cast<int*>(&unknown48) = zero;
    CameraManager::getInstance()->setFOV(50.0f);
    entered = zero;
}
