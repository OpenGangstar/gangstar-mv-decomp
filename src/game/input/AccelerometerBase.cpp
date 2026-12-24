// AccelerometerBase.cpp: one source for the retail translation unit AccelerometerBase.cpp
// (STT_FILE #16252), verified in got-tools per-TU mode (miami_tu_v1). It merges the former
// units accelerometer-base-clear (AccelerometerBase.cpp), accelerometer-base-trace,
// accelerometer-glf-moved, and the AccelerometerBase/AccelerometerGlf/EvAcceleration parts of
// accelerometer-platform-forwarders and input-structors.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/AccelerometerBase.cpp and AccelerometerBase.h.
// Reference license retained in ../rendering/WCH-LICENSE.txt.
// _calcAngles follows the reference. The Glf structors, AccelerometerGlf::moved, AccelerometerGlf::update
// and _trace are reconstructed from Miami retail assembly. clear itself establishes only 32-bit bit-preserving copies; coordinate
// meanings are provisional.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

namespace glf {
struct Gamepad {
    unsigned char unobserved0[64];
    float accelX;  // +64
    float accelY;  // +68
    float accelZ;  // +72
};

// A key with its current and previous state (see Application::UpdateKeys).
struct ButtonState {
    unsigned short unknown0;
    unsigned char down : 1;                 // +2
    unsigned char previous : 1;
    unsigned char unknown3;

    bool IsDown() const { return down; }
    bool WasDown() const { return previous; }
    bool IsReleased() const { return !IsDown() && WasDown(); }
};

struct Keyboard {
    unsigned char unknown000[0x128];
    ButtonState keys[35];                   // +0x128
};

struct Mouse {
    unsigned char unknown00[130];
    short x;                                // +130
    short y;                                // +132
};

class InputManager {
public:
    bool IsAccelerometerEnabled() const;
    Gamepad* GetGamepad(unsigned int index);
    Keyboard* GetKeyboard(unsigned int index);
    Mouse* GetMouse(unsigned int index);
};
}  // namespace glf

struct Float {
    static const float EPSILON;
    static const float HALF_PI;
};
extern "C" float atan2f(float, float);
extern "C" float fabsf(float);

class Logs {
public:
    static void trace(const char* tag, const char* message);
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenScaleFactors(float& x, float& y) const;
};

// IUpdatable::update is pure in the reference. Declaring it as an out-of-line virtual
// makes it the key function, so the WEAK IUpdatable vtable and destructors (retail
// copies in StateMachine.cpp) are not emitted here; the generated code is unchanged.
class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed);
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
    void _trace(const char* message) const;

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

// update() is declared ahead of the destructor: it is the key function, so this file
// emits the AccelerometerGlf vtable.
class AccelerometerGlf : public AccelerometerBase {
public:
    AccelerometerGlf(glf::InputManager& inputManager);
    virtual void update(double elapsed);
    virtual ~AccelerometerGlf();
    virtual void moved(float x, float y, float z);

private:
    glf::InputManager& inputManager;  // +76
};

// Events are header-only: their destructors and getEventID are WEAK and are
// emitted through the vtable of each function that raises the event. The retail
// IEvent copies belong to Application.cpp, so getEventID is declared without its
// inline body here: it becomes the key function and keeps the IEvent vtable and
// destructors out of this translation unit.
class IEvent {
public:
    explicit IEvent(int eventId) : id(eventId) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;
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

AccelerometerBase::~AccelerometerBase()
{
}

void AccelerometerBase::clear()
{
    baselineX = x;
    baselineY = y;
    baselineZ = z;
    minX = maxX = z;
}

void AccelerometerBase::update(double)
{
    clear();
}

AccelerometerGlf::~AccelerometerGlf()
{
}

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

void AccelerometerBase::_calcAngles()
{
    angleX = curX;
    if (fabsf(x) < Float::EPSILON)
        curX = angleX > 0.0f ? Float::HALF_PI : -Float::HALF_PI;
    else
        curX = atan2f(y, x);
    angleY = curY;
    if (fabsf(y) < Float::EPSILON)
        curY = angleY > 0.0f ? Float::HALF_PI : -Float::HALF_PI;
    else
        curY = atan2f(z, y);
    angleZ = curX;
    if (fabsf(z) < Float::EPSILON)
        curZ = angleZ > 0.0f ? Float::HALF_PI : -Float::HALF_PI;
    else
        curZ = atan2f(x, z);
}

// The glf variant ignores the incoming sample and reads gamepad 0's accelerometer when
// the input manager has it enabled, negated like the iPhone variant.
void AccelerometerGlf::moved(float, float, float)
{
    if (inputManager.IsAccelerometerEnabled()) {
        glf::Gamepad* pad = inputManager.GetGamepad(0);
        AccelerometerBase::moved(-pad->accelX, -pad->accelY, -pad->accelZ);
    }
}

// Emulates the accelerometer with the mouse while key 34 is held: the scaled mouse position becomes a tilt in
// [-1, 1] around the centre of a 480x320 screen. Releasing the key levels the device.
void AccelerometerGlf::update(double elapsed)
{
    Application* application = Application::GetInstance();
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    application->GetScreenScaleFactors(scaleX, scaleY);
    glf::Keyboard* keyboard = inputManager.GetKeyboard(0);
    if (keyboard->keys[34].IsReleased()) {
        AccelerometerBase::moved(0.0f, 0.0f, 0.0f);
    } else if (keyboard->keys[34].IsDown()) {
        glf::Mouse* mouse = inputManager.GetMouse(0);
        float x = static_cast<float>(static_cast<short>(mouse->x / scaleX) - 240) / 240.0f;
        float y = static_cast<float>(static_cast<short>(mouse->y / scaleY) - 160) / 160.0f;
        AccelerometerBase::moved(x, y, 0.0f);
    } else {
        moved(0.0f, 0.0f, 0.0f);
    }
    AccelerometerBase::update(elapsed);
}

AccelerometerBase::AccelerometerBase()
{
    x = y = z = 0.0f;
    angleX = angleY = angleZ = 0.0f;
    _calcAngles();
    clear();
}

AccelerometerGlf::AccelerometerGlf(glf::InputManager& inputManager) : inputManager(inputManager)
{
}

void AccelerometerBase::_trace(const char* message) const
{
    Logs::trace("AccelerometerBase", message);
}
