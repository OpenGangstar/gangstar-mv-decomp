// Reconstructed from Miami retail assembly.
// Android platform hooks that the Miami build leaves as constant stubs. ExecCommand moved
// to the Android.cpp TU unit.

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

bool isAcceptingInteractionEvents()
{
    return true;
}

// appTrackBall is defined in Android_app.cpp (its retail TU).

extern "C" {

}
