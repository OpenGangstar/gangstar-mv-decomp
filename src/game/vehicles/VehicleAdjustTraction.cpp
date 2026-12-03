// Miami Vehicle::_adjustTraction adaptation of pinned WCH Vehicle.cpp.
// MIT reference notice retained at src/game/world/WCH-LICENSE.txt.
// Only four observed body floats are viewed; no full Vehicle or Box2D layout is asserted.
extern "C" float __aeabi_fmul(float, float) __attribute__((const));
class b2Body;
static inline float bodyFloat(const b2Body* body, unsigned int offset)
{
    return *reinterpret_cast<const float*>(reinterpret_cast<const unsigned char*>(body) + offset);
}
static inline void setBodyFloat(b2Body* body, unsigned int offset, float value)
{
    *reinterpret_cast<float*>(reinterpret_cast<unsigned char*>(body) + offset) = value;
}
class Vehicle {
public:
    void _adjustTraction(b2Body* body, float amount);
};
void Vehicle::_adjustTraction(b2Body* body, float amount)
{
    const float velocityY = bodyFloat(body,68);
    const float lateralY = bodyFloat(body,16);
    const float velocityX = bodyFloat(body,64);
    const float lateralX = bodyFloat(body,12);
    const float correction = __aeabi_fmul(amount, velocityX * lateralX + velocityY * lateralY);
    setBodyFloat(body,68, velocityY - correction * lateralY);
    setBodyFloat(body,64, velocityX - correction * lateralX);
}
