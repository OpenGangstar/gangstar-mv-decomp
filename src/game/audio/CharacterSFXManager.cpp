// Reconstructed from Miami retail assembly.
// CharacterSFXManager.cpp translation unit (retail file symbol index 16653).
// CharacterSFXManager has no West Coast Hustle counterpart. Partial Miami
// ABI views only: Character dispatch slots are named by observed use, and
// sound-set records own many sound-id arrays whose meaning is not yet
// established, so they are named by byte offset.

extern "C" int strcmp(const char*, const char*);
extern "C" long lrand48();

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

class DataStream {
public:
    int ReadInt();
};

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

namespace Structs {
// Generated reader (readstrct_CharacterSoundFX.h): a counted int array followed
// by one int. Header-inline (WEAK in retail) and called only by the unmatched
// constructor, so `used` emits it (kept_weak).
struct AnimationSoundMap {
    __attribute__((used)) void Read(DataStream& stream)
    {
        count = stream.ReadInt();
        sounds = static_cast<int*>(CustomAlloc(static_cast<unsigned int>(count) * sizeof(int),
            "..\\..\\..\\project_vs2008/..\\sources/Generated/readstrct_CharacterSoundFX.h", 11, 2));
        for (int i = 0; i < count; ++i)
            sounds[i] = stream.ReadInt();
        soundSet = stream.ReadInt();
    }

    int count;
    int* sounds; // 4
    int soundSet; // 8
};
}

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
} }

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

class Weapon {
public:
    int getWeaponType() const;
};

class Character;

struct CharacterDispatch {
    unsigned int unknown0[23];
    glitch::core::vector3d<float> (*getPosition)(const Character*); // +92
    unsigned int unknown96[55];
    Weapon* (*getCurrentWeapon)(Character*); // +316
};

class LevelObject {
public:
    const CharacterDispatch* dispatch;
};

class Character : public LevelObject {
public:
    bool isCurrentPlayer() const;

    unsigned char unobserved4[1492];
    int soundSet; // 1496
    int* lastSounds; // 1500
};

class GameObjectManager {
public:
    static bool isCritter(LevelObject* object);
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
    void fireAndForget(int sound, const glitch::core::vector3d<float>& position, bool loop, int flags)
    {
        fireAndForget(sound, &position, loop, flags);
    }
};

enum { WEAPON_TYPE_MELEE_BLADE = 2, CRITTER_ATTACK_SFX = 34 };

class CharacterSFXManager {
public:
    ~CharacterSFXManager();
    static void deleteInstance();

    int getAnimationSoundSet(int animation) const;
    int getSoundSet(const char* name) const;
    int randomExclude(int& index, int count) const;
    void playMeleeWooshSFX(Character* character, int sound) const;
    bool playSFX(Character* character, int type) const;
    void playMeleeAttackSFX(Character* character, int sound) const;

    static CharacterSFXManager* s_instance;

private:
    int getRandomSFX(int soundSet, int type, int& last) const;

    int soundSetCount; // 0
    int animationSoundSetCount; // 4
    CharacterSoundSet** soundSets; // 8
    DefaultSoundSet* defaultSoundSet; // 12
    Structs::AnimationSoundMap** animationSoundSets; // 16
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

void CharacterSFXManager::playMeleeWooshSFX(Character* character, int sound) const
{
    if (GameObjectManager::isCritter(character))
        return;
    if (character->dispatch->getCurrentWeapon(character)->getWeaponType() == WEAPON_TYPE_MELEE_BLADE)
        SoundManager::getInstance()->fireAndForget(sound + 212, character->dispatch->getPosition(character), false, 0);
    else
        SoundManager::getInstance()->fireAndForget(sound + 224, character->dispatch->getPosition(character), false, 0);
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

bool CharacterSFXManager::playSFX(Character* character, int type) const
{
    int sfx = getRandomSFX(character->soundSet, type, character->lastSounds[type]);
    if (sfx < 0)
        return false;
    if (character->isCurrentPlayer())
        SoundManager::getInstance()->fireAndForget(sfx, 0, false, 0);
    else
        SoundManager::getInstance()->fireAndForget(sfx, character->dispatch->getPosition(character), false, 0);
    return true;
}

void CharacterSFXManager::playMeleeAttackSFX(Character* character, int sound) const
{
    if (GameObjectManager::isCritter(character)) {
        playSFX(character, CRITTER_ATTACK_SFX);
        return;
    }
    if (character->dispatch->getCurrentWeapon(character)->getWeaponType() == WEAPON_TYPE_MELEE_BLADE)
        SoundManager::getInstance()->fireAndForget(sound + 209, character->dispatch->getPosition(character), false, 0);
    else
        SoundManager::getInstance()->fireAndForget(sound + 221, character->dispatch->getPosition(character), false, 0);
}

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

void CharacterSFXManager::deleteInstance()
{
    delete s_instance;
    s_instance = 0;
}
