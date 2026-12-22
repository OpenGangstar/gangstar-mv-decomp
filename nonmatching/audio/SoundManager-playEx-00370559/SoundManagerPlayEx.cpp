// SoundManager::playEx(...), Miami reconstruction from retail assembly.
// WCH (gangstar-wch 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/audio/SoundManager.cpp:308)
// only forwards to nativePlaySoundBig. Miami adds:
// - sound banks: ids above 1612 are loaded per bank, swapping the current bank when needed;
// - tracking of looped sounds with a known length;
// - per-sound pitch and start time;
// - debug logging.
// Partial ABI views only.

extern "C" {
int sprintf(char* buffer, const char* format, ...);
void* memmove(void* destination, const void* source, unsigned int size);
int nativePlaySound(int sound, int instance, float volume, float pitch);
int nativePlaySoundBig(int sound, float volume, bool loop);
int nativeLoadSound(int sound, int instance);
int nativeUnloadSound(int sound, int instance);
int nativeSetPitch(int sound, int instance, float pitch);
void appDebugLog(const char* tag, const char* message, ...);
}

void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int pool);

extern bool gUseSounds;
extern short SOUND_FILES_PRIORITY[];
extern int Sound_Lengths[];
extern float SOUND_PITCH[];
extern int SOUND_STARTED_TIME[];

namespace glitch { namespace core {
template<class T> class vector3d;
} }

struct LoopedSound {
    int id;
    int length;
    int startTime;
};

// STLport vector<LoopedSound*> with the game's allocator, push_back and growth inlined.
struct LoopedSoundVector {
    unsigned int size() const { return finish - start; }

    void push_back(LoopedSound* const& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            insertOverflow(finish, value);
        }
    }

    void insertOverflow(LoopedSound** position, LoopedSound* const& value)
    {
        const unsigned int oldSize = size();
        const unsigned int one = 1;
        unsigned int length = oldSize + (oldSize < one ? one : oldSize);
        LoopedSound** newStart = static_cast<LoopedSound**>(CustomAlloc(length * sizeof(LoopedSound*)));
        unsigned int bytes = reinterpret_cast<char*>(position) - reinterpret_cast<char*>(start);
        LoopedSound** newFinish = bytes
            ? reinterpret_cast<LoopedSound**>(static_cast<char*>(memmove(newStart, start, bytes)) + bytes)
            : newStart;
        *newFinish++ = value;
        CustomFree(start, 0);
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }

    LoopedSound** start;
    LoopedSound** finish;
    LoopedSound** endOfStorage;
};

class SoundManager {
public:
    int playEx(int id, const glitch::core::vector3d<float>* position, bool loop, float volume,
               int priority, bool restricted, float pitch, void (*onEnd)());

private:
    unsigned char unobserved0[8];
    LoopedSoundVector loopedSounds; // 8
    int currentTime;                // 20
    unsigned char unobserved24[549];
    bool soundsBlocked;             // 573
    unsigned char unobserved574[66];
    int currentBank;                // 640
    int banks[12][2];               // 644: first and last sound id of each bank
};

int SoundManager::playEx(int id, const glitch::core::vector3d<float>*, bool loop, float, int, bool,
                         float pitch, void (*)())
{
    if (gUseSounds && !soundsBlocked) {
        if (SOUND_FILES_PRIORITY[id] == 0) {
            SOUND_STARTED_TIME[id] = currentTime;
            return nativePlaySoundBig(id, 50.0f, loop);
        }

        if (id > 1612) {
            if (id < banks[currentBank][0] || id > banks[currentBank][1]) {
                for (int sound = banks[currentBank][0]; sound <= banks[currentBank][1]; ++sound)
                    nativeUnloadSound(sound, 0);
                for (int bank = 0; bank < 12; ++bank) {
                    if (id >= banks[bank][0] && id <= banks[bank][1])
                        currentBank = bank;
                }
                for (int sound = banks[currentBank][0]; sound <= banks[currentBank][1]; ++sound)
                    nativeLoadSound(sound, SOUND_FILES_PRIORITY[sound]);
            }
        }

        if (Sound_Lengths[id] > 0 && loop) {
            for (LoopedSound** it = loopedSounds.start; it != loopedSounds.finish; ++it) {
                if ((*it)->id == id) {
                    SOUND_PITCH[id] = pitch;
                    return nativeSetPitch(id, 0, pitch);
                }
            }
            LoopedSound* sound = new LoopedSound;
            sound->id = id;
            sound->length = Sound_Lengths[id];
            sound->startTime = currentTime;
            loopedSounds.push_back(sound);
            char* message = new char[200];
            sprintf(message, "Inserting:%d %d %l", id, Sound_Lengths[id], currentTime);
            delete message;
        }

        SOUND_PITCH[id] = pitch;
        char* message = new char[200];
        sprintf(message, "PLAYEX:%d", id);
        appDebugLog("SOUNDS-VV", message);
        delete message;
        return nativePlaySound(id, SOUND_FILES_PRIORITY[id], 50.0f, pitch);
    }
    return -1;
}
