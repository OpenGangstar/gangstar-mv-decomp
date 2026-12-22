// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/AccelerometerIPhone.cpp and AccelerometerBase.cpp.
// MIT notice retained in ../world/WCH-LICENSE.txt. AccelerometerBase::update moved to the
// AccelerometerBase.cpp TU unit. AccelerometerAndroid is
// reconstructed from Miami retail assembly (same body as the iPhone variant).

class AccelerometerBase {
public:
    void update(double elapsed);
    void clear();
    void moved(float x, float y, float z);
};

class AccelerometerIPhone : public AccelerometerBase {
public:
    void moved(float x, float y, float z);
};

class AccelerometerAndroid : public AccelerometerBase {
public:
    void moved(float x, float y, float z);
};

void AccelerometerIPhone::moved(float x, float y, float z)
{
    AccelerometerBase::moved(-x, -y, -z);
}

void AccelerometerAndroid::moved(float x, float y, float z)
{
    AccelerometerBase::moved(-x, -y, -z);
}
