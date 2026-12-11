// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/FileManager.cpp and FileManager.h.
// MIT notice retained in src/game/rendering/WCH-LICENSE.txt.

namespace Structs {

struct FileEntry {
    char* dvdName;
    char* name;
};

}

// Isolated storage view for the destructor experiment. The pointer at +4
// has no role in either Miami destructor and its meaning remains unresolved.
class FileManager {
public:
    ~FileManager();

private:
    struct MappingIndex {
        int count;
        Structs::FileEntry* entries;
    };

    struct ResourceState {
        int references;
        void* data;
        int size;
        bool loaded;
    };

    MappingIndex* index;
    void* unknown4;
    ResourceState* resources;
};

FileManager::~FileManager()
{
    for (int i = 0; i < index->count; ++i) {
        char*& dvdName = index->entries[i].dvdName;
        delete[] dvdName;
        dvdName = 0;

        char*& name = index->entries[i].name;
        delete[] name;
        name = 0;
    }

    Structs::FileEntry*& entries = index->entries;
    delete[] entries;
    entries = 0;
    // Miami calls the scalar deallocator without a second null check.
    ::operator delete(index);

    delete[] resources;
    resources = 0;
}
