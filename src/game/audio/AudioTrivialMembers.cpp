// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/CarSounds.cpp:37 and src/game/audio/AdpcmState.cpp:13.
// See src/game/world/WCH-LICENSE.txt. Miami initializes AdpcmState::index
// to 0 where WCH uses 255. Partial ABI views only.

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

class AdpcmState {
public:
    AdpcmState();

    short sample; // 0
    unsigned char index; // 2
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

AdpcmState::AdpcmState() : sample(-1), index(0)
{
}
