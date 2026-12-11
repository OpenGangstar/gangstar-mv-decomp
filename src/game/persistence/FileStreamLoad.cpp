// Adapted from WCH FileStream.cpp:130-139 at 69988911f45f44aa0abe5305ed57be7161e1d984.
// The WCH MIT notice is retained in src/game/rendering/WCH-LICENSE.txt.

void* CustomAlloc(unsigned int size, const char* name, int line, int category);

// Partial storage for the embedded Miami glf::FileStream.
struct NativeFileStorage {
    unsigned int streamState[0x20 / 4];
    char path[0x400];
    unsigned int pathFlags;
    unsigned int implementationState[(0x564 - 0x424) / 4];
    void* implementation;
};

typedef char NativeFilePathOffset[__builtin_offsetof(NativeFileStorage, path) == 0x20 ? 1 : -1];
typedef char NativeFileImplementationOffset[
    __builtin_offsetof(NativeFileStorage, implementation) == 0x564 ? 1 : -1];
typedef char NativeFileSize[sizeof(NativeFileStorage) == 0x568 ? 1 : -1];

class FileStream {
public:
    FileStream(const char* name, int flags);
    virtual ~FileStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    int Size();

    static void* Load(const char* name, int* size);

private:
    bool isOpen;
    unsigned char streamPadding[3];
    NativeFileStorage file;
    void* alternateFile;
};

typedef char FileStreamSize[sizeof(FileStream) == 0x574 ? 1 : -1];
typedef char FileStreamAlignment[__alignof__(FileStream) == 4 ? 1 : -1];

void* FileStream::Load(const char* name, int* size)
{
    FileStream file(name, 1);
    const int length = file.Size();
    void* memory = CustomAlloc(static_cast<unsigned int>(length), name, 0, 0);
    file.FileStream::Read(memory, length);
    file.FileStream::Close();
    if (size)
        *size = length;
    return memory;
}
