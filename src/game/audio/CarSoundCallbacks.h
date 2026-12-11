#ifndef MIAMI_CAR_SOUND_CALLBACKS_H
#define MIAMI_CAR_SOUND_CALLBACKS_H

// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained in src/game/rendering/WCH-LICENSE.txt.
// Miami establishes five consecutive pointer words. The callback signatures
// remain inferred from the WCH declaration and Miami callback symbols.
struct CarSoundCallbacks {
    bool (*isSoundPlaying)(int, int);
    int (*play)(int, bool, float, float);
    void (*stop)(int, int);
    void (*setPitch)(int, int, float);
    void (*setVolume)(int, int, float);

    CarSoundCallbacks();
    ~CarSoundCallbacks();
    CarSoundCallbacks& operator=(const CarSoundCallbacks&);
};

#endif
