// CarSoundCallbacks::CarSoundCallbacks(), Miami reconstruction.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/CarSounds.cpp:645. See src/game/world/WCH-LICENSE.txt.
// The stub callbacks are defined in another unit; retail reaches them through anonymous GOT slots.

bool IsSoundPlayingStub(int, int);
int PlayStub(int, bool, float, float);
void StopStub(int, int);
void SetPitchStub(int, int, float);
void SetVolumeStub(int, int, float);

struct CarSoundCallbacks {
    bool (*isSoundPlaying)(int, int);
    int (*play)(int, bool, float, float);
    void (*stop)(int, int);
    void (*setPitch)(int, int, float);
    void (*setVolume)(int, int, float);

    CarSoundCallbacks();
};

CarSoundCallbacks::CarSoundCallbacks()
    : isSoundPlaying(IsSoundPlayingStub), play(PlayStub), stop(StopStub),
      setPitch(SetPitchStub), setVolume(SetVolumeStub)
{
}
