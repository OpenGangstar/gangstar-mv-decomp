// Reconstructed from Miami retail assembly.
// CarSounds::RegisterCallbacks and CarSounds::Clean.

class CarSoundCallbacks {
public:
    CarSoundCallbacks& operator=(const CarSoundCallbacks& other);

    void* callbacks[4];
};

class SoundFade {
public:
    static void Clean();
};

class CarSounds {
public:
    static void RegisterCallbacks(const CarSoundCallbacks& callbacks);
    static void UnregisterCallbacks();
    static void Clean();

    static CarSoundCallbacks s_SoundCallbacks;
    static bool s_onOffFadingInitialized;
};

void CarSounds::RegisterCallbacks(const CarSoundCallbacks& callbacks)
{
    s_SoundCallbacks = callbacks;
}

void CarSounds::Clean()
{
    s_onOffFadingInitialized = false;
    SoundFade::Clean();
    UnregisterCallbacks();
}
