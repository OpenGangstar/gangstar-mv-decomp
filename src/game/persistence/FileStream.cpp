// FileStream.cpp: one source for the retail translation unit FileStream.cpp
// (STT_FILE #16478), verified in miami_tu_v1. It merges the bodies of the former
// per-function units (FileStreamAccess.cpp, FileStreamUnload.cpp, FileStreamLoad.cpp
// and FileStreamExists.cpp) and pool work (the FileStream constructors and
// destructors) on one class view. Functions appear in retail address
// order, except Delete (see there). ~FileStream is the key
// function, so the FileStream vtable is emitted here, as in retail; the Stream
// destructor is inline. Load and Exist hold the 0x574-byte object on the stack, so
// -fstack-protector (retail's flag for this file) guards their frames.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/FileStream.cpp and FileStream.h. MIT notice retained in
// src/game/rendering/WCH-LICENSE.txt. Miami replaces the WCH stdio handle with an
// embedded glf::FileStream (+8) and an optional glitch read-file override (+0x570),
// and frees through CustomFree(void*, int) instead of operator delete.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

extern "C" {
int sprintf(char* buffer, const char* format, ...);
int remove(const char* path);
char* strstr(const char* haystack, const char* needle);
}

void* CustomAlloc(unsigned int size, const char* name, int line, int category);
void CustomFree(void* memory, int pool);

inline void* operator new(unsigned int size, const char* name, int line, int category)
{
    return CustomAlloc(size, name, line, category);
}

namespace glf {
namespace ios {
enum seek { beg, cur, end };
enum openflag {
    in = 0x01,
    out = 0x02,
    app = 0x04,
    ate = 0x08,
    update = 0x10,
    pathSave = 0x400,
    pathDefault = 0x800,
    openflagBits = 0x7fffffff
};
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
    bool Open(const char* name, ios::openflag flags);
    int GetSize() const;
    int Tell() const;
    bool Seek(int offset, ios::seek origin);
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

// Read-file over glf, 44 bytes; only the constructor is called here.
class CGlfReadFile : public IReadFile {
public:
    CGlfReadFile(const char* name);

private:
    char unknown4[40];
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

void FileStream::Seek(int offset, int origin)
{
    glf::ios::seek mode;
    if (origin == 0) mode = glf::ios::beg;
    else if (origin == 1) mode = glf::ios::cur;
    else if (origin == 2) mode = glf::ios::end;
    else mode = glf::ios::beg;
    if (alternateFile) alternateFile->seek(offset, false);
    else file.Seek(offset, mode);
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

static inline bool hasFlag(int flags, int mask)
{
    return (flags & mask) == mask;
}

// Save data opens through glf in the writable directory; every other file opens
// through a glitch read file.
bool FileStream::Open(const char* name, int flags)
{
    unsigned int mode = flags & 1;
    if (hasFlag(flags, 2)) mode |= glf::ios::pathSave | glf::ios::out;
    if (hasFlag(flags, 8)) mode |= glf::ios::app;
    if (hasFlag(flags, 16)) mode |= glf::ios::ate;
    if (hasFlag(flags, 32)) mode = glf::ios::update | glf::ios::out;
    if (hasFlag(flags, 128)) mode |= glf::ios::pathSave;
    else mode |= glf::ios::pathDefault;

    if (strstr(name, ".sav") || strstr(name, ".preferences")) {
        file.Open(name, static_cast<glf::ios::openflag>(mode));
        isOpen = file.IsOpened();
        alternateFile = 0;
    } else {
        alternateFile = new ("..\\..\\..\\project_vs2008/..\\sources\\IO\\DataStream\\FileStream.cpp", 94, 1)
            glitch::io::CGlfReadFile(name);
        isOpen = alternateFile->isOpen();
    }
    return isOpen;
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

// Deletes a file below the working directory. Defined last because GCC then expands it
// before Open, which gives the string literals their retail order.
bool FileStream::Delete(const char* name)
{
    char path[260];
    sprintf(path, "./%s", name);
    return remove(path) == 0;
}
