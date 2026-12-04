// Adapted from Gangstar: West Coast Hustle, commit 69988911f45f44aa0abe5305ed57be7161e1d984.
// Copyright (c) 2026 the Gangstar: West Coast Hustle decompilation contributors.
// MIT license: see the retained WCH license accompanying this reconstruction.

extern "C" {
__SIZE_TYPE__ strlen(const char* text);
int strncasecmp(const char* first, const char* second, __SIZE_TYPE__ count);
char* strchr(const char* text, int character);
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
    int _GetResIdsFromDvdFolder(const char* folder, int* ids, int capacity);
};

int FileManager::_GetResIdsFromDvdFolder(const char* folder, int* ids, int)
{
    const int length = strlen(folder);
    MappingIndex* mappings = index;
    int count = 0;
    for (int i = 0; i < mappings->count; ++i) {
        const char* name = mappings->entries[i].dvdName;
        if (name && strncasecmp(name, folder, length) == 0) {
            const char* suffix = name + length;
            suffix += static_cast<signed char>(*suffix) == '/';
            if (strchr(suffix, '/') == 0) {
                if (ids) {
                    ids[count] = i;
                    mappings = index;
                }
                ++count;
            }
        }
    }
    return count;
}
