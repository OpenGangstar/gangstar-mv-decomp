// Reconstructed from Miami retail assembly.
// Scans the metatype records for the longest name prefix that matches the
// given name (case-insensitive) and returns its index, or -1.

extern "C" int strncasecmp(const char* left, const char* right, unsigned int size);

class Stream {
public:
    virtual ~Stream() {}
    virtual int Read(void* buffer, int size);
};

class BufferStream : public Stream {
public:
    BufferStream(int mode, int size, void* data);
    ~BufferStream();
    const char* GetPtr() const;

    char unknown4[1052];
};

class DataStream : public Stream {
public:
    enum endian {
        LITTLE_ENDIAN_STREAM,
        BIG_ENDIAN_STREAM
    };

    DataStream(Stream& stream, endian order);
    virtual int Read(void* buffer, int size);
    int ReadInt();

    Stream* stream;
    int order;
    int unknownc;
};

class GameObjectManager {
public:
    int GetMetatypeFromName(const char* name);

private:
    char unknown0[1032];
    int metatypeCount;    // +1032
    void** metatypeData;  // +1036
    int* metatypeSizes;   // +1040
};

int GameObjectManager::GetMetatypeFromName(const char* name)
{
    int result = -1;
    int bestLength = 0;
    for (int i = 0; i < metatypeCount; i++) {
        BufferStream bufferStream(1, metatypeSizes[i], metatypeData[i]);
        DataStream dataStream(bufferStream, DataStream::LITTLE_ENDIAN_STREAM);
        if (dataStream.ReadInt() != -1) {
            int length = dataStream.ReadInt();
            const char* metatypeName = bufferStream.GetPtr();
            if (length > bestLength && !strncasecmp(name, metatypeName, length)) {
                bestLength = length;
                result = i;
            }
        }
    }
    return result;
}
