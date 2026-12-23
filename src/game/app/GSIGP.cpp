// GSIGP.cpp translation unit (retail sources/Game/States/GSIGP.cpp), merged from
// game-state-structors and game-state-stubs. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/core/StateBase.h and the
// app/GS*.cpp state files; MIT notice in src/game/world/WCH-LICENSE.txt.
// The virtual list follows the retail GSIGP vtable slot for slot. dtor is
// reconstructed from Miami retail assembly: it shuts the in-game promotion
// layer down without deleting it.

class StateMachine;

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

class IGPAD {
public:
    void IGP_deInit();
    void IGP_release();
};

extern IGPAD* igp;
extern bool isInIgp;
extern bool g_SuspendMainLoop;

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void pause(const StateMachine* machine);
    virtual void resume(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
    virtual void draw2d(const StateMachine* machine);
    virtual void sleep(const StateMachine* machine);
    virtual void wakeup(const StateMachine* machine);
    virtual bool IsKindOf(int kind);
    virtual bool isDrawable();
};

class GSIGP : public StateBase {
public:
    GSIGP();
    virtual ~GSIGP();
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
};

GSIGP::GSIGP() {}

GSIGP::~GSIGP() {}

void GSIGP::ctor(const StateMachine*)
{
}

void GSIGP::update(StateMachine*)
{
}

void GSIGP::draw(const StateMachine*)
{
}

void GSIGP::dtor(const StateMachine*)
{
    if (igp) {
        igp->IGP_deInit();
        igp->IGP_release();
        igp = 0;
        isInIgp = false;
        g_SuspendMainLoop = false;
    }
}
