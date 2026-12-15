// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/FileManager.cpp:44. See src/game/world/WCH-LICENSE.txt.
// Partial storage view; Miami resource records remain 16 bytes with the
// loaded flag at +12.
// Flags: -fsigned-char, -fno-ivopts (retail re-indexes resources[i] with
// lsls #4 each pass; default ivopts strength-reduces to a pointer increment).

class FileManager {
public:
    static void StringToShortName(char* text, int length);
    static void StringToBaseName(char* text, int length);
    void _Debug_ClearLoadedRessources();
    int _Debug_GetLoadedRessourcesCount();
    int _Debug_GetLoadedRessources(int* ids);

private:
    struct MappingIndex {
        int count;
        void* entries;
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

int FileManager::_Debug_GetLoadedRessources(int* ids)
{
    int count = 0;
    for (int i = 0; i < index->count; ++i) {
        if (resources[i].loaded) ids[count++] = i;
    }
    return count;
}
