// SoundManager::init(), Miami reconstruction from retail assembly.
// WCH (gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/SoundManager.cpp:46) only sets the initialised flag. Miami also configures the
// vox engine, gives the listed effect sounds their own priority bank and clears every sound's
// four channel slots. Partial ABI views; the bank and parameter meanings are inferred.

extern "C" char* strstr(const char* haystack, const char* needle);

namespace vox {
class DataHandle {
public:
    ~DataHandle();

private:
    unsigned char storage[40];
};

enum PriorityBankBehavior { PRIORITY_BANK_BEHAVIOR_2 = 2 };

class VoxEngine {
public:
    static VoxEngine* GetVoxEngine();
    void Set3DGeneralParameteri(int parameter, int value);
    void Set3DGeneralParameterf(int parameter, float value);
    void SetPriorityBank(int bank, int priority, int voices, PriorityBankBehavior behavior);
    void SetPriorityBankId(DataHandle& handle, int bank);
};
}

class FileManager {
public:
    const char* _GetDvdName(int resourceId);

    static FileManager* s_mgr;
};

class CSound;

class SoundManager {
public:
    void init();

private:
    int _getResId(int soundId);
    vox::DataHandle _getDataHandle(int id, bool stream);

    unsigned char unobserved0[28];
    CSound* (*soundSlots)[4]; // 28
    unsigned char unobserved32[528];
    unsigned int flags; // 560: 2 initialised
    unsigned char unobserved564[32];
    int soundCount; // 596
};

void SoundManager::init()
{
    if (flags & 2)
        return;
    flags |= 2;

    vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
    engine->Set3DGeneralParameteri(2, 4);
    engine->Set3DGeneralParameterf(0, 1.1f);
    engine->SetPriorityBank(1, -1000, 10, vox::PRIORITY_BANK_BEHAVIOR_2);

    for (int i = 0; i < soundCount; ++i) {
        int resId = _getResId(i);
        const char* name = FileManager::s_mgr->_GetDvdName(resId);
        if (strstr(name, "sfx_") || strstr(name, "vfx_")) {
            vox::DataHandle handle = _getDataHandle(i, true);
            switch (i) {
            case 207:
            case 208:
            case 242:
            case 243:
            case 244:
            case 245:
            case 258:
            case 259:
                engine->SetPriorityBankId(handle, 1);
                break;
            }
        }
        for (int channel = 0; channel < 4; ++channel)
            soundSlots[i][channel] = 0;
    }
}
