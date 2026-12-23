// glf framework code, not counted as game code: see README.md.
//
// app.cpp: one source for the retail translation unit app.cpp (STT_FILE #38790),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the former units
// AndroidAppForwarders.cpp, AndroidSetOrientation.cpp, PauseDueInt.cpp,
// AndroidAccelerometer.cpp and AndroidMain.cpp on one class view. Functions appear in
// retail address order. Reconstructed from Miami retail assembly.
//
// AndroidAddTouchEvent stays in its legacy unit (android-touch-event): its static
// isDown is reached through the anchored .bss block, which needs -fno-data-sections,
// while this unit's named string arrays need their own .rodata.<name> sections.
//
// Method names on the application object are provisional; only the vtable offsets
// are observed. Some strings live in other files' string pools in retail, so they are
// named arrays placed at their retail addresses.

extern "C" void appDebugLog(const char* tag, const char* format, ...);

namespace glf {

enum Orientation { ORIENTATION_UNKNOWN };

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

class App {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void update();                          // +8
    virtual void destroy();                         // +12
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void keyPress(int key);                 // +40
    virtual void pause();                           // +44
    virtual void resumeFromInterrupt();             // +48
    virtual void onInternalInterrupt(bool start);   // +52
    virtual void slot14();
    virtual void setOrientation(Orientation orientation);  // +0x3c

    bool MyInit();
};

} // namespace glf

glf::App* NewApp(int argc, char** argv);
extern glf::App* androidApp;

static const char logTag[] = "GameLoft";
static const char pauseStartMessage[] = "---------------PauseDueInt1-------------------------";
static const char pauseEndMessage[] = "---------------PauseDueInt2-------------------------";
static const char statusTag[] = "Status";
static const char emptyArgument[] = "";

void AndroidDestroy()
{
    androidApp->destroy();
}

void AndroidUpdate()
{
    androidApp->update();
}

void DeviceKeyPress(int key)
{
    androidApp->keyPress(key);
}

void ResumeFromInt()
{
    androidApp->resumeFromInterrupt();
}

void OnInternalInterrupt(bool start)
{
    androidApp->onInternalInterrupt(start);
}

void SetOrientation(glf::Orientation orientation)
{
    androidApp->setOrientation(orientation);
}

// Pause the Android application for an interruption.
void PauseDueInt()
{
    appDebugLog(logTag, pauseStartMessage);
    androidApp->pause();
    appDebugLog(logTag, pauseEndMessage);
}

// Store the latest accelerometer sample in the glf globals.
void AndroidAddAccEvent(float x, float y, float z)
{
    if (!glf::GetGlobals())
        glf::gGlobals = new glf::Globals;
    glf::Globals* globals = glf::GetGlobals();
    globals->accelerationX = x;
    globals->accelerationY = y;
    globals->accelerationZ = z;
}

// Create the glf globals and the application object.
int Androidmain()
{
    if (!glf::gGlobals)
        glf::gGlobals = new glf::Globals;

    char* argv[1] = { (char*)emptyArgument };
    androidApp = NewApp(0, argv);
    appDebugLog(statusTag, "App Android Main");
    if (androidApp && androidApp->MyInit())
        appDebugLog(statusTag, "App Init Successful");
    return 0;
}
