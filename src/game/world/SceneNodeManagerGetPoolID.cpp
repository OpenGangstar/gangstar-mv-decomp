// Adapted from gangstar-wch-decomp src/game/world/SceneNodeManager.cpp:228-234
// at 69988911f45f44aa0abe5305ed57be7161e1d984.
// See src/game/world/WCH-LICENSE.txt for the MIT notice.

void GlitchFree(void* allocation);

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { DefaultMemoryHint = 0 };
}

namespace core {
template<class T, memory::E_MEMORY_HINT Hint>
class SAllocator {};
}

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    void grab() const { ++referenceCount; }
    bool drop() const;

private:
    mutable int referenceCount;
};
}

// Narrow STLport view for the string specialization in the Miami library.
namespace std {
template<class T> struct char_traits;
template<class T, class Traits, class Allocator> class basic_string;

template<class Allocator>
class basic_string<char, char_traits<char>, Allocator> {
public:
    basic_string(const char* source, const Allocator& allocator = Allocator());

    ~basic_string()
    {
        if (storageLimit != storage.local + sizeof(storage.local) && storage.heap)
            GlitchFree(storage.heap);
    }

    const char* c_str() const
    {
        return storageLimit == storage.local + sizeof(storage.local)
            ? storage.local : storage.heap;
    }

private:
    union {
        char local[16];
        char* heap;
    } storage;
    char* finish;
    char* storageLimit;
};
}

namespace glitch {
namespace io {
class IReadFile;
class IWriteFile;
typedef std::basic_string<char, std::char_traits<char>,
    core::SAllocator<char, memory::DefaultMemoryHint> > FilePath;

class IFileSystem : public IReferenceCounted {
public:
    virtual IReadFile* createAndOpenFile(const char*) = 0;
    virtual IReadFile* createMemoryReadFile(void*, int, const char*, bool) = 0;
    virtual IWriteFile* createAndWriteFile(const char*, bool) = 0;
    virtual bool addZipFileArchive(const char*, bool, bool) = 0;
    virtual bool addFolderFileArchive(const char*, bool, bool) = 0;
    virtual bool addPakFileArchive(const char*, bool, bool) = 0;
    virtual void addObfuscationFileMap(const char*, unsigned char, FilePath) = 0;
    virtual bool removeFileArchive(const char*) = 0;
    virtual const char* getWorkingDirectory() = 0;
    virtual bool changeWorkingDirectoryTo(const char*) = 0;
    virtual FilePath getAbsolutePath(const FilePath&) const = 0;
};
}

namespace {
class FileSystemReference {
public:
    explicit FileSystemReference(io::IFileSystem* fileSystem) : pointer(fileSystem)
    {
        if (pointer)
            pointer->grab();
    }

    ~FileSystemReference()
    {
        if (pointer)
            pointer->drop();
    }

    io::IFileSystem* operator->() const { return pointer; }

private:
    FileSystemReference(const FileSystemReference&);
    FileSystemReference& operator=(const FileSystemReference&);
    io::IFileSystem* pointer;
};
}

class IDevice {
public:
    io::IFileSystem* getFileSystem() const { return fileSystem; }

private:
    unsigned char precedingFileSystem[0x34];
    io::IFileSystem* fileSystem;
};
}

class Application {
public:
    static Application* GetInstance();

    glitch::IDevice* GetDevice() const { return device; }

private:
    unsigned char precedingDevice[0x179bc];
    glitch::IDevice* device;
};

class SceneNodeManager {
public:
    int getPoolID(const char* path) const;
    int getPoolID(int key) const;

private:
    unsigned int crc(const char* name) const;
};

typedef char FilePathSize[sizeof(glitch::io::FilePath) == 24 ? 1 : -1];

int SceneNodeManager::getPoolID(const char* path) const
{
    glitch::FileSystemReference fileSystem(Application::GetInstance()->GetDevice()->getFileSystem());
    const int key = crc(fileSystem->getAbsolutePath(path).c_str());
    return getPoolID(key);
}
