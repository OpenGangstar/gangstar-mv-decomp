// Reconstructed from Miami retail assembly.
// vox file callbacks routed through glitch::io::IReadFile. The file system
// is reached through Application at +0x179bc, then +52; its open slot is +12.

class Application {
public:
    static Application* GetInstance();
};

namespace vox {
enum VoxFileAccessMode { VoxFileAccessRead };
enum VoxFileSeekOrigin { VoxFileSeekSet, VoxFileSeekCurrent, VoxFileSeekEnd };
}

namespace glitch {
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
    virtual bool seek(long offset, bool relative); // +24
    virtual void slot1c();
    virtual long getSize() const; // +32
    virtual long getPos() const;  // +36
};

class IFileSystem {
public:
    virtual ~IFileSystem();
    virtual void slot08();
    virtual IReadFile* createAndOpenFile(const char* name); // +12
};
}
}

// Partial views of the objects on the open path.
struct FileSystemHolder {
    unsigned char unknown[52];
    glitch::io::IFileSystem* fileSystem; // +52
};

struct ApplicationStorage {
    unsigned char unknown[0x179bc];
    FileSystemHolder* holder; // +0x179bc
};

void* openWrapper(const char* name, vox::VoxFileAccessMode)
{
    ApplicationStorage* app = reinterpret_cast<ApplicationStorage*>(Application::GetInstance());
    return app->holder->fileSystem->createAndOpenFile(name);
}

void closeWrapper(void* handle)
{
    static_cast<glitch::io::IReadFile*>(handle)->drop();
}

// Retail forwards the third argument as the byte count.
int readWrapper(void* destination, int, int count, void* handle)
{
    return static_cast<glitch::io::IReadFile*>(handle)->read(destination, count);
}

int tellWrapper(void* handle)
{
    return static_cast<glitch::io::IReadFile*>(handle)->getPos();
}
