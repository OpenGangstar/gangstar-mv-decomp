// Reconstructed from Miami retail assembly.
// FileSystemGlf::openResource and openFile build a full path in a new
// 1024-byte buffer. A name that already contains the file system's base
// path is used as is; otherwise the base path is prefixed, when the device
// exists. They then open a new IFileStreamGlf on that path. The path
// buffer is never freed, as in retail. The allocation is tagged with
// FileSystemBase.cpp's path and line.
// IStreamBase's and IFileStreamGlf's virtuals are declared out of line here
// so the unit emits neither vtable (IFileStreamGlf's is weak and reached
// through the GOT). Slot and field names are placeholders.

extern "C" {
char* strstr(const char* haystack, const char* needle);
char* strcpy(char* destination, const char* source);
char* strcat(char* destination, const char* source);
}

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

#define FILE_SYSTEM_BASE_FILE "..\\..\\..\\project_vs2008/..\\sources\\IO\\FileSystem\\FileSystemBase.cpp"

class IStreamBase {
public:
    virtual ~IStreamBase();
};

class IFileStreamGlf : public IStreamBase {
public:
    IFileStreamGlf() : file(0) {}
    virtual ~IFileStreamGlf();
    void Open(const char* path);
    static void* operator new(unsigned int size, int line)
    {
        return CustomAlloc(size, FILE_SYSTEM_BASE_FILE, line, 1);
    }

    void* file;   // +4
};

class IFileSystemView {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10();
    virtual const char* getBasePath();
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

class FileSystemGlf {
public:
    virtual ~FileSystemGlf();
    IStreamBase* openFile(const char* name);
    IStreamBase* openResource(const char* name);
};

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

IStreamBase* FileSystemGlf::openFile(const char* name)
{
    char* path = fullPath(name);
    IFileStreamGlf* stream = new (188) IFileStreamGlf();
    stream->Open(path);
    return stream;
}

IStreamBase* FileSystemGlf::openResource(const char* name)
{
    char* path = fullPath(name);
    IFileStreamGlf* stream = new (215) IFileStreamGlf();
    stream->Open(path);
    return stream;
}
