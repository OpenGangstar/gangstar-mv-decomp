// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/CarSounds.cpp. License in ../rendering/WCH-LICENSE.txt.

// Partial layout follows the Miami getters. The constructor leaves gain untouched.
class SoundFade {
    float gain;
    int remainingFrames;
    int fadeState;

public:
    SoundFade();
};

SoundFade::SoundFade()
{
    fadeState = 0;
    remainingFrames = 0;
}
