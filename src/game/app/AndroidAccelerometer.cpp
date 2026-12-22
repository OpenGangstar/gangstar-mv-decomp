// Reconstructed from Miami retail assembly.
// AndroidAddAccEvent: store the latest accelerometer sample in the glf globals.

namespace glf {

class SpecificGlobals {
public:
    SpecificGlobals();
    virtual ~SpecificGlobals();

    unsigned char unknown004[0xb98 - 4];
};

class Globals : public SpecificGlobals {
public:
    Globals() {}
    virtual void reserved();

    float accelerationX;   // +0xb98
    float accelerationY;   // +0xb9c
    float accelerationZ;   // +0xba0
};

Globals* GetGlobals();
extern Globals* gGlobals;

}

void AndroidAddAccEvent(float x, float y, float z)
{
    if (!glf::GetGlobals())
        glf::gGlobals = new glf::Globals;
    glf::Globals* globals = glf::GetGlobals();
    globals->accelerationX = x;
    globals->accelerationY = y;
    globals->accelerationZ = z;
}
