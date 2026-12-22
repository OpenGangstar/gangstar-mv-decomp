// Reconstructed from Miami retail assembly.
// FileSystemGlf::openSavefile opens a new IFileStreamGlf on the name as
// given, with no base-path prefix (see FileSystemGlfOpen.cpp). The
// allocation is tagged with FileSystemBase.cpp's path and line 222.
// Slot and field names are placeholders.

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

class FileSystemGlf {
public:
    virtual ~FileSystemGlf();
    IStreamBase* openSavefile(const char* name);
};

IStreamBase* FileSystemGlf::openSavefile(const char* name)
{
    IFileStreamGlf* stream = new (222) IFileStreamGlf();
    stream->Open(name);
    return stream;
}
