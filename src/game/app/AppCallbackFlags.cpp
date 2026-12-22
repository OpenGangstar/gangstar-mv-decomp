// Reconstructed from Miami retail assembly.
// appDestroy, appKeyReleased, appOnTouch and the video-completion JNI callback.

extern bool ExitInitialised;
extern bool KepPressed;
extern bool g_bIntroVideoPlaying;
extern bool g_SuspendMainLoop;
extern bool isInIgp;

void AndroidAddTouchEvent(int action, int x, int y, int id, int count);
void IGPAddTouchEvent(int action, int x, int y, int id, int count);

extern "C" void appDestroy()
{
    ExitInitialised = true;
}

extern "C" void Java_com_gameloft_android_TBFV_GloftGMHP_ML_MyVideoView_nativeSetOnVideoCompletion()
{
    g_bIntroVideoPlaying = false;
    g_SuspendMainLoop = false;
}

extern "C" void appKeyReleased()
{
    KepPressed = false;
}

extern "C" void appOnTouch(int action, int x, int y, int, int count, int, int, int id)
{
    if (isInIgp)
        IGPAddTouchEvent(action, x, y, id, count);
    else
        AndroidAddTouchEvent(action, x, y, id, count);
}
