// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/CarSounds.cpp:37. See src/game/world/WCH-LICENSE.txt.
// AdpcmState is verified in unit tu-adpcm-state. Partial ABI views only.

struct CarSoundParameters {
    ~CarSoundParameters();
    int mode;
};

struct CarSoundCallbacks {
    ~CarSoundCallbacks();
    bool (*isSoundPlaying)(int, int);
};

class SoundFade {
public:
    ~SoundFade();

private:
    float gain;
    int remainingFrames;
    int fadeState;
};

CarSoundParameters::~CarSoundParameters()
{
}

CarSoundCallbacks::~CarSoundCallbacks()
{
}

SoundFade::~SoundFade()
{
}
