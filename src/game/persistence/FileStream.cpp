// FileStream.cpp: one source for the retail translation unit FileStream.cpp
// (STT_FILE #16478), verified in miami_tu_v1. It merges the bodies of the former
// per-function units (FileStreamAccess.cpp, FileStreamUnload.cpp, FileStreamLoad.cpp
// and FileStreamExists.cpp) and pool work (the FileStream constructors and
// destructors) on one class view. Functions appear in retail address order. Not
// defined here yet: Delete, Seek (nonmatching/persistence/FileStreamSeek.cpp) and
// Open (nonmatching/persistence/FileStreamOpen-369b3d). ~FileStream is the key
// function, so the FileStream vtable is emitted here, as in retail; the Stream
// destructor is inline. Load and Exist hold the 0x574-byte object on the stack, so
// -fstack-protector (retail's flag for this file) guards their frames.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/FileStream.cpp and FileStream.h. MIT notice retained in
// src/game/rendering/WCH-LICENSE.txt. Miami replaces the WCH stdio handle with an
// embedded glf::FileStream (+8) and an optional glitch read-file override (+0x570),
// and frees through CustomFree(void*, int) instead of operator delete.

void* CustomAlloc(unsigned int size, const char* name, int line, int category);
void CustomFree(void* memory, int pool);

namespace glf {
namespace ios {
enum seek { beg, cur, end };
}

class Stream {
public:
    bool IsOpened() const;
};

// Partial storage for the embedded Miami glf::FileStream: 0x568 bytes.
class FileStream : public Stream {
public:
    FileStream();
    ~FileStream();
    int GetSize() const;
    int Tell() const;
    void Seek(int offset, ios::seek origin);
    int Write(const void* source, unsigned int size);
    int Read(void* destination, unsigned int size);
    void Close();

private:
    unsigned int streamState[0x20 / 4];
    char path[0x400];
    unsigned int pathFlags;
    unsigned int implementationState[(0x564 - 0x424) / 4];
    void* implementation;
};

typedef char NativeFileSize[sizeof(FileStream) == 0x568 ? 1 : -1];
}

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;
};

namespace io {
// Partial read-file interface. Only Miami-observed vtable offsets are named.
class IReadFile : public IReferenceCounted {
public:
    virtual ~IReadFile();
    virtual void slot08();
    virtual int read(void* destination, unsigned int size); // +12
    virtual void slot10();
    virtual void slot14();
    virtual bool seek(long offset, bool relative); // +24
    virtual void slot1c();
    virtual long getSize() const; // +32
    virtual long getPos() const;  // +36
    virtual void slot28();
    virtual void slot2c();
    virtual void slot30();
    virtual void slot34();
    virtual void slot38();
    virtual bool isOpen() const; // +60
};
}
}

class Stream {
public:
    Stream();
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

protected:
    bool isOpen; // +4
};

class FileStream : public Stream {
public:
    FileStream();
    FileStream(const char* name, int flags);
    virtual ~FileStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;

    static void Unload(void* memory);
    int Size();
    static bool Delete(const char* name);
    bool IsValid() const;
    bool Open(const char* name, int flags);
    bool Create(const char* name);
    static void* Load(const char* name, int* size);
    static bool Exist(const char* name);

private:
    glf::FileStream file;                 // +8
    glitch::io::IReadFile* alternateFile; // +0x570
};

typedef char FileStreamSize[sizeof(FileStream) == 0x574 ? 1 : -1];

void FileStream::Unload(void* memory)
{
    CustomFree(memory, 0);
}

int FileStream::Size()
{
    if (alternateFile) return alternateFile->getSize();
    return file.GetSize();
}

bool FileStream::IsValid() const
{
    if (alternateFile) return alternateFile->isOpen();
    return file.IsOpened();
}

int FileStream::Tell() const
{
    if (alternateFile) return alternateFile->getPos();
    return file.Tell();
}

int FileStream::Write(const void* source, int size)
{
    if (alternateFile) return 0;
    return file.Write(source, size);
}

int FileStream::Read(void* destination, int size)
{
    if (alternateFile) return alternateFile->read(destination, size);
    return file.Read(destination, size);
}

void FileStream::Close()
{
    if (isOpen) {
        if (alternateFile) {
            alternateFile->drop();
            alternateFile = 0;
        }
    }
    file.Close();
    isOpen = false;
}

bool FileStream::Create(const char* name)
{
    if (!Open(name, 32)) return false;
    Close();
    return true;
}

FileStream::~FileStream()
{
    Close();
}

// The named constructor builds the glf::FileStream member and opens the file.
FileStream::FileStream(const char* name, int flags)
{
    Open(name, flags);
}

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

FileStream::FileStream()
{
}

bool FileStream::Exist(const char* name)
{
    FileStream file;
    if (!file.Open(name, 1))
        return false;
    file.FileStream::Close();
    return true;
}
