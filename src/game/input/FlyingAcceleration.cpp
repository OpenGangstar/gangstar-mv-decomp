// Reconstructed from Miami retail assembly.
// FlyingControlHandler::handleAcceleration steers the helicopter from the
// accelerometer: doubled, clamped tilt on y gives the turn input (+996),
// tilt on x around an orientation-dependent rest angle gives the pitch
// input (+1000). The low-pass filtered vector then drives the camera's up
// vector.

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

struct HelicopterInput {
    unsigned char unobserved0[996];
    float turn;   // +996
    float pitch;  // +1000
};

class FlyingControlHandler {
public:
    void handleAcceleration(const EvAcceleration* event);

private:
    void* m_vtable;              // +0
    HelicopterInput* m_target;   // +4
    unsigned char unobserved8[4];
    float m_filteredY;           // +12
    float m_filteredX;           // +16
    float m_filteredZ;           // +20
    float m_deltaY;              // +24
    float m_deltaX;              // +28
    float m_deltaZ;              // +32
};

void FlyingControlHandler::handleAcceleration(const EvAcceleration* event)
{
    event->getType();
    float x = event->x;
    float y = event->y;
    float z = event->z;

    float turn = __builtin_fabsf(y);
    if (turn > 0.0f) {
        turn = turn * 2.0f;
        if (turn > 1.0f)
            turn = 1.0f;
    } else {
        turn = 0.0f;
    }
    if (GS3DStuff::s_orientation == 1)
        turn = -turn;
    if (y > 0.0f)
        m_target->turn = turn;
    else if (y < 0.0f)
        m_target->turn = -turn;
    else
        m_target->turn = 0.0f;

    int orientation = GS3DStuff::s_orientation;
    float rest;
    if (orientation == 3)
        rest = 0.6666667f;
    else if (orientation == 1)
        rest = -0.6666667f;
    else
        rest = 0.6666667f;

    float pitch = __builtin_fabsf(x - rest);
    if (pitch > 0.0f) {
        pitch = pitch * 2.0f;
        if (pitch > 1.0f)
            pitch = 1.0f;
    } else {
        pitch = 0.0f;
    }
    if (orientation == 1)
        pitch = -pitch;
    if (x > rest)
        m_target->pitch = -pitch;
    else if (x < rest)
        m_target->pitch = pitch;
    else
        m_target->pitch = 0.0f;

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
