// Miami Vehicle::isStopped, reconstructed from the pinned Miami listing
// (no WCH counterpart). Linear velocity components at +0x134/+0x138/+0x13c.
static inline bool equalsTolerance(float a, float b, float tolerance = 0.000001f)
{
    return (a + tolerance >= b) && (a - tolerance <= b);
}

struct Vector3 {
    float X, Y, Z;
};

class Vehicle {
public:
    bool isStopped() const;

    unsigned char pad[0x134];
    Vector3 m_velocity;
};

bool Vehicle::isStopped() const
{
    return equalsTolerance(m_velocity.X, 0.0f) && equalsTolerance(m_velocity.Y, 0.0f)
        && equalsTolerance(m_velocity.Z, 0.0f);
}
