// Reconstructed from Miami retail assembly.
// appUpdate: per-frame entry from the Android renderer.

extern bool ExitInitialised;
extern bool g_SuspendMainLoop;
extern bool g_bIntroVideoPlaying;
extern bool isInIgp;

extern "C" {
void nativeExit();
void nativeLoadMovie(const char* name);
}
void AndroidUpdate();
void IGPupdate();

extern "C" int appUpdate()
{
    if (ExitInitialised) {
        nativeExit();
        return 0;
    }
    if (g_SuspendMainLoop) {
        if (g_bIntroVideoPlaying) {
            nativeLoadMovie("intro.m4v");
            g_bIntroVideoPlaying = false;
        }
        if (isInIgp)
            IGPupdate();
    } else {
        AndroidUpdate();
    }
    return 1;
}
