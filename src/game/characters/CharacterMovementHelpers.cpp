// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
}
}

class Path {
public:
    bool getWaypoint(int index, glitch::core::vector3d<float>& position) const;
};

class Vehicle {
public:
    void accelerate(float value);
};

struct TimerDispatch {
    void* unknown0[4];
    unsigned int (*getTime)(void*); // +16
};
struct MiamiTimer {
    const TimerDispatch* dispatch;
};
struct MiamiDevice {
    unsigned char unknown0[0x20];
    MiamiTimer* timer; // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    MiamiDevice* device; // +0x179bc
};

class Character {
public:
    bool currentWaypoint(glitch::core::vector3d<float>& position);
    void fallDown();
    void sail();

private:
    static unsigned int currentTime()
    {
        MiamiTimer* timer = Application::GetInstance()->device->timer;
        return timer->dispatch->getTime(timer);
    }

    const void* dispatch;
    unsigned char unknown4[0x49c - 0x4];
    int maneuver;                  // +1180
    unsigned char unknown1184[0x558 - 0x4a0];
    Vehicle* vehicle;              // +1368
    unsigned char unknown1372[0x584 - 0x55c];
    unsigned int movementFlags;    // +1412
    unsigned char unknown1416[0x5a6 - 0x588];
    bool fallen;                   // +1446
    unsigned char unknown1447[0x5ac - 0x5a7];
    unsigned int fallTime;         // +1452
    unsigned char unknown1456[0x5e0 - 0x5b0];
    const Path* followPath;        // +1504
    unsigned char unknown1508[0x5ec - 0x5e4];
    int waypointIndex;             // +1516
};

bool Character::currentWaypoint(glitch::core::vector3d<float>& position)
{
    if (followPath)
        return followPath->getWaypoint(waypointIndex, position);
    return false;
}

void Character::fallDown()
{
    if (!fallTime) {
        fallTime = currentTime();
        fallen = true;
    }
}

void Character::sail()
{
    if (maneuver != 4)
        vehicle->accelerate((movementFlags & 4) ? 1.0f : 0.5f);
}
