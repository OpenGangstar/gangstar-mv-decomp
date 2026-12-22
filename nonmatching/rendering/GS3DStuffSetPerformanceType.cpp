// Reconstructed from Miami retail assembly.
// GS3DStuff::setPerformanceType looks up the phone name in
// ./PhonePerformanceSelector.array. The file holds a count of performance
// configurations; each has a count of phone names followed by the names.
// s_perfConfig becomes the index of the configuration that lists the name,
// compared case-insensitively. It stays 0 when no configuration lists it.
// Every string read is freed. Both streams are closed explicitly. The
// ResStream buffer holds a char array, so -fstack-protector (retail's flag
// for this file) guards the frame. Stream declarations follow
// GS3DStuffLoadCityDesc.cpp.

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

namespace glf {
int Stricmp(const char* a, const char* b);
}

class GS3DStuff {
public:
    static void setPerformanceType(const char* phone);

    static int s_perfConfig;
};

void GS3DStuff::setPerformanceType(const char* phone)
{
    ResStream buffer("./PhonePerformanceSelector.array", 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    const int configCount = stream.ReadInt();
    s_perfConfig = 0;
    for (int config = 0; config < configCount; ++config) {
        const int phoneCount = stream.ReadInt();
        for (int i = 0; i < phoneCount; ++i) {
            char* name = stream.ReadAndAllocateString();
            if (glf::Stricmp(phone, name) == 0) {
                s_perfConfig = config;
                delete[] name;
                goto done;
            }
            delete[] name;
        }
    }
done:
    stream.Close();
    buffer.Close();
}
