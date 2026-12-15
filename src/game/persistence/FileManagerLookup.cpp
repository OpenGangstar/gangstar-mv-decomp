// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/FileManager.cpp:72. See src/game/world/WCH-LICENSE.txt.
// Miami adds null-name guards to the DVD-name scans. The C library
// declarations carry the bionic pure attributes.
// Flags: -fsigned-char (retail reads *name with ldrsb in
// _GetResIdsFromDvdFolder), -fno-ivopts (retail re-indexes entries[i] with
// lsls #3 in _GetFirstIdFromPrefix; default ivopts uses a pointer increment).

extern "C" {
__SIZE_TYPE__ strlen(const char*) __attribute__((pure));
int strcmp(const char*, const char*) __attribute__((pure));
int strncmp(const char*, const char*, __SIZE_TYPE__) __attribute__((pure));
int strcasecmp(const char*, const char*) __attribute__((pure));
int strncasecmp(const char*, const char*, __SIZE_TYPE__) __attribute__((pure));
char* strchr(const char*, int) __attribute__((pure));
char* strcpy(char*, const char*);
}

namespace Structs {
struct FileEntry {
    char* dvdName; // +0
    char* name;    // +4
};
}

class FileStream {
public:
    static void* Load(const char* name, int* size);
    static void Unload(void* memory);
};

class FileManager {
public:
    int _GetIdFromDvdName(const char* name);
    int _GetResIdsFromDvdFolder(const char* folder, int* ids, int capacity);
    int _GetNamesFromPrefix(const char* prefix, char (*names)[256]);
    void* _Load(int id, int* size);
    void _Unload(void* memory);
    void _Unload(int id);
    int _GetFirstIdFromPrefix(const char* prefix);
    int _GetId(const char* name);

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

int FileManager::_GetIdFromDvdName(const char* name)
{
    for (int i = 0; i < index->count; ++i) {
        const char* dvdName = index->entries[i].dvdName;
        if (dvdName && !strcasecmp(dvdName, name)) return i;
    }
    return -1;
}

int FileManager::_GetResIdsFromDvdFolder(const char* folder, int* ids, int)
{
    int length = strlen(folder);
    int count = 0;
    for (int i = 0; i < index->count; ++i) {
        const char* name = index->entries[i].dvdName;
        if (name && !strncasecmp(name, folder, length)) {
            name += length;
            if (*name == '/') ++name;
            if (!strchr(name, '/')) {
                if (ids) ids[count] = i;
                ++count;
            }
        }
    }
    return count;
}

int FileManager::_GetNamesFromPrefix(const char* prefix, char (*names)[256])
{
    int length = strlen(prefix);
    int count = 0;
    for (int i = 0; i < index->count; ++i) {
        const char* name = index->entries[i].name;
        if (!strncasecmp(name, prefix, length)) {
            strcpy(names[count], name);
            ++count;
        }
    }
    return count;
}

void* FileManager::_Load(int id, int* size)
{
    ResourceState& resource = resources[id];
    if (resource.references > 0) {
        ++resource.references;
        if (size) *size = resource.size;
        return resource.data;
    }
    const char* name = index->entries[id].dvdName;
    resource.references = 1;
    resource.data = FileStream::Load(name, &resource.size);
    if (size) *size = resource.size;
    resource.loaded = true;
    return resource.data;
}

void FileManager::_Unload(void* memory)
{
    if (!memory) return;
    for (int i = 0; i < index->count; ++i) {
        ResourceState& resource = resources[i];
        if (resource.data == memory) {
            if (--resource.references == 0) {
                FileStream::Unload(memory);
                resource.data = 0;
            }
            return;
        }
    }
}

void FileManager::_Unload(int id)
{
    ResourceState& resource = resources[id];
    if (--resource.references == 0) {
        FileStream::Unload(resource.data);
        resource.data = 0;
    }
}

int FileManager::_GetFirstIdFromPrefix(const char* prefix)
{
    for (int i = 0; i < index->count; ++i) {
        const char* name = index->entries[i].name;
        if (!strncmp(name, prefix, strlen(prefix)) || !strncasecmp(name, prefix, strlen(prefix))) return i;
    }
    return -1;
}

int FileManager::_GetId(const char* name)
{
    for (int i = 0; i < index->count; ++i) {
        const char* entry = index->entries[i].name;
        if (!strcmp(entry, name) || !strcasecmp(entry, name)) return i;
    }
    return -1;
}
