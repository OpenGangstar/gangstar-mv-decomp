// Reconstructed from Miami retail assembly.
// FileSystemBase.cpp translation unit (retail file symbol index 16321): the
// file system base, its Android glf implementation and the glf-backed file
// stream.
// _trace is adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/FileSystemBase.cpp:17. See
// src/game/world/WCH-LICENSE.txt. The FileSystemBase and FileSystemGlf
// structors, the three path getters and IFileStreamGlf::Open are from
// legacy-a's units.
// The file system registers itself as the global instance while it exists.
// The Android FileSystemGlf reports empty root, resource and save paths.
// The empty string is the terminator of a string in IGPUpdater.cpp's pool,
// so it is a named array here.
// openResource and openFile build a full path in a new 1024-byte buffer. A
// name that already contains the device file system's base path is used as
// is. Otherwise the base path is prefixed, when the device exists. They
// then open a new IFileStreamGlf on that path. openSavefile opens the name
// as given. The path buffer is never freed, as in retail. Allocations are
// tagged with this file's path and line.
// IFileStreamGlf adapts a glitch::io::IReadFile (+4) to the 64-bit
// IStreamBase interface; results are sign-extended to 64 bits. Its members
// are inline, so it and its bases have weak vtables and destructors here.
// Partial Miami ABI views; slot and field names are placeholders.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

extern "C" {
char* strstr(const char* haystack, const char* needle);
char* strcpy(char* destination, const char* source);
char* strcat(char* destination, const char* source);
}

#define FILE_SYSTEM_BASE_FILE "..\\..\\..\\project_vs2008/..\\sources\\IO\\FileSystem\\FileSystemBase.cpp"

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();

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

class IReferenceCounted {
public:
    bool drop() const;
};

namespace io {
class IReadFile : public IReferenceCounted {
public:
    virtual ~IReadFile();
    virtual void slot08();
    virtual int read(void* destination, unsigned int size); // +12
    virtual void slot10();
    virtual void slot14();
    virtual bool seek(long offset, bool relative);          // +24
    virtual void slot1c();
    virtual long getSize() const;                           // +32
    virtual long getPos() const;                            // +36
    UNOBSERVED_SLOT(28) UNOBSERVED_SLOT(2c) UNOBSERVED_SLOT(30)
    UNOBSERVED_SLOT(34) UNOBSERVED_SLOT(38)
    virtual bool isOpen();                                  // +60
};

class CGlfReadFile : public IReadFile {
public:
    CGlfReadFile(const char* name);

private:
    unsigned char storage[40];   // 44-byte object
};
} // namespace io
} // namespace glitch

#undef UNOBSERVED_SLOT

class IStreamBase {
public:
    virtual ~IStreamBase() {}
    virtual long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual long long read(unsigned char* destination, unsigned long long size) = 0;
    virtual long long write(const unsigned char* source, unsigned long long size) = 0;
};

class IFileStream : public IStreamBase {
public:
    virtual ~IFileStream() {}
    virtual bool seek(unsigned long long position) = 0;
    virtual long long tell() const = 0;
};

class IFileStreamGlf : public IFileStream {
public:
    IFileStreamGlf() : file(0) {}
    virtual ~IFileStreamGlf()
    {
        if (file) {
            file->drop();
            file = 0;
        }
    }
    virtual long long size() const { return file->getSize(); }
    virtual bool canRead() const { return true; }
    virtual bool canWrite() const { return false; }
    virtual long long read(unsigned char* destination, unsigned long long size)
    {
        return file->read(destination, size);
    }
    virtual long long write(const unsigned char*, unsigned long long) { return 0; }
    virtual bool seek(unsigned long long position) { return file->seek(position, false); }
    virtual long long tell() const { return file->getPos(); }

    __attribute__((noinline)) bool Open(const char* name)
    {
        glitch::io::CGlfReadFile* opened =
            new (FILE_SYSTEM_BASE_FILE, 69, 1) glitch::io::CGlfReadFile(name);
        file = opened;
        return opened->isOpen();
    }

    static void* operator new(unsigned int size, int line)
    {
        return CustomAlloc(size, FILE_SYSTEM_BASE_FILE, line, 1);
    }

private:
    glitch::io::IReadFile* file;   // +4
};

class FileSystemBase {
public:
    FileSystemBase();
    virtual ~FileSystemBase();
    virtual const char* getRootPath() const = 0;
    virtual const char* getResourcesPath() const = 0;
    virtual const char* getSaveFilesPath() const = 0;
    virtual void closeFile(IFileStream*& stream) = 0;
    virtual IFileStream* openFile(const char* name) = 0;
    virtual IFileStream* openResource(const char* name) = 0;
    virtual IFileStream* openSavefile(const char* name) = 0;
    virtual bool isFileNewerThan(const char* file, const char* reference) const = 0;

    void _trace(const char* text) const;

    static FileSystemBase* s_fileSystemBase;
};

class FileSystemGlf : public FileSystemBase {
public:
    FileSystemGlf();
    virtual ~FileSystemGlf();
    virtual const char* getRootPath() const;
    virtual const char* getResourcesPath() const;
    virtual const char* getSaveFilesPath() const;
    virtual void closeFile(IFileStream*& stream);
    virtual IFileStream* openFile(const char* name);
    virtual IFileStream* openResource(const char* name);
    virtual IFileStream* openSavefile(const char* name);
    virtual bool isFileNewerThan(const char* file, const char* reference) const;
};

class IFileSystemView {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10();
    virtual const char* getBasePath();   // +44
};

struct DeviceView {
    unsigned char unknown0[52];
    IFileSystemView* fileSystem;   // +52
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    DeviceView* device;   // +0x179bc
};

static const char k_empty[] = "";

FileSystemBase* FileSystemBase::s_fileSystemBase;

FileSystemBase::FileSystemBase()
{
    s_fileSystemBase = this;
}

FileSystemBase::~FileSystemBase()
{
    s_fileSystemBase = 0;
}

void FileSystemBase::_trace(const char*) const
{
}

FileSystemGlf::FileSystemGlf()
{
}

FileSystemGlf::~FileSystemGlf()
{
}

bool FileSystemGlf::isFileNewerThan(const char*, const char*) const
{
    return true;
}

const char* FileSystemGlf::getRootPath() const
{
    return k_empty;
}

const char* FileSystemGlf::getResourcesPath() const
{
    return k_empty;
}

const char* FileSystemGlf::getSaveFilesPath() const
{
    return k_empty;
}

void FileSystemGlf::closeFile(IFileStream*& stream)
{
    delete stream;
    stream = 0;
}

IFileStream* FileSystemGlf::openSavefile(const char* name)
{
    IFileStreamGlf* stream = new (222) IFileStreamGlf();
    stream->Open(name);
    return stream;
}

static inline char* fullPath(const char* name)
{
    char* path = new char[1024];
    if (strstr(name, Application::GetInstance()->device->fileSystem->getBasePath())) {
        strcpy(path, name);
    } else if (Application::GetInstance()->device) {
        strcpy(path, Application::GetInstance()->device->fileSystem->getBasePath());
        strcat(path, name);
    }
    return path;
}

IFileStream* FileSystemGlf::openResource(const char* name)
{
    char* path = fullPath(name);
    IFileStreamGlf* stream = new (215) IFileStreamGlf();
    stream->Open(path);
    return stream;
}

IFileStream* FileSystemGlf::openFile(const char* name)
{
    char* path = fullPath(name);
    IFileStreamGlf* stream = new (188) IFileStreamGlf();
    stream->Open(path);
    return stream;
}
