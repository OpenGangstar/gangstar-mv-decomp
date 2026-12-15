// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/FileManager.cpp:22. See src/game/world/WCH-LICENSE.txt.
// Partial storage view; Miami resource records remain 16 bytes with the
// loaded flag at +12.
// Flags: -fsigned-char (retail StringToShortName compares the loaded byte
// signed; plain-char build emits unsigned compares and differs at +0x0).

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

void FileManager::StringToShortName(char* text, int length)
{
    for (int i = 0; i < length - 1; ++i) {
        if (text[i] == '.') text[i] = '_';
        else if (text[i] >= 'A' && text[i] <= 'Z') text[i] += 'a' - 'A';
    }
}

void FileManager::StringToBaseName(char* text, int length)
{
    for (int i = length - 1; i >= 0; --i) {
        if (text[i] == '_') text[i] = 0;
    }
}

void FileManager::_Debug_ClearLoadedRessources()
{
    for (int i = 0; i < index->count; ++i) resources[i].loaded = false;
}
