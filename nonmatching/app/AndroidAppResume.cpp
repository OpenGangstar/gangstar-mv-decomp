// Miami appResume (Java activity lifecycle callback). Gangstar WCH has a
// simpler appResume in src/game/core/wrapper.cpp. WCH MIT notice retained in
// src/game/rendering/WCH-LICENSE.txt. Names describe observed use only.

extern "C" {
int sprintf(char* buffer, const char* format, ...);
void appDebugLog(const char* tag, const char* format, ...);
int nativeGetDeviceSoundType();
}

extern bool gUseSounds;
extern bool m_bPauseApp;
extern int ResumeCount;
extern int m_timerForResume;

void ResumeFromInt();
void OnInternalInterrupt(bool internal);

// These two tags live in other files' string pools in retail.
static const char logTag[] = "GameLoft";
static const char resumeLogTag[] = "Gameloft";


extern "C" void appResume(int type, int count)
{
    appDebugLog(logTag, "appResume");
    gUseSounds = !(nativeGetDeviceSoundType() == 0 || nativeGetDeviceSoundType() == 1);

    bool internalInterrupt = type == 2;
    if (count == 1 && internalInterrupt) {
        if (ResumeCount > 0)
            OnInternalInterrupt(true);
    } else if (type == 1) {
        if (count > 1 || ResumeCount > 0) {
            appDebugLog(logTag, "--- APPRESUME ---");
            ResumeFromInt();
        }
        ResumeCount++;
        m_bPauseApp = false;
        m_timerForResume = 3;
    } else if (internalInterrupt) {
        char* text = new char[100];
        sprintf(text, "appResume internal ResumeCount:%d", ResumeCount);
        appDebugLog(resumeLogTag, text);
        delete text;
        if (ResumeCount > 0)
            OnInternalInterrupt(false);
    }
}
