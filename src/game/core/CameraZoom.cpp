// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.
// FPSCamera::zoom(float) moved to the FPSCamera.cpp translation unit.

class CameraManager {
public:
    static CameraManager* getInstance();
    void setFOV(float degrees);
};

class DebugCamera {
public:
    void zoom(float fov);
    void incVerticalAngle(float delta);

    unsigned char unknown0[0x2c];
    float verticalAngle;        // +0x2c
};

void DebugCamera::incVerticalAngle(float delta)
{
    verticalAngle += delta;
}

void DebugCamera::zoom(float fov)
{
    CameraManager::getInstance()->setFOV(fov);
}
