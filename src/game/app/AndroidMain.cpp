// Reconstructed from Miami retail assembly.
// Androidmain creates the glf globals and the application object.

extern "C" void appDebugLog(const char* tag, const char* format, ...);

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

    float acceleration[3];   // +0xb98
};

extern Globals* gGlobals;

class App {
public:
    bool MyInit();
};

}

glf::App* NewApp(int argc, char** argv);
extern glf::App* androidApp;

// These two strings live in other files' string pools in retail.
static const char statusTag[] = "Status";
static const char emptyArgument[] = "";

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
