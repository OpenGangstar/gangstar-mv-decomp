// Nonmatching candidate for appPause (0x372d7c).

extern bool gUseSounds;
extern bool isInIgp;
extern bool m_bPauseApp;
extern int ResumeCount;

void PauseDueInt();
void IGP_End();

extern "C" {

void appDebugLog(const char* tag, const char* format, ...);

// Android pause callback: type 1 pauses the game (and leaves the IGP screen), type 2
// only logs.
void appPause(int type, int count)
{
    gUseSounds = true;
    if (type == 1 && (count > 1 || ResumeCount > 0)) {
        appDebugLog("GameLoft", "--- APPPAUSE ---");
        PauseDueInt();
        if (isInIgp) {
            IGP_End();
            appDebugLog("GameLoft", "--- IGP onning ---");
            isInIgp = true;
        }
        m_bPauseApp = true;
    } else if (type == 2) {
        appDebugLog("GameLoft", "***************DANGER***************");
    }
}

}
