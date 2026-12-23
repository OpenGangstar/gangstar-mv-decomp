// DebugProfile.cpp: one source for the retail translation unit DebugProfile.cpp
// (STT_FILE #17025), verified in miami_tu_v1. It holds the DebugProfile bodies of
// the former split unit CoreTrivialFamily.cpp: the six functions of the TU. They
// are virtual, in retail vtable order, and activate is the key function, so the
// DebugProfile vtable is emitted here, as in retail.
//
// Reconstructed from Miami retail assembly: empty debug hooks and the active flag.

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

namespace glitch {
namespace video {
class IVideoDriver;
}

struct SEvent {
    struct SKeyInput {
        wchar_t Char;
        int Key;
        bool PressedDown : 1;
        bool Shift : 1;
        bool Control : 1;
    };
};
}  // namespace glitch

class DebugProfile {
public:
    virtual void activate();
    virtual void deactivate();
    virtual void showHelp();
    virtual void onKeyboardInput(glitch::SEvent::SKeyInput input);
    virtual void draw(glitch::video::IVideoDriver* driver);
    virtual void draw2D(glitch::video::IVideoDriver* driver);

private:
    bool active;  // +4
};

void DebugProfile::activate()
{
    active = true;
}

void DebugProfile::deactivate()
{
    active = false;
}

void DebugProfile::showHelp()
{
}

void DebugProfile::onKeyboardInput(glitch::SEvent::SKeyInput)
{
}

void DebugProfile::draw(glitch::video::IVideoDriver*)
{
}

void DebugProfile::draw2D(glitch::video::IVideoDriver*)
{
}
