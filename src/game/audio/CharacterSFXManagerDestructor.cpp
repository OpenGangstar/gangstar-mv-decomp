// Reconstructed from Miami retail assembly.
// CharacterSFXManager has no West Coast Hustle counterpart. Partial Miami
// ABI views only: sound-set records own many sound-id arrays whose meaning
// is not yet established, so they are named by byte offset.

template<class T>
inline void SAFE_DELETE_ARRAY(T*& pointer)
{
    if (pointer)
        delete[] pointer;
    pointer = 0;
}

struct CharacterSoundSet {
    unsigned char unobserved0[4];
    int* array4; // 4
    unsigned char unobserved8[4];
    int* array12; // 12
    unsigned char unobserved16[4];
    int* array20; // 20
    unsigned char unobserved24[4];
    int* array28; // 28
    unsigned char unobserved32[4];
    int* array36; // 36
    unsigned char unobserved40[4];
    int* array44; // 44
    unsigned char unobserved48[4];
    int* array52; // 52
    unsigned char unobserved56[4];
    int* array60; // 60
    unsigned char unobserved64[4];
    int* array68; // 68
    unsigned char unobserved72[4];
    int* array76; // 76
    unsigned char unobserved80[4];
    int* array84; // 84
    unsigned char unobserved88[4];
    int* array92; // 92
    unsigned char unobserved96[4];
    int* array100; // 100
    unsigned char unobserved104[4];
    int* array108; // 108
    const char* name; // 112
    unsigned char unobserved116[4];
    int* array120; // 120
    unsigned char unobserved124[4];
    int* array128; // 128
    unsigned char unobserved132[4];
    int* array136; // 136
    unsigned char unobserved140[4];
    int* array144; // 144
    unsigned char unobserved148[4];
    int* array152; // 152
    unsigned char unobserved156[4];
    int* array160; // 160
    unsigned char unobserved164[4];
    int* array168; // 168
};

struct DefaultSoundSet {
    unsigned char unobserved0[4];
    int* array4; // 4
    unsigned char unobserved8[4];
    int* array12; // 12
    unsigned char unobserved16[4];
    int* array20; // 20
    unsigned char unobserved24[4];
    int* array28; // 28
    unsigned char unobserved32[4];
    int* array36; // 36
    unsigned char unobserved40[4];
    int* array44; // 44
    unsigned char unobserved48[4];
    int* array52; // 52
    unsigned char unobserved56[4];
    int* array60; // 60
    unsigned char unobserved64[4];
    int* array68; // 68
    unsigned char unobserved72[4];
    int* array76; // 76
    unsigned char unobserved80[4];
    int* array84; // 84
    unsigned char unobserved88[4];
    int* array92; // 92
    unsigned char unobserved96[4];
    int* array100; // 100
    unsigned char unobserved104[4];
    int* array108; // 108
    unsigned char unobserved112[4];
    int* array116; // 116
    unsigned char unobserved120[4];
    int* array124; // 124
    unsigned char unobserved128[4];
    int* array132; // 132
};

struct AnimationSoundSet {
    int unknown0;
    int* sounds; // 4
    int soundSet; // 8
};

class CharacterSFXManager {
public:
    ~CharacterSFXManager();

private:
    int soundSetCount; // 0
    int animationSoundSetCount; // 4
    CharacterSoundSet** soundSets; // 8
    DefaultSoundSet* defaultSoundSet; // 12
    AnimationSoundSet** animationSoundSets; // 16
};

CharacterSFXManager::~CharacterSFXManager()
{
    for (int i = 0; i < soundSetCount; ++i) {
        SAFE_DELETE_ARRAY(soundSets[i]->array152);
        SAFE_DELETE_ARRAY(soundSets[i]->array168);
        SAFE_DELETE_ARRAY(soundSets[i]->array136);
        SAFE_DELETE_ARRAY(soundSets[i]->array144);
        SAFE_DELETE_ARRAY(soundSets[i]->array160);
        SAFE_DELETE_ARRAY(soundSets[i]->array4);
        SAFE_DELETE_ARRAY(soundSets[i]->array20);
        SAFE_DELETE_ARRAY(soundSets[i]->array12);
        SAFE_DELETE_ARRAY(soundSets[i]->array68);
        SAFE_DELETE_ARRAY(soundSets[i]->array76);
        SAFE_DELETE_ARRAY(soundSets[i]->array28);
        SAFE_DELETE_ARRAY(soundSets[i]->array52);
        SAFE_DELETE_ARRAY(soundSets[i]->array128);
        SAFE_DELETE_ARRAY(soundSets[i]->array92);
        SAFE_DELETE_ARRAY(soundSets[i]->array108);
        SAFE_DELETE_ARRAY(soundSets[i]->array120);
        SAFE_DELETE_ARRAY(soundSets[i]->array84);
        SAFE_DELETE_ARRAY(soundSets[i]->array60);
        SAFE_DELETE_ARRAY(soundSets[i]->array44);
        SAFE_DELETE_ARRAY(soundSets[i]->array36);
        SAFE_DELETE_ARRAY(soundSets[i]->array100);
        delete soundSets[i];
    }
    SAFE_DELETE_ARRAY(soundSets);
    SAFE_DELETE_ARRAY(defaultSoundSet->array76);
    SAFE_DELETE_ARRAY(defaultSoundSet->array36);
    SAFE_DELETE_ARRAY(defaultSoundSet->array116);
    SAFE_DELETE_ARRAY(defaultSoundSet->array100);
    SAFE_DELETE_ARRAY(defaultSoundSet->array28);
    SAFE_DELETE_ARRAY(defaultSoundSet->array68);
    SAFE_DELETE_ARRAY(defaultSoundSet->array60);
    SAFE_DELETE_ARRAY(defaultSoundSet->array52);
    SAFE_DELETE_ARRAY(defaultSoundSet->array44);
    SAFE_DELETE_ARRAY(defaultSoundSet->array84);
    SAFE_DELETE_ARRAY(defaultSoundSet->array92);
    SAFE_DELETE_ARRAY(defaultSoundSet->array12);
    SAFE_DELETE_ARRAY(defaultSoundSet->array20);
    SAFE_DELETE_ARRAY(defaultSoundSet->array4);
    SAFE_DELETE_ARRAY(defaultSoundSet->array124);
    SAFE_DELETE_ARRAY(defaultSoundSet->array132);
    SAFE_DELETE_ARRAY(defaultSoundSet->array108);
    delete defaultSoundSet;
    for (int i = 0; i < animationSoundSetCount; ++i) {
        SAFE_DELETE_ARRAY(animationSoundSets[i]->sounds);
        delete animationSoundSets[i];
    }
    SAFE_DELETE_ARRAY(animationSoundSets);
}
