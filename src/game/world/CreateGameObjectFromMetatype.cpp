// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984.
// References: src/game/world/{GameObjectManager.cpp,GameObjectManager.h,LevelObject.h}
// and src/game/persistence/{BufferStream.h,DataStream.h,Stream.h}.
// WCH license retained in src/game/world/WCH-LICENSE.txt.
//
// These isolated declarations model the fields and stream ABI used by this method.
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

private:
    Stream* stream;
    bool swapBytes;
};

typedef char BufferStreamStackSize[sizeof(BufferStream) == 1056 ? 1 : -1];
typedef char DataStreamStackSize[sizeof(DataStream) == 16 ? 1 : -1];

class LevelObject {
public:
    unsigned char unknown0[36];
    unsigned char objectType;
};

class GameObjectManager {
public:
    LevelObject* CreateGameObjectFromMetatype(int metatype);
    LevelObject* LoadGameObject(DataStream& stream);

private:
    unsigned char unknown0[1036];
    unsigned char** metatypeData;
    int* metatypeSizes;
};

LevelObject* GameObjectManager::CreateGameObjectFromMetatype(int metatype)
{
    BufferStream buffer(1, metatypeSizes[metatype], metatypeData[metatype]);
    DataStream stream(buffer, DataStream::LittleEndian);
    LevelObject* object = LoadGameObject(stream);
    object->objectType = static_cast<unsigned char>(metatype);
    return object;
}
