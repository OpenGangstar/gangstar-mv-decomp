// Reconstructed from Miami retail assembly.
// CharacterSFXManager has no West Coast Hustle counterpart. Partial Miami
// ABI views only; sound-set record layouts beyond the read fields are
// unknown.

extern "C" int strcmp(const char*, const char*);
extern "C" long lrand48();

struct CharacterSoundSet {
    unsigned char unobserved0[112];
    const char* name; // 112
};

struct AnimationSoundSet {
    unsigned char unobserved0[8];
    int soundSet; // 8
};

class CharacterSFXManager {
public:
    int getAnimationSoundSet(int animation) const;
    int getSoundSet(const char* name) const;
    int randomExclude(int& index, int count) const;

private:
    int soundSetCount; // 0
    int unknown4;
    CharacterSoundSet** soundSets; // 8
    int unknown12;
    AnimationSoundSet** animationSoundSets; // 16
};

int CharacterSFXManager::getAnimationSoundSet(int animation) const
{
    return animationSoundSets[animation]->soundSet;
}

int CharacterSFXManager::getSoundSet(const char* name) const
{
    for (int i = 0; i < soundSetCount; ++i)
        if (strcmp(soundSets[i]->name, name) == 0)
            return i;
    return -1;
}

int CharacterSFXManager::randomExclude(int& index, int count) const
{
    if (count > 1) {
        if (index < 0) {
            index = lrand48() % count;
        } else {
            int last = count - 1;
            if (index == last)
                index = lrand48() % index;
            else if (index <= 0)
                index = lrand48() % last + 1;
            else if (lrand48() & 1)
                index = lrand48() % index;
            else {
                long random = lrand48();
                int current = index;
                index = current + 1 + random % (last - current);
            }
        }
    } else if (count == 1) {
        index = 0;
    }
    return index;
}
