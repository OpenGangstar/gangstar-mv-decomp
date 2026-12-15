// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/VehicleCamera.cpp:29. See src/game/world/WCH-LICENSE.txt.

class Vehicle {
public:
    void onCameraEnter();
};

class VehicleCamera {
public:
    void enter();

    void* vtable;
    Vehicle* vehicle;           // +0x04
    unsigned char unknown8[0x50];
    bool entered;               // +0x58
};

void VehicleCamera::enter()
{
    if (!entered) {
        vehicle->onCameraEnter();
        entered = true;
    }
}
