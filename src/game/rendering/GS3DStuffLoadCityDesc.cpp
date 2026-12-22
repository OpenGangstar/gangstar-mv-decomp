// Reconstructed from Miami retail assembly.
// GS3DStuff::loadCityDesc reads ./cityparts.array: an int count, then that
// many strings. It stores a newly allocated array of the strings in
// `names` and returns the count. Both streams are closed explicitly, and
// GCC binds those calls directly because the object types are known.
// World::GetInstance() is called and its result is unused. The ResStream
// buffer holds a char array, so -fstack-protector (retail's flag for this
// file) guards the frame. Stream declarations follow
// GameObjectManagerLoadMetatypes.cpp.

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
    char* ReadAndAllocateString();

private:
    Stream* stream;
    bool swapBytes;
};

typedef char DataStreamStackSize[sizeof(DataStream) == 16 ? 1 : -1];
typedef char ResStreamStackSize[sizeof(ResStream) == 1056 ? 1 : -1];

void* CustomAlloc(unsigned int size, const char* source, int line, int category);

class World {
public:
    static World* GetInstance();
};

class GS3DStuff {
public:
    static int loadCityDesc(char**& names);
};

int GS3DStuff::loadCityDesc(char**& names)
{
    World::GetInstance();
    ResStream buffer("./cityparts.array", 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    const int count = stream.ReadInt();
    names = static_cast<char**>(CustomAlloc(
        static_cast<unsigned int>(count) * sizeof(*names),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\States\\GS3DStuff.cpp", 4185, 2));
    for (int i = 0; i < count; ++i)
        names[i] = stream.ReadAndAllocateString();
    stream.Close();
    buffer.Close();
    return count;
}
