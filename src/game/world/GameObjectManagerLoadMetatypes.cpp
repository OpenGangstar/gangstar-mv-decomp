// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984.
// Reference: src/game/world/GameObjectManager.cpp and GameObjectManager.h.
// The WCH MIT notice is retained in src/game/rendering/WCH-LICENSE.txt.
// Stream declarations follow the verified Miami LoadSpawnPoints unit.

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

class ResStream : public BufferStream {
public:
    ResStream(const char* filename, int mode);
    virtual ~ResStream();

private:
    bool unknown1053;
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

private:
    Stream* stream;
    bool swapBytes;
};

typedef char DataStreamStackSize[sizeof(DataStream) == 16 ? 1 : -1];
typedef char ResStreamStackSize[sizeof(ResStream) == 1056 ? 1 : -1];

void* CustomAlloc(unsigned int size, const char* source, int line, int category);

class GameObjectManager {
public:
    void LoadMetatypes();

private:
    unsigned char unobserved[0x408];
    int metatypeCount;
    unsigned char** metatypeData;
    int* metatypeSizes;
};

void GameObjectManager::LoadMetatypes()
{
    ResStream buffer("./metatypes.gmap", 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    metatypeCount = stream.ReadInt();

    const char* const source =
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\World\\GameObjectManager.cpp";
    metatypeData = static_cast<unsigned char**>(
        CustomAlloc(static_cast<unsigned int>(metatypeCount) * sizeof(*metatypeData), source, 419, 2));
    metatypeSizes = static_cast<int*>(
        CustomAlloc(static_cast<unsigned int>(metatypeCount) * sizeof(*metatypeSizes), source, 420, 2));
    for (int i = 0; i < metatypeCount; ++i) {
        metatypeSizes[i] = stream.ReadInt();
        metatypeData[i] = static_cast<unsigned char*>(
            CustomAlloc(static_cast<unsigned int>(metatypeSizes[i]), source, 424, 2));
        stream.Read(metatypeData[i], metatypeSizes[i]);
    }
}
