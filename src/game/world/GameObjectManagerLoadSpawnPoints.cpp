// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984.
// References: src/game/world/{GameObjectManager.cpp,GameObjectManager.h,ResStream.h}
// and src/game/persistence/{BufferStream.h,DataStream.h,Stream.h}.
// The WCH license is retained in src/game/rendering/WCH-LICENSE.txt.

// Local declarations for the stream interfaces and two stack objects used here.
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
    int Peek4();

private:
    Stream* stream;
    bool swapBytes;
};

typedef char DataStreamStackSize[sizeof(DataStream) == 16 ? 1 : -1];
typedef char ResStreamStackSize[sizeof(ResStream) == 1056 ? 1 : -1];

class LevelObject;

class GameObjectManager {
public:
    LevelObject* LoadGameObject(DataStream& stream);
    void LoadSpawnPoints(const char* filename);
};

namespace {
enum SpawnRecordType { SpawnPointRecord = 12, SpawnZoneRecord = 13 };
}

void GameObjectManager::LoadSpawnPoints(const char* filename)
{
    ResStream buffer(filename, 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    int count = stream.ReadInt();
    for (int i = 0; i < count; ++i) {
        int size = stream.ReadInt();
        int end = stream.Tell() + size;
        int type = stream.Peek4();
        if (type == SpawnPointRecord || type == SpawnZoneRecord)
            LoadGameObject(stream);
        if (stream.Tell() != end)
            stream.Seek(end, 0);
    }
}
