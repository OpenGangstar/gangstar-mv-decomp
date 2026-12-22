// Reconstructed from Miami retail assembly.
// PauseDueInt: pause the Android application for an interruption.

extern "C" void appDebugLog(const char* tag, const char* format, ...);

class AndroidApp {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void pause();   // +44
};

extern AndroidApp* androidApp;

static const char logTag[] = "GameLoft";
static const char pauseStartMessage[] = "---------------PauseDueInt1-------------------------";
static const char pauseEndMessage[] = "---------------PauseDueInt2-------------------------";

void PauseDueInt()
{
    appDebugLog(logTag, pauseStartMessage);
    androidApp->pause();
    appDebugLog(logTag, pauseEndMessage);
}
