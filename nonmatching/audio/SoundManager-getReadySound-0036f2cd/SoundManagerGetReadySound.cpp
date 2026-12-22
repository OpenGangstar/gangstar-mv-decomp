// SoundManager::_getReadySound(), Miami reconstruction from retail assembly.
// WCH (gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/SoundManager.cpp:717) recycles OpenAL pool sounds. Miami instead rotates
// through four channel slots per sound and builds a missing slot's CSound from a vox data
// handle. The free-sound stack and the slot table are partial ABI views; names are inferred.

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

namespace vox {
class DataHandle {
public:
    DataHandle(const DataHandle& other);
    ~DataHandle();

private:
    unsigned char storage[40];
};

class VoxEngine {
public:
    static VoxEngine* GetVoxEngine();
};
}

class FileManager {
public:
    const char* _GetDvdName(int resourceId);

    static FileManager* s_mgr;
};

class CSound {
public:
    CSound();
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void Stop(int fade); // +12
    void Init(vox::DataHandle data, const char* name);

private:
    unsigned char unobserved4[85];
public:
    bool finished; // 89

private:
    unsigned char unobserved90[38]; // sizeof(CSound) == 128
};

struct SoundEntry {
    int unknown0;
    int channel; // +4
    unsigned char unobserved8[48];
};

class SoundManager {
public:
    int _getReadySound(int id);

private:
    vox::DataHandle _getDataHandle(int id, bool stream);

    unsigned char unobserved0[28];
    CSound* (*soundSlots)[4]; // 28
    unsigned char unobserved32[4];
    int freeSoundCount;       // 36
    CSound* freeSounds[138];  // 40
    SoundEntry* soundEntries; // 592
};

int SoundManager::_getReadySound(int id)
{
    for (int attempt = 0; attempt < 4; ++attempt) {
        soundEntries[id].channel++;
        if (soundEntries[id].channel > 3)
            soundEntries[id].channel = 0;
        int channel = soundEntries[id].channel;
        CSound* sound = soundSlots[id][channel];
        if (!sound) {
            vox::VoxEngine::GetVoxEngine();
            vox::DataHandle handle = _getDataHandle(id, false);
            if (freeSoundCount != 0)
                sound = freeSounds[--freeSoundCount];
            else
                sound = new ("..\\..\\..\\project_vs2008/..\\sources\\IO\\Audio\\SoundManager.cpp", 8675, 1) CSound();
            sound->Init(handle, FileManager::s_mgr->_GetDvdName(id));
            soundSlots[id][channel] = sound;
            return channel;
        }
        if (sound->finished) {
            sound->Stop(0);
            return channel;
        }
    }
    return -1;
}
