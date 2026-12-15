// Reconstructed from Miami retail assembly.
// Control handler hooks that defer to CameraManager. Declared non-virtual
// here; the retail methods are virtual.
class CameraManager {
public:
    static CameraManager* getInstance();
    bool hasEntered() const;
    void updateUpVector(float elapsed);
};

class DrivingControlHandler { public: void exit(); };
class OnFootControlHandler { public: bool entering(); };
class SniperControlHandler { public: bool entering(); };

void DrivingControlHandler::exit()
{
    CameraManager::getInstance()->updateUpVector(0.0f);
}

bool OnFootControlHandler::entering()
{
    return CameraManager::getInstance()->hasEntered();
}

bool SniperControlHandler::entering()
{
    return CameraManager::getInstance()->hasEntered();
}
