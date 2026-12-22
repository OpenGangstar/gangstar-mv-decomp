// Reconstructed from Miami retail assembly.
// AndroidGetSoundFielName (sic, retail spelling).

class FileManager {
public:
    static FileManager* s_mgr;
    const char* _GetDvdName(int index);
};

const char* AndroidGetSoundFielName(int index)
{
    return FileManager::s_mgr->_GetDvdName(index);
}
