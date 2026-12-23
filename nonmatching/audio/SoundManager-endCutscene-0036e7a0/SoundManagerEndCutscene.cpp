// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/SoundManager.cpp. WCH MIT notice retained in
// src/game/rendering/WCH-LICENSE.txt.
// Miami tests gUseSounds first, clears only flag 0x10, and restores
// cutscene-muted sounds to full volume. Names describe observed use only.

extern bool gUseSounds;

class CSound {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void Stop(int fade);           // +0x0c
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void SetVolume(float volume);  // +0x20
};

struct SoundEntry {
    unsigned int type; // +0x0
    int channel;       // +0x4
    unsigned char unknown8[48];
};

class SoundManager {
public:
    void endCutscene();
    bool isRestrictedSfx(int id) const;

    static int s_soundsPlaying;

private:
    unsigned char unknown0[28];
    CSound* (*soundSlots)[4];   // +0x1c
    unsigned char unknown32[520];
    int radioTrack;             // +0x228
    unsigned char unknown556[4];
    unsigned int flags;         // +0x230
    unsigned char unknown564[28];
    SoundEntry* soundEntries;   // +0x250
    int soundCount;             // +0x254
};

void SoundManager::endCutscene()
{
    if (!gUseSounds)
        return;

    if (!(flags & 16))
        return;

    --s_soundsPlaying;
    if (s_soundsPlaying != 0)
        return;

    flags &= ~16u;
    for (int id = 0; id < soundCount; ++id) {
        if (soundEntries[id].type & 0x400000) {
            if (id != radioTrack) {
                for (int channel = 0; channel < 4; ++channel)
                    if (soundSlots[id][channel])
                        soundSlots[id][channel]->SetVolume(1.0f);
            } else if (!(flags & 1) && soundEntries[id].channel >= 0) {
                if (soundSlots[id][soundEntries[id].channel])
                    soundSlots[id][soundEntries[id].channel]->Stop(0);
            } else if (soundEntries[id].channel != -1) {
                if (soundSlots[id][soundEntries[id].channel])
                    soundSlots[id][soundEntries[id].channel]->SetVolume(1.0f);
            }
        } else if (isRestrictedSfx(id)) {
            for (int channel = 0; channel < 4; ++channel)
                if (soundSlots[id][channel])
                    soundSlots[id][channel]->SetVolume(1.0f);
        }
    }
}
