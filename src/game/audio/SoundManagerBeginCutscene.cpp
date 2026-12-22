// Reconstructed from Miami retail assembly.
// SoundManager::beginCutscene mutes restricted and music-class sounds while a
// cutscene plays.

extern bool gUseSounds;

class CSound {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void Stop(int fade);            // +0x0c
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void SetVolume(float volume);   // +0x20
};

struct SoundEntry {
    unsigned int type;                      // +0x0
    int channel;                            // +0x4
    unsigned char unknown8[48];
};

class SoundManager {
public:
    void beginCutscene();
    bool isRestrictedSfx(int id) const;

    static int s_soundsPlaying;

private:
    unsigned char unknown000[28];
    CSound* (*soundSlots)[4];               // +0x1c
    unsigned char unknown020[560 - 32];
    unsigned int flags;                     // +0x230
    unsigned char unknown234[592 - 564];
    SoundEntry* soundEntries;               // +0x250
    int soundCount;                         // +0x254
};

void SoundManager::beginCutscene()
{
    if (!gUseSounds)
        return;

    ++s_soundsPlaying;
    if (flags & 16)
        return;

    flags |= 16;
    for (int id = 0; id < soundCount; ++id) {
        if ((soundEntries[id].type & 0x400000) || isRestrictedSfx(id)) {
            for (int channel = 0; channel < 4; ++channel)
                if (soundSlots[id][channel])
                    soundSlots[id][channel]->SetVolume(0.0f);
        }
    }
}
