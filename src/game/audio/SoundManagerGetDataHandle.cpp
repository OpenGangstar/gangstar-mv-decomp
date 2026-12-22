// Reconstructed from Miami retail assembly.
// SoundManager::_getDataHandle opens a sound's vox data source and keeps a
// preloaded copy when asked to.

extern "C" char* strstr(const char* haystack, const char* needle);

namespace vox {

class DataHandle {
public:
    DataHandle(const DataHandle& other);
    ~DataHandle();
    DataHandle& operator=(const DataHandle& other);

private:
    int unknown00[10];
};

class VoxEngine {
public:
    static VoxEngine* GetVoxEngine();
    bool IsReady(DataHandle& handle);
};

class VoxUtils {
public:
    static DataHandle LoadDataSourceFromFile(const char* path, int mode, int group);
};

}

class FileManager {
public:
    const char* _GetDvdName(int id);

    static FileManager* s_mgr;
};

struct SoundSlot {
    int type;                               // +0
    int unknown04[2];
    bool loaded;                            // +12
    vox::DataHandle handle;                 // +16
};

class SoundManager {
public:
    vox::DataHandle _getDataHandle(int id, bool preload);
    int _getResId(int id);

private:
    unsigned char unknown000[592];
    SoundSlot* slots;                       // +592
};

vox::DataHandle SoundManager::_getDataHandle(int id, bool preload)
{
    int resId = _getResId(id);
    const char* name = FileManager::s_mgr->_GetDvdName(resId);
    int group;
    if (strstr(name, "m_") && !strstr(name, "sfx_")) {
        slots[id].type = 0x400000;
        group = 1;
    } else if (strstr(name, "cin_")) {
        slots[id].type = 0x800000;
        group = 4;
    } else if (strstr(name, "int_")) {
        slots[id].type = 0;
        group = 8;
    } else {
        slots[id].type = 0;
        group = 2;
    }

    vox::VoxEngine* engine = vox::VoxEngine::GetVoxEngine();
    if (preload && !slots[id].loaded) {
        slots[id].handle = vox::VoxUtils::LoadDataSourceFromFile(name, 1, group);
        if (engine->IsReady(slots[id].handle))
            slots[id].loaded = true;
    }
    if (slots[id].loaded)
        return slots[id].handle;
    return vox::VoxUtils::LoadDataSourceFromFile(name, 1, group);
}
