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

class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream& source, int size);

private:
    char localBuffer[1024];
    int mode;
    char* data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class ResStream : public BufferStream {
public:
    ResStream(const char* filename, int mode);
    virtual ~ResStream();

private:
    bool unknown1053;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream& stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    int ReadInt();
    char* ReadAndAllocateString();

private:
    Stream* stream;
    bool swapBytes;
};

typedef char DataStreamStackSize[sizeof(DataStream) == 16 ? 1 : -1];
typedef char ResStreamStackSize[sizeof(ResStream) == 1056 ? 1 : -1];

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);
inline void* operator new(unsigned int, void* place) { return place; }

#define SOUND_FX_READ_FILE "..\\..\\..\\project_vs2008/..\\sources/Generated/readstrct_CharacterSoundFX.h"
#define SFX_MANAGER_FILE "..\\..\\..\\project_vs2008/..\\sources\\IO\\Audio\\CharacterSFXManager.cpp"

// One counted int array of a generated sound record. The line is the retail
// allocation line of that array in the generated header.
#define READ_SOUND_ARRAY(count, array, line) \
    count = stream.ReadInt(); \
    array = static_cast<int*>(CustomAlloc(static_cast<unsigned int>(count) * sizeof(int), \
        SOUND_FX_READ_FILE, line, 2)); \
    for (int i = 0; i < count; ++i) \
        array[i] = stream.ReadInt()

namespace Structs {
// Generated readers (readstrct_CharacterSoundFX.h), header-inline (WEAK in
// retail) and called by the CharacterSFXManager constructor.
struct AnimationSoundMap {
    void Read(DataStream& stream)
    {
        READ_SOUND_ARRAY(count, sounds, 11);
        soundSet = stream.ReadInt();
    }

    int count;
    int* sounds; // 4
    int soundSet; // 8
};

struct CommonCharacterSoundFX {
    void Read(DataStream& stream)
    {
        READ_SOUND_ARRAY(count0, array4, 151);
        READ_SOUND_ARRAY(count8, array12, 157);
        READ_SOUND_ARRAY(count16, array20, 163);
        READ_SOUND_ARRAY(count24, array28, 169);
        READ_SOUND_ARRAY(count32, array36, 175);
        READ_SOUND_ARRAY(count40, array44, 181);
        READ_SOUND_ARRAY(count48, array52, 187);
        READ_SOUND_ARRAY(count56, array60, 193);
        READ_SOUND_ARRAY(count64, array68, 199);
        READ_SOUND_ARRAY(count72, array76, 205);
        READ_SOUND_ARRAY(count80, array84, 211);
        READ_SOUND_ARRAY(count88, array92, 217);
        READ_SOUND_ARRAY(count96, array100, 223);
        READ_SOUND_ARRAY(count104, array108, 229);
        READ_SOUND_ARRAY(count112, array116, 235);
        READ_SOUND_ARRAY(count120, array124, 241);
        READ_SOUND_ARRAY(count128, array132, 247);
    }

    int count0;
    int* array4; // 4
    int count8;
    int* array12; // 12
    int count16;
    int* array20; // 20
    int count24;
    int* array28; // 28
    int count32;
    int* array36; // 36
    int count40;
    int* array44; // 44
    int count48;
    int* array52; // 52
    int count56;
    int* array60; // 60
    int count64;
    int* array68; // 68
    int count72;
    int* array76; // 76
    int count80;
    int* array84; // 84
    int count88;
    int* array92; // 92
    int count96;
    int* array100; // 100
    int count104;
    int* array108; // 108
    int count112;
    int* array116; // 116
    int count120;
    int* array124; // 124
    int count128;
    int* array132; // 132
};

struct CharacterSoundFX {
    void Read(DataStream& stream)
    {
        READ_SOUND_ARRAY(count0, array4, 21);
        READ_SOUND_ARRAY(count8, array12, 27);
        READ_SOUND_ARRAY(count16, array20, 33);
        READ_SOUND_ARRAY(count24, array28, 39);
        READ_SOUND_ARRAY(count32, array36, 45);
        READ_SOUND_ARRAY(count40, array44, 51);
        READ_SOUND_ARRAY(count48, array52, 57);
        READ_SOUND_ARRAY(count56, array60, 63);
        READ_SOUND_ARRAY(count64, array68, 69);
        READ_SOUND_ARRAY(count72, array76, 75);
        READ_SOUND_ARRAY(count80, array84, 81);
        READ_SOUND_ARRAY(count88, array92, 87);
        READ_SOUND_ARRAY(count96, array100, 93);
        READ_SOUND_ARRAY(count104, array108, 99);
        name = stream.ReadAndAllocateString();
        READ_SOUND_ARRAY(count116, array120, 106);
        READ_SOUND_ARRAY(count124, array128, 112);
        READ_SOUND_ARRAY(count132, array136, 118);
        READ_SOUND_ARRAY(count140, array144, 124);
        READ_SOUND_ARRAY(count148, array152, 130);
        READ_SOUND_ARRAY(count156, array160, 136);
        READ_SOUND_ARRAY(count164, array168, 142);
    }

