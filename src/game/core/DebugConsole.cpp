// DebugConsole.cpp: one source for the retail translation unit DebugConsole.cpp
// (STT_FILE #16947, Debug), verified in per-TU mode (miami_tu_v1). It merges the
// DebugConsole destructors of the former unit CoreTrivialFamily.cpp and misc-2's
// unintegrated units DebugConsoleActivateProfile.cpp, DebugConsoleDraw.cpp,
// DebugConsoleDraw2D.cpp and DebugConsoleGetInstance.cpp on one class view. Functions
// appear in retail address order.
//
// Reconstructed from Miami retail assembly. activateProfile toggles a debug profile by
// index (index 0 is never toggled); draw resets the video driver's transform to identity
// and draw2D sets the sprite transform, then each lets the active profile draw its overlay;
// getInstance lazily creates the singleton.
//
// Not here yet:
// - The constructors (misc-2's exact DebugConsoleConstructor.cpp). They register the five
//   profiles through the local GCC clone of the profile vector's _M_insert_overflow
//   (0x372751), which a miami_tu_v1 source may not name; they need a local clone stand-in.
// - The retail-WEAK DP_* profile members of this TU, kept in debug-profile-help and
//   debug-profile-driving: their COMDATs need the profile classes' WEAK vtables, which
//   need every inline profile member, including the unmatched onKeyboardInput bodies.
// - onKeyboardEvent, the DP_* onKeyboardInput bodies and the static initializer.

extern "C" void* memset(void* dst, int value, unsigned int size);

namespace glitch {
namespace core {
class matrix4 {
public:
    matrix4()
    {
        memset(M, 0, sizeof(M));
        M[0] = 1.0f;
        M[5] = 1.0f;
        M[10] = 1.0f;
        M[15] = 1.0f;
        definitelyIdentityMatrix = true;
    }

    float M[16];
    bool definitelyIdentityMatrix;
};
}
namespace video {
class IVideoDriver {
public:
    virtual void unknown00();
    virtual void unknown04();
    virtual void unknown08();
    virtual void unknown0c();
    virtual void unknown10();
    virtual void unknown14();
    virtual void unknown18();
    virtual void unknown1c();
    virtual void unknown20();
    virtual void unknown24();
    virtual void unknown28();
    virtual void unknown2c();
    virtual void unknown30();
    virtual void unknown34();
    virtual void unknown38();
    virtual void unknown3c();
    virtual void unknown40();
    virtual void unknown44();
    virtual void unknown48();
    virtual void setTransform(int state, const glitch::core::matrix4& mat);   // +0x4c
};
}
struct SEvent {
    struct SKeyInput;
};
}
using glitch::video::IVideoDriver;

class ASprite {
public:
    static glitch::core::matrix4 s_global_transform;
};

struct GlitchDevice {
    unsigned char unknown0[16];
    IVideoDriver* driver;       // +0x10
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    GlitchDevice* device;       // +0x179bc
};

class DebugProfile {
public:
    virtual void activate();
    virtual void deactivate();
    virtual void showHelp();
    virtual void onKeyboardInput(glitch::SEvent::SKeyInput input);
    virtual void draw(IVideoDriver* driver);    // +0x10
    virtual void draw2D(IVideoDriver* driver);  // +0x14

    bool active;                // +0x04
    const char* name;           // +0x08
};

struct ProfileList {
    DebugProfile** begin;
    DebugProfile** end;
    DebugProfile** capacity;

    unsigned int size() const { return end - begin; }
    DebugProfile* operator[](unsigned int index) const { return begin[index]; }

};

class DebugConsole {
public:
    DebugConsole();
    ~DebugConsole();
    static DebugConsole* getInstance();
    void activateProfile(int index);
    void draw2D();
    void draw();

    static DebugConsole* s_instance;
    static ProfileList s_profiles;
    static int s_currentActiveProfile;
};

// ---------------------------------------------------------------------------
// Bodies, retail address order.

DebugConsole::~DebugConsole()
{
}

void DebugConsole::activateProfile(int index)
{
    if (index > 0 && (unsigned int)index < s_profiles.size()) {
        DebugProfile* profile = s_profiles[index];
        if (profile->active) {
            profile->deactivate();
            s_currentActiveProfile = 0;
        } else {
            profile->activate();
            s_currentActiveProfile = index;
        }
    }
}

void DebugConsole::draw2D()
{
    IVideoDriver* driver = Application::GetInstance()->device->driver;
    driver->setTransform(1, ASprite::s_global_transform);
    int current = s_currentActiveProfile;
    if (current > 0 && (unsigned int)current < s_profiles.size())
        s_profiles[current]->draw2D(driver);
}

void DebugConsole::draw()
{
    IVideoDriver* driver = Application::GetInstance()->device->driver;
    driver->setTransform(1, glitch::core::matrix4());
    int current = s_currentActiveProfile;
    if (current > 0 && (unsigned int)current < s_profiles.size())
        s_profiles[current]->draw(driver);
}

DebugConsole* DebugConsole::getInstance()
{
    if (!s_instance)
        s_instance = new DebugConsole();
    return s_instance;
}
