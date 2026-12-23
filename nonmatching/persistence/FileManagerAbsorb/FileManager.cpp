// Reconstructed from Miami retail assembly.
// NONMATCHING candidate (see README.md): tu-file-manager with the constructors
// absorbed; C1/C2 differ from retail by one byte (loop exit compare order).
// FileManager.cpp translation unit (retail file symbol index 207): the
// resource name index, name helpers and reference-counted loads.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/FileManager.cpp and FileManager.h.
// See src/game/world/WCH-LICENSE.txt.
// Init, InitArgMapping and Destroy are from legacy-a's file-manager-instance unit.
// Miami adds null-name guards to the DVD-name scans. The C library
// declarations carry the bionic pure attributes. Partial storage view: Miami
// resource records remain 16 bytes with the loaded flag at +12; the pointer
// at +4 has no observed role.
// The constructors are from the retired bespoke profile unit
// file-manager-constructors (adapted from the same WCH revision, FileManager.h,
// Stream.h, BufferStream.h, DataStream.h, FileStream.h); they need
// -fstack-protector (the 0x420-byte BufferStream on the stack).
// StringToShortName(char*, int), StringToBaseName(char*, int) and
// _Debug_ClearLoadedRessources stay in file-manager-names, which builds without
// -fno-ivopts.
// Flags: -fsigned-char (retail compares and reads chars signed: ldrsb in
// _GetResIdsFromDvdFolder),
// -fno-ivopts (retail re-indexes entries[i] with lsls #3 in the name scans;
// default ivopts strength-reduces to a pointer increment).

extern "C" {
__SIZE_TYPE__ strlen(const char*) __attribute__((pure));
int strcmp(const char*, const char*) __attribute__((pure));
int strncmp(const char*, const char*, __SIZE_TYPE__) __attribute__((pure));
int strcasecmp(const char*, const char*) __attribute__((pure));
int strncasecmp(const char*, const char*, __SIZE_TYPE__) __attribute__((pure));
char* strchr(const char*, int) __attribute__((pure));
char* strcpy(char*, const char*);
}

// Partial ARM ABI declarations modeled on Miami's verified stream users.
class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    BufferStream(int mode, int size, void* buffer);
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream& source, int size);

private:
    char localBuffer[1024];
    int mode;
    char* data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream& stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;

    int ReadInt();
    char* ReadAndAllocateString();

private:
    Stream* stream;
    bool swapBytes;
};

typedef char BufferStreamStackSize[sizeof(BufferStream) == 0x420 ? 1 : -1];
typedef char DataStreamStackSize[sizeof(DataStream) == 0x10 ? 1 : -1];

namespace Structs {
struct FileEntry {
    char* dvdName; // +0
    char* name;    // +4

    void Read(DataStream& stream)
    {
        dvdName = stream.ReadAndAllocateString();
        name = stream.ReadAndAllocateString();
    }
};
}

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

inline void* operator new[](unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

class FileStream {
public:
    static void* Load(const char* name, int* size);
    static void Unload(void* memory);
};

class FileManager {
public:
    FileManager(bool argMapping);
    ~FileManager();

    static void Init();
    static void InitArgMapping();
    static void Destroy();

    static FileManager* s_mgr;

    int _GetNumMappings();
    Structs::FileEntry* _GetMapping(int id);
    int _GetFileSize(int id);
    const char* _GetDvdName(int id);
    const char* _GetName(int id);
    static void StringToShortName(char* text, int length);
    static void StringToBaseName(char* text, int length);
    static void StringToBaseName(char* text);
    static void StringToShortName(char* text);
    void _Debug_ClearLoadedRessources();
    int _Debug_GetLoadedRessourcesCount();
    int _Debug_GetLoadedRessources(int* ids);
    int _Debug_GetMaxFileCount();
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

FileManager::FileManager(bool) : index(0)
{
    unsigned int built;
    int size;
    void* memory = FileStream::Load("./Res.array", &size);
    BufferStream input(1, size, memory);
    DataStream stream(input, DataStream::BigEndian);
    const char* const source =
        "..\\..\\..\\project_vs2008/..\\sources\\Utils\\Res\\FileManager.cpp";

    index = new (source, 89, 1) MappingIndex;
    index->count = stream.ReadInt();
    index->entries = new (source, 91, 2) Structs::FileEntry[index->count];
    for (int i = 0; i < index->count; ++i)
        index->entries[i].Read(stream);

    stream.Stream::Close();
    input.BufferStream::Close();
    FileStream::Unload(memory);
    // Written out: the default ResourceState constructor loop, in the shape
    // ivopts gives it (this TU builds with -fno-ivopts).
    int count = index->count;
    ResourceState* states = new (source, 99, 2) ResourceState[count];
    if (count != 0) {
        ResourceState* state = states;
        built = 0;
        do {
            ++built;
            state->references = 0;
            state->data = 0;
            state->size = 0;
            state->loaded = false;
            ++state;
        } while (built != (unsigned int)count);
    }
    resources = states;
}

int FileManager::_GetNumMappings()
{
    return index->count;
}

Structs::FileEntry* FileManager::_GetMapping(int id) { return &index->entries[id]; }
int FileManager::_GetFileSize(int id) { return resources[id].size; }

const char* FileManager::_GetDvdName(int id)
{
    return index->entries[id].dvdName;
}

const char* FileManager::_GetName(int id) { return index->entries[id].name; }

int FileManager::_Debug_GetLoadedRessources(int* ids)
{
    int count = 0;
    for (int i = 0; i < index->count; ++i) {
        if (resources[i].loaded) ids[count++] = i;
    }
    return count;
}

int FileManager::_Debug_GetMaxFileCount()
{
    return index->count;
}

void FileManager::StringToBaseName(char* text)
{
    StringToBaseName(text, strlen(text));
}

void FileManager::StringToShortName(char* text)
{
    StringToShortName(text, strlen(text));
}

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

// The singleton is allocated through the game's tagged allocator; the bool
// constructor argument selects argument mapping.
#define FILE_MANAGER_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Utils\\Res\\FileManager.cpp"

void FileManager::InitArgMapping()
{
    s_mgr = new (FILE_MANAGER_SOURCE, 53, 1) FileManager(true);
}

void FileManager::Init()
{
    s_mgr = new (FILE_MANAGER_SOURCE, 48, 1) FileManager(false);
}

void FileManager::Destroy()
{
    delete s_mgr;
    s_mgr = 0;
}
