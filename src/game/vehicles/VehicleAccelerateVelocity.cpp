// Miami Vehicle::_accelerateVelocity, reconstructed from the pinned Miami
// listing (no WCH counterpart): move current toward target by rate * dt,
// clamping at target.
class Vehicle {
public:
    float _accelerateVelocity(float current, float target, float rate, float dt) const;
};

float Vehicle::_accelerateVelocity(float current, float target, float rate, float dt) const
{
    float result;
    if (current > target) {
        result = current - rate * dt;
        if (result < target)
            result = target;
    } else {
        result = current;
        if (current < target) {
            const float step = rate * dt;
            result = current + step;
            if (result > target)
                result = target;
        }
    }
    return result;
}
