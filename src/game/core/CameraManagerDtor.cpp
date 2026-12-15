// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.
// Miami's CameraManager owns its five camera objects and deletes them in
// slot order. The camera destructors are called directly (no virtual delete).

void operator delete(void*) throw();

class FollowCamera { public: ~FollowCamera(); };
class VehicleCamera { public: ~VehicleCamera(); };
class FlyingCamera { public: ~FlyingCamera(); };
class FPSCamera { public: ~FPSCamera(); };
class DebugCamera { public: ~DebugCamera(); };

class CameraManager {
public:
    ~CameraManager();

    unsigned char unknown0[12];
    FollowCamera* followCamera;     // +0x0c
    VehicleCamera* vehicleCamera;   // +0x10
    FlyingCamera* flyingCamera;     // +0x14
    FPSCamera* fpsCamera;           // +0x18
    DebugCamera* debugCamera;       // +0x1c
};

CameraManager::~CameraManager()
{
    delete followCamera;
    delete vehicleCamera;
    delete flyingCamera;
    delete fpsCamera;
    delete debugCamera;
}
