// Constructors and destructors of Miami input classes.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/AccelerometerBase.cpp/.h, IControlHandler.h, the
// C*ControlHandler/SniperControlHandler files and src/game/core/FrameInterfaces.h.
// The Android, Glf and IPhone accelerometer structors are reconstructed from
// Miami retail assembly.
// Reference license retained in ../rendering/WCH-LICENSE.txt.

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
};

class AccelerometerBase : public IUpdatable {
public:
    AccelerometerBase();
    virtual void update(double elapsed);
    virtual ~AccelerometerBase();
    virtual void moved(float x, float y, float z);
    void clear();
private:
    void _calcAngles();
    float x;
    float y;
    float z;
    float baselineX;
    float baselineY;
    float baselineZ;
    float minX;
    float minY;
    float minZ;
    float maxX;
    float maxY;
    float maxZ;
    float angleX;
    float curX;
    float angleY;
    float curY;
    float angleZ;
    float curZ;
};

AccelerometerBase::AccelerometerBase()
{
    x = y = z = 0.0f;
    angleX = angleY = angleZ = 0.0f;
    _calcAngles();
    clear();
}

AccelerometerBase::~AccelerometerBase()
{
}

namespace glf {
class InputManager;
}

// Platform accelerometers. update() is declared ahead of each destructor so
// the class vtables stay external to this translation unit.
class AccelerometerAndroid : public AccelerometerBase {
public:
    AccelerometerAndroid();
    virtual void update(double elapsed);
    virtual ~AccelerometerAndroid();
};

class AccelerometerGlf : public AccelerometerBase {
public:
    AccelerometerGlf(glf::InputManager& inputManager);
    virtual void update(double elapsed);
    virtual ~AccelerometerGlf();

private:
    glf::InputManager& inputManager;
};

class AccelerometerIPhone : public AccelerometerBase {
public:
    AccelerometerIPhone();
    virtual void update(double elapsed);
    virtual ~AccelerometerIPhone();
};

AccelerometerAndroid::~AccelerometerAndroid()
{
}

AccelerometerAndroid::AccelerometerAndroid()
{
}

AccelerometerGlf::~AccelerometerGlf()
{
}

AccelerometerGlf::AccelerometerGlf(glf::InputManager& inputManager) : inputManager(inputManager)
{
}

AccelerometerIPhone::~AccelerometerIPhone()
{
}

AccelerometerIPhone::AccelerometerIPhone()
{
}

class IEvent;
class EventManager;

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent* event, const EventManager* manager) = 0;
};

// Miami clears the word at +4 before each handler deactivates itself.
class IControlHandler : public IEventReceiver {
public:
    virtual ~IControlHandler() {}
    virtual void activate() = 0;
    virtual void deactivate() = 0;
    virtual void releaseKeyboardKeys() = 0;
protected:
    int active;  // +4
};

class OnFootControlHandler : public IControlHandler {
public:
    OnFootControlHandler();
    virtual void onEvent(const IEvent* event, const EventManager* manager);
    virtual ~OnFootControlHandler();
    virtual void activate();
    virtual void deactivate();
    virtual void releaseKeyboardKeys();
private:
    float unknown8;
    int unknown12;
};

OnFootControlHandler::OnFootControlHandler() : unknown8(0.0f), unknown12(0)
{
}

OnFootControlHandler::~OnFootControlHandler()
{
    active = 0;
    OnFootControlHandler::deactivate();
}

class DrivingControlHandler : public IControlHandler {
public:
    DrivingControlHandler();
    virtual void onEvent(const IEvent* event, const EventManager* manager);
    virtual ~DrivingControlHandler();
    virtual void activate();
    virtual void deactivate();
    virtual void releaseKeyboardKeys();
private:
    int unknown8;
    int unknown12;
    int unknown16;
    int unknown20;
    int unknown24;
    int unknown28;
    int unknown32;
};

DrivingControlHandler::DrivingControlHandler()
    : unknown12(0), unknown16(0), unknown20(0), unknown24(0), unknown28(0), unknown32(0)
{
}

DrivingControlHandler::~DrivingControlHandler()
{
    active = 0;
    DrivingControlHandler::deactivate();
}

class FlyingControlHandler : public IControlHandler {
public:
    FlyingControlHandler();
    virtual void onEvent(const IEvent* event, const EventManager* manager);
    virtual ~FlyingControlHandler();
    virtual void activate();
    virtual void deactivate();
    virtual void releaseKeyboardKeys();
private:
    int unknown8;
    int unknown12;
    int unknown16;
    int unknown20;
    int unknown24;
    int unknown28;
    int unknown32;
};

FlyingControlHandler::FlyingControlHandler()
    : unknown12(0), unknown16(0), unknown20(0), unknown24(0), unknown28(0), unknown32(0)
{
}

FlyingControlHandler::~FlyingControlHandler()
{
    active = 0;
    FlyingControlHandler::deactivate();
}

class SniperControlHandler : public IControlHandler {
public:
    SniperControlHandler();
    virtual void onEvent(const IEvent* event, const EventManager* manager);
    virtual ~SniperControlHandler();
    virtual void activate();
    virtual void deactivate();
    virtual void releaseKeyboardKeys();
};

SniperControlHandler::SniperControlHandler()
{
}

SniperControlHandler::~SniperControlHandler()
{
    active = 0;
    SniperControlHandler::deactivate();
}

// Events are header-only: their destructors and getEventID are WEAK and are
// emitted through the vtable of each function that raises the event.
class IEvent {
public:
    explicit IEvent(int eventId) : id(eventId) {}
    virtual ~IEvent() {}
    virtual int getEventID() const { return id; }
protected:
    int id;  // +4
};

class EventManager {
public:
    static EventManager* s_eventManager;
    void raise(const IEvent& event);
};

class EvAcceleration : public IEvent {
public:
    EvAcceleration(float accelX, float accelY, float accelZ)
        : IEvent(6), x(accelX), y(accelY), z(accelZ) {}
    float x;
    float y;
    float z;
};

void AccelerometerBase::moved(float sampleX, float sampleY, float sampleZ)
{
    x = sampleX;
    y = sampleY;
    z = sampleZ;
    minX = *(sampleX < minX ? &sampleX : &minX);
    maxX = *(sampleX > maxX ? &sampleX : &maxX);
    minY = *(sampleY < minY ? &sampleY : &minY);
    maxY = *(sampleY > maxY ? &sampleY : &maxY);
    minZ = *(sampleZ < minZ ? &sampleZ : &minZ);
    maxZ = *(sampleZ > maxZ ? &sampleZ : &maxZ);
    _calcAngles();
    EventManager::s_eventManager->raise(EvAcceleration(x, y, z));
}
