// Reconstructed from Miami retail assembly.
// AccelerometerBase::_calcAngles turns the acceleration vector into the
// three plane angles, keeping the previous value of each. A near-zero
// denominator snaps the angle to +/- half pi with the previous sign.
// Retail stores the new first angle (not the old third one) as the
// previous third angle; that is reproduced here.

class Float {
public:
    static const float EPSILON;
    static const float HALF_PI;
};

extern "C" float atan2f(float y, float x);

class AccelerometerBase {
public:
    void _calcAngles();

private:
    void* m_vtable;           // +0
    float m_x;                // +4
    float m_y;                // +8
    float m_z;                // +12
    unsigned char unobserved16[36];
    float m_previousAngleXY;  // +52
    float m_angleXY;          // +56
    float m_previousAngleYZ;  // +60
    float m_angleYZ;          // +64
    float m_previousAngleZX;  // +68
    float m_angleZX;          // +72
};

void AccelerometerBase::_calcAngles()
{
    m_previousAngleXY = m_angleXY;
    if (__builtin_fabsf(m_x) < Float::EPSILON)
        m_angleXY = m_previousAngleXY > 0.0f ? Float::HALF_PI : -Float::HALF_PI;
    else
        m_angleXY = atan2f(m_y, m_x);

    m_previousAngleYZ = m_angleYZ;
    if (__builtin_fabsf(m_y) < Float::EPSILON)
        m_angleYZ = m_previousAngleYZ > 0.0f ? Float::HALF_PI : -Float::HALF_PI;
    else
        m_angleYZ = atan2f(m_z, m_y);

    m_previousAngleZX = m_angleXY;
    if (__builtin_fabsf(m_z) < Float::EPSILON)
        m_angleZX = m_previousAngleZX > 0.0f ? Float::HALF_PI : -Float::HALF_PI;
    else
        m_angleZX = atan2f(m_x, m_z);
}
