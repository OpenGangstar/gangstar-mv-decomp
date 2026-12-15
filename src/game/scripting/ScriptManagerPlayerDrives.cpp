// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/scripting/ScriptManager.cpp:1659. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Miami calls hideCarName where WCH inlines the
// equivalent reset; offsets are observed in the Miami body.
class AnimObject {
public:
    void SetAnim(int animation);
};

class Vehicle {
public:
    unsigned char unknown0[460];
    int vehicleIndex; // +460
};

class ScriptManager {
public:
    bool isInCinematic() const;
    void hideCarName();
    void playerDrives(Vehicle* vehicle);

private:
    unsigned char unknown0[40];
    AnimObject* vehicleNameAnimation; // +40
    unsigned char unknown44[8];
    int vehicleNameTimer;             // +52
};

void ScriptManager::playerDrives(Vehicle* vehicle)
{
    if (!vehicle || isInCinematic()) {
        hideCarName();
        vehicleNameTimer = 0;
    } else if (vehicle->vehicleIndex != -1) {
        vehicleNameAnimation->SetAnim(25);
        vehicleNameTimer = 3000;
    }
}
