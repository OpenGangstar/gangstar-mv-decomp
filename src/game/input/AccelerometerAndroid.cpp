// AccelerometerAndroid.cpp: one source for the retail translation unit AccelerometerAndroid.cpp
// (STT_FILE #16234), verified in got-tools per-TU mode (miami_tu_v1). It merges the
// AccelerometerAndroid members of input-structors and accelerometer-platform-forwarders.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/AccelerometerIPhone.cpp and AccelerometerBase.h.
// Reference license retained in ../rendering/WCH-LICENSE.txt.
// AccelerometerAndroid is reconstructed from Miami retail assembly (same body as the
// iPhone variant).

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
};

// update() is declared ahead of the destructor so the class vtable stays external.
class AccelerometerAndroid : public AccelerometerBase {
public:
    AccelerometerAndroid();
    virtual void update(double elapsed);
    virtual ~AccelerometerAndroid();
    virtual void moved(float x, float y, float z);
};

void AccelerometerAndroid::moved(float x, float y, float z)
{
    AccelerometerBase::moved(-x, -y, -z);
}

AccelerometerAndroid::~AccelerometerAndroid()
{
}

AccelerometerAndroid::AccelerometerAndroid()
{
}
