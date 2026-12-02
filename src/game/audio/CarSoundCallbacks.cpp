// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/CarSounds.cpp and CarSoundCallbacks.h.
// License retained in ../rendering/WCH-LICENSE.txt.
// Callback signatures follow the reference provisionally. Constructor
// stores and this assignment establish five consecutive pointer words.
struct CarSoundCallbacks {
    bool (*isSoundPlaying)(int, int);
    int (*play)(int, bool, float, float);
    void (*stop)(int, int);
    void (*setPitch)(int, int, float);
    void (*setVolume)(int, int, float);

    CarSoundCallbacks& operator=(const CarSoundCallbacks&);
};

CarSoundCallbacks& CarSoundCallbacks::operator=(const CarSoundCallbacks& other)
{
    isSoundPlaying = other.isSoundPlaying;
    play = other.play;
    stop = other.stop;
    setPitch = other.setPitch;
    setVolume = other.setVolume;
    return *this;
}
