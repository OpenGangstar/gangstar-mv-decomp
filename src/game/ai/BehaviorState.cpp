// BehaviorState.cpp translation unit (retail sources/Game/AI/BehaviorState.cpp),
// merged from behavior-state-lifecycle. Reconstructed from Miami retail
// assembly (no WCH counterpart). The file-local vHalf constant comes from a
// shared particle-system header and has a static initializer.

class Behavior;

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    T X, Y, Z;

    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
};
}
namespace ps {
// Particle-system header constant.
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

class BehaviorState {
public:
    BehaviorState();
    ~BehaviorState();
    void reset(const Behavior* behavior);

private:
    const Behavior* behavior;   // +0x00
    int elapsed;                // +0x04
};

BehaviorState::BehaviorState()
{
    behavior = 0;
    elapsed = 0;
}

BehaviorState::~BehaviorState()
{
}

void BehaviorState::reset(const Behavior* value)
{
    behavior = value;
    elapsed = 0;
}
