// The Exist lifetime follows WCH FileStream.cpp:116–122 at
// 69988911f45f44aa0abe5305ed57be7161e1d984.
// The WCH MIT notice is retained in src/game/rendering/WCH-LICENSE.txt.

extern "C" char* strstr(const char* text, const char* substring);
void* CustomAlloc(unsigned int size, const char* source, int line, int category);

struct FileAllocation {
    void* storage;
};

inline void* operator new(unsigned int, FileAllocation allocation)
{
    return allocation.storage;
}

namespace glf {

namespace ios {
enum openflag {
    Read = 0x001,
    Mode12 = 0x012,
    Flag4 = 0x004,
    Flag8 = 0x008,
    Mode402 = 0x402,
    Path400 = 0x400,
    Path800 = 0x800
};
}

class Stream {
public:
    bool IsOpened() const;

private:
    unsigned int streamState[0x20 / 4];
};

class FileStream : public Stream {
public:
    bool Open(const char* path, ios::openflag mode);

private:
    char path[0x400];
    unsigned int pathFlags;
    unsigned int implementationState[(0x564 - 0x424) / 4];
    void* implementation;
};

}

namespace glitch {
namespace io {

class IReadFile;
typedef void (*ReadCallback)(int, int, IReadFile*, void*);

// Partial hierarchy view preserving the constructor and isOpen slot.
class CGlfReadFile {
public:
    explicit CGlfReadFile(const char* path);
    virtual ~CGlfReadFile();
    virtual void onDelete();
    virtual int read(void* destination, unsigned int size);
    virtual int readAsync(void* destination, unsigned int size, ReadCallback callback, void* context);
    virtual int readAsync(void* destination, unsigned int size, long offset, ReadCallback callback, void* context);
    virtual bool seek(long position, bool relative);
    virtual IReadFile* clone() const;
    virtual long getSize() const;
    virtual long getPos() const;
    virtual const char* getFileName() const;
    virtual const char* getFullPath() const;
    virtual const void* getBuffer(long* size);
    virtual const void* getExternalBuffer(const char* name, long* size);
    virtual bool isAllInMemory() const;
    virtual bool isOpen() const;

private:
    unsigned int implementationState[(0x2c - 4) / 4];
};

}
}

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
    glf::FileStream file;
    glitch::io::CGlfReadFile* alternateFile;
};

typedef char NativeFileSize[sizeof(glf::FileStream) == 0x568 ? 1 : -1];
typedef char AlternateFileSize[sizeof(glitch::io::CGlfReadFile) == 0x2c ? 1 : -1];
typedef char FileStreamSize[sizeof(FileStream) == 0x574 ? 1 : -1];
typedef char FileStreamAlignment[__alignof__(FileStream) == 4 ? 1 : -1];

bool FileStream::Open(const char* name, int flags)
{
    unsigned int mode = flags & glf::ios::Read;
    if (flags & 0x02)
        mode |= glf::ios::Mode402;
    if (flags & 0x08)
        mode |= glf::ios::Flag4;
    if (flags & 0x10)
        mode |= glf::ios::Flag8;
    if (flags & 0x20)
        mode = glf::ios::Mode12;
    if (flags & 0x80)
        mode |= glf::ios::Path400;
    else
        mode |= glf::ios::Path800;

    if (strstr(name, ".sav") || strstr(name, ".preferences")) {
        file.Open(name, static_cast<glf::ios::openflag>(mode));
        isOpen = file.IsOpened();
        alternateFile = 0;
    } else {
        void* storage = CustomAlloc(sizeof(glitch::io::CGlfReadFile),
            "..\\..\\..\\project_vs2008/..\\sources\\IO\\DataStream\\FileStream.cpp", 94, 1);
        const FileAllocation allocation = {storage};
        alternateFile = new (allocation) glitch::io::CGlfReadFile(name);
        isOpen = alternateFile->isOpen();
    }
    return isOpen;
}

bool FileStream::Exist(const char* name)
{
    FileStream file;
    if (!file.Open(name, 1))
        return false;
    file.FileStream::Close();
    return true;
}