    int count0;
    int* array4; // 4
    int count8;
    int* array12; // 12
    int count16;
    int* array20; // 20
    int count24;
    int* array28; // 28
    int count32;
    int* array36; // 36
    int count40;
    int* array44; // 44
    int count48;
    int* array52; // 52
    int count56;
    int* array60; // 60
    int count64;
    int* array68; // 68
    int count72;
    int* array76; // 76
    int count80;
    int* array84; // 84
    int count88;
    int* array92; // 92
    int count96;
    int* array100; // 100
    int count104;
    int* array108; // 108
    const char* name; // 112
    int count116;
    int* array120; // 120
    int count124;
    int* array128; // 128
    int count132;
    int* array136; // 136
    int count140;
    int* array144; // 144
    int count148;
    int* array152; // 152
    int count156;
    int* array160; // 160
    int count164;
    int* array168; // 168
};

typedef char CommonCharacterSoundFXSize[sizeof(CommonCharacterSoundFX) == 136 ? 1 : -1];
typedef char CharacterSoundFXSize[sizeof(CharacterSoundFX) == 172 ? 1 : -1];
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

struct PhonePerformance {
    unsigned char unknown0[3];
    bool allSounds; // +3
};

extern PhonePerformance gPhonePerf;

enum { ANIMATION_SOUND_LOW_PERFORMANCE_SKIP = 37 };

class CharacterSFXManager {
public:
    CharacterSFXManager();
    ~CharacterSFXManager();
    static void deleteInstance();

    int getAnimationSoundSet(int animation) const;
    int getSoundSet(const char* name) const;
    int randomExclude(int& index, int count) const;
    void playMeleeWooshSFX(Character* character, int sound) const;
    bool playSFX(Character* character, int type) const;
    void triggerAnimationMapSound(Character* character, int animation, int previousFrame,
                                  int currentFrame, bool wrapped) const;
    void playMeleeAttackSFX(Character* character, int sound) const;

    static CharacterSFXManager* s_instance;

private:
    int getRandomSFX(int soundSet, int type, int& last) const;

