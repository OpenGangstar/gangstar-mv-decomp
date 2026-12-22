// Reconstructed from Miami retail assembly.
// SoundManager::stop: big sounds stop through the media player, pooled sounds
// leave the playing list.

extern bool gUseSounds;
extern const short SOUND_FILES_PRIORITY[];
extern float SOUND_PITCH[];
extern long SOUND_STARTED_TIME[];

extern "C" {
int sprintf(char* buffer, const char* format, ...);
void* memmove(void* destination, const void* source, unsigned int size);
void nativeStopSound(int sound, int channel);
void nativeStopSoundBig(int sound);
}

struct PlayingSound {
    int sound;
    int channel;
    long startTime;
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
    void stop(int sound, int channel, float fade);

private:
    int unknown00[2];
    PlayingSoundList playing;               // +8
};

void SoundManager::stop(int sound, int channel, float fade)
{
    if (!gUseSounds)
        return;

    if (SOUND_FILES_PRIORITY[sound] == 0) {
        SOUND_STARTED_TIME[sound] = -1;
        nativeStopSoundBig(sound);
        return;
    }

    for (PlayingSoundList::iterator it = playing.begin(); it != playing.end(); ++it) {
        if ((*it)->sound == sound) {
            char* text = new char[200];
            sprintf(text, "erasing:%d %d %ld", (*it)->sound, (*it)->channel, (*it)->startTime);
            delete text;
            SOUND_PITCH[sound] = 1.0f;
            playing.erase(it);
            nativeStopSound(sound, 0);
            return;
        }
    }
}
