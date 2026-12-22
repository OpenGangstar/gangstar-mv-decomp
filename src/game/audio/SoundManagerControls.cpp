// Reconstructed from Miami retail assembly.
// SoundManager setters, toggles and radio-station stepping.

extern bool gUseSounds;

class LowFpsMusic {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void setVolume(float volume);   // +32
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void init();
    void unInit();
    void setMusicVolume(float volume);
    void setSfxVolume(float volume);
    void setVfxVolume(float volume);
    void setPitch(int sound, int channel, float pitch);
    void changeRadioStation(int station);

    void setLowFpsMusicVolume(float volume);
    void toggleSound();
    void lastRadioStation();
    void nextRadioStation();
    static void setPitchCallback(int sound, int channel, float pitch);
    void setDefaultVolumes();

private:
    unsigned char unknown000[32];
    LowFpsMusic* lowFpsMusic;               // +32
    unsigned char unknown024[556 - 36];
    int radioStation;                       // +556
    unsigned int flags;                     // +560: 1 radio, 2 initialized
    unsigned char unknown234[632 - 564];
    int radioStationCount;                  // +632
};

void SoundManager::setLowFpsMusicVolume(float volume)
{
    if (gUseSounds && (flags & 2) && lowFpsMusic)
        lowFpsMusic->setVolume(volume);
}

void SoundManager::toggleSound()
{
    if (gUseSounds) {
        if (flags & 2)
            unInit();
        else
            init();
    }
}

void SoundManager::lastRadioStation()
{
    if (gUseSounds) {
        int station = radioStation - 1;
        if (station < 0)
            station = radioStationCount - 1;
        changeRadioStation(station);
    }
}

void SoundManager::setPitchCallback(int sound, int channel, float pitch)
{
    if (gUseSounds && channel >= 0)
        getInstance()->setPitch(sound, channel, pitch);
}

void SoundManager::setDefaultVolumes()
{
    if (gUseSounds) {
        setMusicVolume(0.5f);
        setSfxVolume(0.5f);
        setVfxVolume(0.5f);
    }
}

void SoundManager::nextRadioStation()
{
    if (gUseSounds && (flags & 1)) {
        int station = radioStation + 1;
        if (station >= radioStationCount)
            station = 0;
        changeRadioStation(station);
    }
}