    int soundSetCount; // 0
    int animationSoundSetCount; // 4
    Structs::CharacterSoundFX** soundSets; // 8
    Structs::CommonCharacterSoundFX* defaultSoundSet; // 12
    Structs::AnimationSoundMap** animationSoundSets; // 16
};

CharacterSFXManager* CharacterSFXManager::s_instance;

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

// Animation sound times are stored as 30 fps frames and kept in milliseconds.
CharacterSFXManager::CharacterSFXManager()
{
    ResStream resource("./CharacterSoundFX.gmap", 1);
    DataStream data(resource, DataStream::LittleEndian);

    animationSoundSetCount = data.ReadInt();
    animationSoundSets = static_cast<Structs::AnimationSoundMap**>(CustomAlloc(
        animationSoundSetCount * sizeof(Structs::AnimationSoundMap*), SFX_MANAGER_FILE, 32, 2));
    for (int i = 0; i < animationSoundSetCount; ++i) {
        Structs::AnimationSoundMap* map =
            new (CustomAlloc(sizeof(Structs::AnimationSoundMap), SFX_MANAGER_FILE, 35, 1)) Structs::AnimationSoundMap();
        map->Read(data);
        animationSoundSets[i] = map;
        for (int j = 0; j < animationSoundSets[i]->count; ++j)
            animationSoundSets[i]->sounds[j] *= 1000.0f / 30.0f;
    }

    soundSetCount = data.ReadInt();
    soundSets = static_cast<Structs::CharacterSoundFX**>(CustomAlloc(
        soundSetCount * sizeof(Structs::CharacterSoundFX*), SFX_MANAGER_FILE, 48, 2));
    for (int i = 0; i < soundSetCount; ++i) {
        Structs::CharacterSoundFX* set =
            new (CustomAlloc(sizeof(Structs::CharacterSoundFX), SFX_MANAGER_FILE, 56, 1)) Structs::CharacterSoundFX();
        set->Read(data);
        soundSets[i] = set;
    }

    data.ReadInt();
    Structs::CommonCharacterSoundFX* common = new (CustomAlloc(sizeof(Structs::CommonCharacterSoundFX),
        SFX_MANAGER_FILE, 98, 1)) Structs::CommonCharacterSoundFX();
    common->Read(data);
    defaultSoundSet = common;

    data.Close();
    resource.Close();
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

// Types 21..37 come from the shared sound lists. When that list is empty, or
// for the other types, the sound comes from the character's own lists.
int CharacterSFXManager::getRandomSFX(int soundSet, int type, int& last) const
{
    switch (type) {
    case 21:
        if (defaultSoundSet->count72)
            return defaultSoundSet->array76[randomExclude(last, defaultSoundSet->count72)];
        break;
    case 22:
        if (defaultSoundSet->count32)
            return defaultSoundSet->array36[randomExclude(last, defaultSoundSet->count32)];
        break;
    case 23:
        if (defaultSoundSet->count112)
            return defaultSoundSet->array116[randomExclude(last, defaultSoundSet->count112)];
        break;
    case 24:
        if (defaultSoundSet->count96)
            return defaultSoundSet->array100[randomExclude(last, defaultSoundSet->count96)];
        break;
    case 25:
        if (defaultSoundSet->count24)
            return defaultSoundSet->array28[randomExclude(last, defaultSoundSet->count24)];
        break;
    case 26:
        if (defaultSoundSet->count64)
            return defaultSoundSet->array68[randomExclude(last, defaultSoundSet->count64)];
        break;
    case 27:
        if (defaultSoundSet->count56)
            return defaultSoundSet->array60[randomExclude(last, defaultSoundSet->count56)];
        break;
    case 28:
        if (defaultSoundSet->count48)
            return defaultSoundSet->array52[randomExclude(last, defaultSoundSet->count48)];
        break;
    case 29:
        if (defaultSoundSet->count40)
            return defaultSoundSet->array44[randomExclude(last, defaultSoundSet->count40)];
        break;
    case 30:
        if (defaultSoundSet->count80)
            return defaultSoundSet->array84[randomExclude(last, defaultSoundSet->count80)];
        break;
    case 31:
        if (defaultSoundSet->count88)
            return defaultSoundSet->array92[randomExclude(last, defaultSoundSet->count88)];
        break;
    case 32:
        if (defaultSoundSet->count8)
            return defaultSoundSet->array12[randomExclude(last, defaultSoundSet->count8)];
        break;
    case 33:
        if (defaultSoundSet->count16)
            return defaultSoundSet->array20[randomExclude(last, defaultSoundSet->count16)];
        break;
    case 34:
        if (defaultSoundSet->count0)
            return defaultSoundSet->array4[randomExclude(last, defaultSoundSet->count0)];
        break;
    case 35:
        if (defaultSoundSet->count120)
            return defaultSoundSet->array124[randomExclude(last, defaultSoundSet->count120)];
        break;
    case 36:
        if (defaultSoundSet->count128)
            return defaultSoundSet->array132[randomExclude(last, defaultSoundSet->count128)];
        break;
    case 37:
        if (defaultSoundSet->count104)
            return defaultSoundSet->array108[randomExclude(last, defaultSoundSet->count104)];
        break;
    }
    if (soundSet >= 0 && soundSet < soundSetCount) {
        switch (type) {
        case 0:
            if (soundSets[soundSet]->count148)
                return soundSets[soundSet]->array152[randomExclude(last, soundSets[soundSet]->count148)];
            break;
        case 1:
            if (soundSets[soundSet]->count164)
                return soundSets[soundSet]->array168[randomExclude(last, soundSets[soundSet]->count164)];
            break;
        case 2:
            if (soundSets[soundSet]->count132)
                return soundSets[soundSet]->array136[randomExclude(last, soundSets[soundSet]->count132)];
            break;
        case 3:
            if (soundSets[soundSet]->count140)
                return soundSets[soundSet]->array144[randomExclude(last, soundSets[soundSet]->count140)];
            break;
        case 4:
            if (soundSets[soundSet]->count156)
                return soundSets[soundSet]->array160[randomExclude(last, soundSets[soundSet]->count156)];
            break;
        case 5:
            if (soundSets[soundSet]->count0)
                return soundSets[soundSet]->array4[randomExclude(last, soundSets[soundSet]->count0)];
            break;
        case 6:
            if (soundSets[soundSet]->count16)
                return soundSets[soundSet]->array20[randomExclude(last, soundSets[soundSet]->count16)];
            break;
        case 7:
            if (soundSets[soundSet]->count24)
                return soundSets[soundSet]->array28[randomExclude(last, soundSets[soundSet]->count24)];
            break;
        case 8:
            if (soundSets[soundSet]->count8)
                return soundSets[soundSet]->array12[randomExclude(last, soundSets[soundSet]->count8)];
            break;
        case 9:
            if (soundSets[soundSet]->count64)
                return soundSets[soundSet]->array68[randomExclude(last, soundSets[soundSet]->count64)];
            break;
        case 10:
            if (soundSets[soundSet]->count72)
                return soundSets[soundSet]->array76[randomExclude(last, soundSets[soundSet]->count72)];
            break;
        case 11:
            if (soundSets[soundSet]->count48)
                return soundSets[soundSet]->array52[randomExclude(last, soundSets[soundSet]->count48)];
            break;
        case 12:
            if (soundSets[soundSet]->count124)
                return soundSets[soundSet]->array128[randomExclude(last, soundSets[soundSet]->count124)];
            break;
        case 13:
            if (soundSets[soundSet]->count88)
                return soundSets[soundSet]->array92[randomExclude(last, soundSets[soundSet]->count88)];
            break;
        case 14:
            if (soundSets[soundSet]->count104)
                return soundSets[soundSet]->array108[randomExclude(last, soundSets[soundSet]->count104)];
            break;
        case 15:
            if (soundSets[soundSet]->count116)
                return soundSets[soundSet]->array120[randomExclude(last, soundSets[soundSet]->count116)];
            break;
        case 16:
            if (soundSets[soundSet]->count80)
                return soundSets[soundSet]->array84[randomExclude(last, soundSets[soundSet]->count80)];
            break;
        case 17:
            if (soundSets[soundSet]->count56)
                return soundSets[soundSet]->array60[randomExclude(last, soundSets[soundSet]->count56)];
            break;
        case 18:
            if (soundSets[soundSet]->count40)
                return soundSets[soundSet]->array44[randomExclude(last, soundSets[soundSet]->count40)];
            break;
        case 19:
            if (soundSets[soundSet]->count32)
                return soundSets[soundSet]->array36[randomExclude(last, soundSets[soundSet]->count32)];
            break;
        case 20:
            if (soundSets[soundSet]->count96)
                return soundSets[soundSet]->array100[randomExclude(last, soundSets[soundSet]->count96)];
            break;
        }
    }
    return -1;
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

// Plays an animation's sound when the frame window (previous, current] passes one of its trigger
// frames. A wrapped window covers the frames outside it. Sound 37 is skipped on slow phones.
void CharacterSFXManager::triggerAnimationMapSound(Character* character, int animation,
                                                   int previousFrame, int currentFrame,
                                                   bool wrapped) const
{
    if (!gPhonePerf.allSounds
        && animationSoundSets[animation]->soundSet == ANIMATION_SOUND_LOW_PERFORMANCE_SKIP)
        return;

    Structs::AnimationSoundMap* triggers = animationSoundSets[animation];

    if (wrapped) {
        for (int i = triggers->count - 1; i >= 0; --i) {
            if (previousFrame <= triggers->sounds[i] || currentFrame > triggers->sounds[i]) {
                playSFX(character, triggers->soundSet);
                return;
            }
        }
    } else {
        for (int i = 0; i < triggers->count; ++i) {
            if (previousFrame >= triggers->sounds[i]) {
                bool starting = false;
                if (previousFrame == 0 && triggers->sounds[i] == 0)
                    starting = true;
                if (!starting)
                    continue;
            }
            if (currentFrame >= triggers->sounds[i]) {
                playSFX(character, triggers->soundSet);
                return;
            }
        }
    }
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
