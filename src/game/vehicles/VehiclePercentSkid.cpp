// Miami Vehicle::_calculatePercentSkid adaptation of pinned WCH Vehicle.cpp.
// MIT reference notice retained at src/game/world/WCH-LICENSE.txt.
// Isolated two-scalar address view; complete Vehicle layout and field names unproven.
static inline float observedSkidFloat(const void* object, unsigned int offset)
{
    return *reinterpret_cast<const float*>(reinterpret_cast<const unsigned char*>(object) + offset);
}
class Vehicle {
public:
    float _calculatePercentSkid(float amount);
};
float Vehicle::_calculatePercentSkid(float amount)
{
    const float threshold = observedSkidFloat(this,156);
    if (threshold * 15.0f < amount) {
        const float upper = threshold * 35.0f;
        if (upper <= amount)
            return observedSkidFloat(this,376) * 0.6f;
        const float offset = threshold * -15.0f;
        return ((amount + offset) / (upper + offset)) * observedSkidFloat(this,376) * 0.6f;
    }
    return 0.0f;
}
