// Reconstructed from Miami retail assembly.
// SoundManager::isSoundPlaying (near match, see SoundManagerIsSoundPlaying.md).

extern bool gUseSounds;
extern int Sound_Lengths[];
extern int SOUND_STARTED_TIME[];

extern "C" int nativeIsMediaPlaying(int sound);

class SoundManager {
public:
    int isSoundPlaying(int sound, int channel);

private:
    int unknown00[5];
    int time;                               // +20
};

int SoundManager::isSoundPlaying(int sound, int)
{
    if (!gUseSounds)
        return 0;
    int length = Sound_Lengths[sound];
    if (length <= 0)
        return nativeIsMediaPlaying(sound);
    int started = SOUND_STARTED_TIME[sound];
    if (started == -1 || started + length >= time)
        return 1;
    SOUND_STARTED_TIME[sound] = -1;
    return 0;
}

