// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/FileManager.cpp and FileManager.h.
// License retained in ../rendering/WCH-LICENSE.txt.
namespace Structs {
struct FileEntry {
    char* dvdName;
    char* name;
};
}

// Partial storage view of the member pointer and its two-field index.
// Remaining FileManager storage and ownership semantics are unresolved.
class FileManager {
    struct MappingIndex {
        int count;
        Structs::FileEntry* entries;
    };
    MappingIndex* index;
public:
    int _GetNumMappings();
    const char* _GetDvdName(int);
    int _Debug_GetMaxFileCount();
};

int FileManager::_GetNumMappings()
{
    return index->count;
}

const char* FileManager::_GetDvdName(int id)
{
    return index->entries[id].dvdName;
}

int FileManager::_Debug_GetMaxFileCount()
{
    return index->count;
}
