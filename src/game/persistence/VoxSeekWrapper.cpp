// Reconstructed from Miami retail assembly.
// Flags: -fno-crossjumping (retail keeps the SEEK_SET case and default as
// separate seek calls; GCC cross-jumping otherwise merges them), -fno-short-enums.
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

int seekWrapper(void* handle, int offset, vox::VoxFileSeekOrigin origin)
{
    glitch::io::IReadFile* file = static_cast<glitch::io::IReadFile*>(handle);
    switch (origin) {
    case vox::VoxFileSeekSet:
        return file->seek(offset, false);
    case vox::VoxFileSeekCurrent:
        return file->seek(offset, true);
    case vox::VoxFileSeekEnd:
        return file->seek(file->getSize(), false);
    default:
        return file->seek(offset, false);
    }
}
