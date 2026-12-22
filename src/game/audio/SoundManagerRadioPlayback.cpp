// Reconstructed from Miami retail assembly.
// SoundManager radio start and stop, and the low-FPS music track.

extern bool gUseSounds;
extern float musicGain;

extern "C" {
int sprintf(char* buffer, const char* format, ...);
void appDebugLog(const char* tag, const char* format, ...);
void nativePlaySoundBig(int sound, float volume, int loop);
void nativeStopSoundBig(int sound);
}

// These two strings live in other files' string pools in retail.
static const char logTag[] = "GameLoft";
static const char floatFormat[] = "%f";

class SoundManager {
public:
    void stopRadio();
    void playRadio(int station);
    void playLowFpsMusic(int sound, bool loop);

private:
    int _getRadioTrack(int station);

    unsigned char unknown000[552];
    int bigSound;                           // +552
    int radioStation;                       // +556
    unsigned int flags;                     // +560: 1 radio playing
    unsigned char unknown234[572 - 564];
    bool paused;                            // +572
    bool lowFpsMusicDisabled;               // +573
};

void SoundManager::playRadio(int station)
{
    if (!gUseSounds)
        return;

    if (flags & 1) {
        nativeStopSoundBig(bigSound);
        flags &= ~1;
        appDebugLog("----Gameloft----", "-----stopRadio------");
    }

    paused = false;
    if (station == -1)
        station = radioStation;
    else
        radioStation = station;
    bigSound = _getRadioTrack(station);
    nativePlaySoundBig(bigSound, 85.0f, 0);
    flags |= 1;
    appDebugLog("----Gameloft----", "-----playRadio------");
}

void SoundManager::stopRadio()
{
    if (!gUseSounds)
        return;

    if (flags & 1) {
        nativeStopSoundBig(bigSound);
        flags &= ~1;
        appDebugLog("----Gameloft----", "-----stopRadio------");
    }

    char* text = new char[200];
    sprintf(text, "stopRadio :%d %d %d ", flags & 1, 1, bigSound);
    appDebugLog(logTag, text);
    delete text;
}

void SoundManager::playLowFpsMusic(int sound, bool loop)
{
    if (!gUseSounds || lowFpsMusicDisabled)
        return;

    char text[100] = "";
    sprintf(text, floatFormat, musicGain);
    nativePlaySoundBig(sound, 85.0f, loop);
}
