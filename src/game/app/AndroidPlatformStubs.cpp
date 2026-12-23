// Reconstructed from Miami retail assembly.
// Android platform hooks that the Miami build leaves as constant stubs.

typedef struct JNIEnv JNIEnv;
typedef void* jobject;

// Returned by value; the Android build reports no preferred languages.
struct PreferredLanguages {
    int unknown0;
    int unknown4;
    int unknown8;
};

int isinGLLive()
{
    return 0;
}

void setisinGLLive()
{
}

PreferredLanguages GetPreferredLanguages()
{
    PreferredLanguages languages;
    languages.unknown0 = 0;
    languages.unknown4 = 0;
    languages.unknown8 = 0;
    return languages;
}

void showStatusBar(bool)
{
}

void setPromptOrientation(bool)
{
}

void hideStatusBar()
{
}

void openBrowser(const char*)
{
}

int ExecCommand(const char*)
{
    return -1;
}

bool isAcceptingInteractionEvents()
{
    return true;
}

// appTrackBall is defined in Android_app.cpp (its retail TU).

extern "C" {

int Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeGetTotalSounds(JNIEnv*, jobject)
{
    return 1736;
}

int Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeGetTotalSoundsOfSameInstance(JNIEnv*, jobject)
{
    return 1;
}

void Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeSetStopOnMusic(JNIEnv*, jobject)
{
}

}
