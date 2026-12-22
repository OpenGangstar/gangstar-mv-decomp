// Reconstructed from Miami retail assembly.
// DrivingControlHandler::handleAcceleration steers the car from the
// accelerometer when accelerometer steering (0x800000) is selected: tilt on
// y gives the steering input (+996), tilt on x outside a dead zone between
// kTiltLow and kTiltHigh gives the throttle input (+1000), mirrored into
// the vehicle's pedal object. A flat device resets throttle and camera.
// The low-pass filtered vector then drives the camera's up vector.

extern "C" float atan2f(float y, float x);
extern "C" float sqrtf(float value);

class GS3DStuff {
public:
    static int s_orientation;
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void updateUpVector(float angle);
};

class IEvent {
public:
    virtual void unknownEventSlot0();
    virtual void unknownEventSlot1();
    virtual int getType() const;  // slot 2 (+8)

private:
    int eventID;
};

class EvAcceleration : public IEvent {
public:
    float x;  // +8
    float y;  // +12
    float z;  // +16
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    unsigned char unobserved0[28];
    unsigned int m_steeringMode;  // +28
};

static const float kTiltLow = 0.22222224f;
static const float kTiltHigh = 0.7777778f;

struct VehiclePedals {
    unsigned char unobserved0[1096];
    float throttle;  // +1096
};

struct VehicleInput {
    unsigned char unobserved0[640];
    VehiclePedals* pedals;  // +640
    unsigned char unobserved644[352];
    float steer;     // +996
    float throttle;  // +1000
};

class DrivingControlHandler {
public:
    void handleAcceleration(const EvAcceleration* event);

private:
    void* m_vtable;           // +0
    VehicleInput* m_target;   // +4
    unsigned char unobserved8[4];
    float m_filteredY;        // +12
    float m_filteredX;        // +16
    float m_filteredZ;        // +20
    float m_deltaY;           // +24
    float m_deltaX;           // +28
    float m_deltaZ;           // +32
};

void DrivingControlHandler::handleAcceleration(const EvAcceleration* event)
{
    event->getType();
    float x = event->x;
    float y = event->y;
    float z = event->z;

    if (CHudManager::s_hudManager->m_steeringMode != 0x800000)
        y = 0.0f;
    if (y == 0.0f && x == 0.0f && z == 0.0f) {
        m_target->throttle = 0.0f;
        m_target->pedals->throttle = 0.0f;
        CameraManager::getInstance()->updateUpVector(0.0f);
        return;
    }

    float steer = __builtin_fabsf(y) * (1.0f / (kTiltHigh - kTiltLow));
    if (steer > 1.0f)
        steer = 1.0f;
    if (GS3DStuff::s_orientation == 1)
        steer = -steer;
    if (y > 0.0f)
        m_target->steer = steer;
    else if (y < 0.0f)
        m_target->steer = -steer;
    else
        m_target->steer = 0.0f;

    float tilt = GS3DStuff::s_orientation == 1 ? -x : x;
    float throttle;
    if (tilt < kTiltLow)
        throttle = __builtin_fabsf(tilt - kTiltLow) * (-1.0f / kTiltLow);
    else if (tilt > kTiltHigh)
        throttle = __builtin_fabsf(tilt - kTiltHigh) * (1.0f / (1.0f - kTiltHigh));
    else
        throttle = 0.0f;
    if (throttle > 1.0f)
        throttle = 1.0f;
    else if (throttle < -1.0f)
        throttle = -1.0f;
    m_target->throttle = throttle;
    if (m_target->pedals)
        m_target->pedals->throttle = throttle;

    float filteredY = y * 0.3f + m_filteredY * 0.7f;
    float filteredX = x * 0.3f + m_filteredX * 0.7f;
    float filteredZ = z * 0.3f + m_filteredZ * 0.7f;
    m_filteredY = filteredY;
    m_filteredZ = filteredZ;
    m_filteredX = filteredX;
    m_deltaY = y - filteredY;
    m_deltaX = x - filteredX;
    m_deltaZ = z - filteredZ;

    float angle = atan2f(filteredY, sqrtf(filteredX * filteredX + filteredZ * filteredZ));
    if (GS3DStuff::s_orientation == 1)
        angle = -angle;
    float upAngle = angle * 0.5f;
    CameraManager::getInstance()->updateUpVector(-upAngle);
}
