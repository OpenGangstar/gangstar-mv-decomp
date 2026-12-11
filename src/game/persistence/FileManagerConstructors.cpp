// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984.
// Reference: src/game/persistence/{FileManager.cpp,FileManager.h,Stream.h,
// BufferStream.h,DataStream.h,FileStream.h}. The WCH MIT notice is retained
// in src/game/rendering/WCH-LICENSE.txt in the Miami repository.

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

class FileStream {
public:
    static void* Load(const char* filename, int* size);
    static void Unload(void* data);
};

typedef char BufferStreamStackSize[sizeof(BufferStream) == 0x420 ? 1 : -1];
typedef char DataStreamStackSize[sizeof(DataStream) == 0x10 ? 1 : -1];

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

// Allocation tags and allocation byte counts are visible at the Miami calls.
inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

inline void* operator new[](unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

namespace Structs {
struct FileEntry {
    char* dvdName;
    char* name;

    void Read(DataStream& stream)
    {
        dvdName = stream.ReadAndAllocateString();
        name = stream.ReadAndAllocateString();
    }
};
}

class FileManager {
public:
    FileManager(bool argumentMapping);

private:
    struct MappingIndex {
        int count;
        Structs::FileEntry* entries;
    };

    struct ResourceState {
        ResourceState() : references(0), data(0), size(0), loaded(false) {}
        int references;
        void* data;
        int size;
        bool loaded;
    };

    MappingIndex* index;
    void* unknown4;
    ResourceState* resources;
};

FileManager::FileManager(bool) : index(0)
{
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
    resources = new (source, 99, 2) ResourceState[index->count];
}
