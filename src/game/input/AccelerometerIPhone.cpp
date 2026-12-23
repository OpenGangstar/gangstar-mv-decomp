// Translation unit IO/Accelerometer/AccelerometerIPhone.cpp
// (AccelerometerIPhone.cpp#16303), in retail address order.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/AccelerometerIPhone.cpp and AccelerometerBase.cpp/.h.
// Reference license retained in ../rendering/WCH-LICENSE.txt. The destructor
// is AccelerometerIPhone's key function, so this file emits
// _ZTV19AccelerometerIPhone, as retail does.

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

class AccelerometerIPhone : public AccelerometerBase {
public:
    AccelerometerIPhone();
    virtual ~AccelerometerIPhone();
    virtual void moved(float x, float y, float z);
};

void AccelerometerIPhone::moved(float x, float y, float z)
{
    AccelerometerBase::moved(-x, -y, -z);
}

AccelerometerIPhone::~AccelerometerIPhone()
{
}

AccelerometerIPhone::AccelerometerIPhone()
{
}
