// Reconstructed from Miami retail assembly.
// SoundManager::stopAllSounds (near match, see SoundManagerStopAllSounds.md).

namespace glitch {
namespace core {
template <class T> class vector3d;
}
}

extern bool gUseSounds;
extern const char* playlists[];

extern "C" {
unsigned int strlen(const char* text);
char* strcpy(char* destination, const char* source);
void* memcpy(void* destination, const void* source, unsigned int size);
void* memmove(void* destination, const void* source, unsigned int size);
void nativeStopAllSounds();
}

struct PlayingSound {
    int sound;
};

inline void* copyTrivial(const void* first, const void* last, void* result)
{
    unsigned int size = (const char*)last - (const char*)first;
    return size ? (void*)((char*)memmove(result, first, size) + size) : result;
}

struct PlayingSoundList {
    typedef PlayingSound** iterator;

    iterator begin() { return start; }
    iterator end() { return finish; }
    bool empty() const { return start == finish; }
    iterator erase(iterator position)
    {
        if (position + 1 != end())
            copyTrivial(position + 1, finish, position);
        --finish;
        return position;
    }

    PlayingSound** start;
    PlayingSound** finish;
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stop(int sound, int channel, float fade);
    float getSfxVolume() const;
    int playEx(int sound, const glitch::core::vector3d<float>* position, bool loop, float volume, int priority,
               bool sfx, float pitch, void (*callback)());

    void getPlaylistName(int index, char* name) const;
    void stopAllSounds(int mode);
    static int playSoundCallback(int sound, bool loop, float volume, float pitch);

private:
    int unknown00[2];
    PlayingSoundList playing;               // +8
    unsigned char unknown010[572 - 16];
    bool paused;                            // +572
};

void SoundManager::stopAllSounds(int mode)
{
    if (gUseSounds) {
        switch (mode) {
        case 0:
            nativeStopAllSounds();
            while (!playing.empty())
                stop((*playing.begin())->sound, 0, 0.0f);
            break;
        case 1:
            break;
        case 2:
            while (!playing.empty())
                playing.erase(playing.begin());
            break;
        }
        paused = true;
    }
}

