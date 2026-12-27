// FileManager::_GetFirstIdFromPrefix, a function of the retail file FileManager.cpp. It is the only one that
// still needs -fno-ivopts: with GCC's default, the entry table is loaded after strlen, retail loads it before.
// The other functions of the file are in FileManager.cpp.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/FileManager.cpp. See src/game/world/WCH-LICENSE.txt.

extern "C" {
__SIZE_TYPE__ strlen(const char*) __attribute__((pure));
int strncmp(const char*, const char*, __SIZE_TYPE__) __attribute__((pure));
int strncasecmp(const char*, const char*, __SIZE_TYPE__) __attribute__((pure));
}

namespace Structs {
struct FileEntry {
    char* dvdName; // +0
    char* name;    // +4
};
}

class FileManager {
public:
    int _GetFirstIdFromPrefix(const char* prefix);

private:
    struct MappingIndex {
        int count;
        Structs::FileEntry* entries;
    };
    MappingIndex* index; // +0
};

int FileManager::_GetFirstIdFromPrefix(const char* prefix)
{
    for (int i = 0; i < index->count; ++i) {
        const char* name = index->entries[i].name;
        if (!strncmp(name, prefix, strlen(prefix)) || !strncasecmp(name, prefix, strlen(prefix))) return i;
    }
    return -1;
}
