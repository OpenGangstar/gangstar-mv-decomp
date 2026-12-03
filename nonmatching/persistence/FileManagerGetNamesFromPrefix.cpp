// Adapted from Gangstar: West Coast Hustle, commit 69988911f45f44aa0abe5305ed57be7161e1d984.
// Copyright (c) 2026 the Gangstar: West Coast Hustle decompilation contributors.
// MIT license: see the retained WCH license accompanying this reconstruction.

extern "C" {
__SIZE_TYPE__ strlen(const char* text);
int strncasecmp(const char* first, const char* second, __SIZE_TYPE__ count);
char* strcpy(char* destination, const char* source);
}

namespace Structs {

struct FileEntry {
    char* dvdName;
    char* name;
};

}  // namespace Structs

class FileManager {
    struct MappingIndex {
        int count;
        Structs::FileEntry* entries;
    };

    MappingIndex* index;

public:
    int _GetNumMappings();
    const char* _GetDvdName(int id);
    int _Debug_GetMaxFileCount();
    int _GetNamesFromPrefix(const char* prefix, char (*names)[256]);
};

int FileManager::_GetNamesFromPrefix(const char* prefix, char (*names)[256])
{
    const __SIZE_TYPE__ prefixLength = strlen(prefix);
    MappingIndex* mappings = index;
    int matches = 0;
    for (int i = 0; i < mappings->count; ++i) {
        const char* name = mappings->entries[i].name;
        if (strncasecmp(name, prefix, prefixLength) == 0) {
            strcpy(names[matches], name);
            mappings = index;
            ++matches;
        }
    }
    return matches;
}
