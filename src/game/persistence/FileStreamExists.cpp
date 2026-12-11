// The Exist lifetime follows WCH FileStream.cpp:116–122 at
// 69988911f45f44aa0abe5305ed57be7161e1d984.
// The WCH MIT notice is retained in src/game/rendering/WCH-LICENSE.txt.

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
    FileStream();
    virtual ~FileStream();
    virtual void Close();
    bool Open(const char* name, int flags);
    static bool Exist(const char* name);

private:
    bool isOpen;
    unsigned char streamPadding[3];
    NativeFileStorage file;
    void* alternateFile;
};

typedef char FileStreamSize[sizeof(FileStream) == 0x574 ? 1 : -1];
typedef char FileStreamAlignment[__alignof__(FileStream) == 4 ? 1 : -1];

bool FileStream::Exist(const char* name)
{
    FileStream file;
    if (!file.Open(name, 1))
        return false;
    file.FileStream::Close();
    return true;
}
