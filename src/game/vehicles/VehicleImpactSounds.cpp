// Reconstructed from Miami retail assembly (Vehicle random impact sound
// getters; the Boat getters moved to the tu-boat unit). No WCH counterpart exists for these bodies.
// Retail binds these WEAK (header-inline virtuals); the weak attribute keeps
// that binding for out-of-line definitions. Bionic's rand() is lrand48().

extern "C" long lrand48();

static inline int rand()
{
    return (int)lrand48();
}

class Vehicle {
public:
    int getHardImpactSound();
    int getMediumImpactSound();
    int getSmallImpactSound();

    static const int s_smallImpactSounds[3];
    static const int s_mediumImpactSounds[3];
    static const int s_hardImpactSounds[3];
};

__attribute__((weak)) int Vehicle::getHardImpactSound()
{
    return s_hardImpactSounds[rand() % 3];
}

__attribute__((weak)) int Vehicle::getMediumImpactSound()
{
    return s_mediumImpactSounds[rand() % 3];
}

__attribute__((weak)) int Vehicle::getSmallImpactSound()
{
    return s_smallImpactSounds[rand() % 3];
}
