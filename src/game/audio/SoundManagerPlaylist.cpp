// Reconstructed from Miami retail assembly.
// SoundManager playlist naming and the play callback.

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
}

class SoundManager {
public:
    static SoundManager* getInstance();
    float getSfxVolume() const;
    int playEx(int sound, const glitch::core::vector3d<float>* position, bool loop, float volume, int priority,
               bool sfx, float pitch, void (*callback)());

    void getPlaylistName(int index, char* name) const;
    static int playSoundCallback(int sound, bool loop, float volume, float pitch);

};

void SoundManager::getPlaylistName(int index, char* name) const
{
    if (index < -1) {
        strcpy(name, "GANGSTAR_NONE");
    } else if (index == -1) {
        strcpy(name, "GANGSTAR_ALL_SONGS");
    } else {
        const char* playlist = playlists[index];
        if (strlen(playlist) > 127) {
            memcpy(name, playlist, 127);
            name[127] = 0;
        } else {
            strcpy(name, playlist);
        }
    }
}

int SoundManager::playSoundCallback(int sound, bool loop, float volume, float pitch)
{
    if (!gUseSounds)
        return -1;
    return getInstance()->playEx(sound, 0, loop, volume * 0.01f * getInstance()->getSfxVolume(), 0, true, pitch, 0);
}
