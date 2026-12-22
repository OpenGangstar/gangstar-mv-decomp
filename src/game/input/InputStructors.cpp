// Constructors and destructors of Miami input classes.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/AccelerometerBase.cpp/.h, IControlHandler.h, the
// C*ControlHandler/SniperControlHandler files and src/game/core/FrameInterfaces.h.
// The Android and IPhone accelerometer structors are reconstructed from
// Miami retail assembly. The AccelerometerBase, AccelerometerGlf and
// EvAcceleration members moved to the AccelerometerBase.cpp TU unit.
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

// Platform accelerometers. update() is declared ahead of each destructor so
// the class vtables stay external to this translation unit.
class AccelerometerAndroid : public AccelerometerBase {
public:
    AccelerometerAndroid();
    virtual void update(double elapsed);
    virtual ~AccelerometerAndroid();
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

}
