// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/FileManager.cpp:18. See src/game/world/WCH-LICENSE.txt.

namespace Structs {
struct FileEntry {
    char* dvdName; // +0
    char* name;    // +4
};
}

class FileManager {
public:
    Structs::FileEntry* _GetMapping(int id);
    int _GetFileSize(int id);
    const char* _GetName(int id);

private:
    struct MappingIndex {
        int count;
        Structs::FileEntry* entries;
    };
    struct ResourceState {
        int references; // +0
        void* data;     // +4
        int size;       // +8
        bool loaded;    // +12
    };
    MappingIndex* index;      // +0
    void* unknown4;           // +4
    ResourceState* resources; // +8
};

Structs::FileEntry* FileManager::_GetMapping(int id) { return &index->entries[id]; }
int FileManager::_GetFileSize(int id) { return resources[id].size; }
const char* FileManager::_GetName(int id) { return index->entries[id].name; }
