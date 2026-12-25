// Reconstructed from Miami retail assembly.
//
// The destructor is header-inline: retail keeps D1 and D0 as weak COMDAT
// copies and has no D2. `used` makes this translation unit emit them; the D2
// body is discarded. createAndOpenFile() is the key function, so this file also
// emits the vtable.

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

void operator delete(void*) throw();
void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

extern "C" {
char* strrchr(const char* text, int character);
char* strncpy(char* target, const char* source, unsigned int count);
char* strcat(char* target, const char* source);
}

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace glitch {
namespace memory { enum E_MEMORY_HINT { EMH_DEFAULT = 0 }; }
namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {};
}
}

// STLport short-string layout: a 16-byte local buffer in a union with the heap pointer. The
// storage limit points at the end of the local buffer while that one is in use.
namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator>
class basic_string {
public:
    basic_string(const T* source, const Allocator& allocator = Allocator());
    ~basic_string();

    const T* c_str() const
    {
        return storageLimit == storage.local + 16 ? storage.local : storage.heap;
    }

private:
    union {
        T local[16];
        T* heap;
    } storage;
    T* finish;
    T* storageLimit;
};
}

typedef std::basic_string<char, std::char_traits<char>,
    glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > FilePath;

namespace glf {
namespace fs {
bool DoesFileExist(const char* path);
}
}

namespace glitch {
namespace video { class IVideoDriver; }

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
    void drop() const;

private:
    mutable int referenceCount; // +4
};

namespace io {
// Partial view: only the slot that this file calls is named.
class IReadFile : public IReferenceCounted {
public:
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8(); virtual void slot9();
    virtual void slot10(); virtual void slot11(); virtual void slot12(); virtual void slot13();
    virtual void slot14();
    virtual bool isOpen() const; // slot 15
};

class CGlfReadFile : public IReadFile {
public:
    CGlfReadFile(const char* fileName);

private:
    unsigned char storage[44 - 8];
};

class IWriteFile;

// The members after createAndOpenFile are in the order of retail's vtable. Their return types are
// not part of the names and are not known, except where they are used.
class CGlfFileSystem : public IReferenceCounted {
public:
    virtual ~CGlfFileSystem();
    virtual IReadFile* createAndOpenFile(const char* name);
    virtual IReadFile* createMemoryReadFile(void* memory, int size, const char* name, bool deleteMemory);
    virtual IWriteFile* createAndWriteFile(const char* name, bool append);
    virtual bool addZipFileArchive(const char* name, bool ignoreCase, bool ignorePaths);
    virtual bool addFolderFileArchive(const char* name, bool ignoreCase, bool ignorePaths);
    virtual bool addPakFileArchive(const char* name, bool ignoreCase, bool ignorePaths);
    virtual bool addObfuscationFileMap(const char* name, unsigned char key, FilePath path);
    virtual bool removeFileArchive(const char* name);
    virtual const char* getWorkingDirectory();
    virtual bool changeWorkingDirectoryTo(const char* name);
    virtual FilePath getAbsolutePath(const FilePath& name) const;
    virtual FilePath getFileDir(const FilePath& name) const;
    virtual FilePath getFileBasename(const FilePath& name, bool keepExtension) const;
    virtual void* createFileList() const;
    virtual bool existFile(const char* name) const;
    virtual bool existFile(const FilePath& name) const;
    virtual void* createXMLReader(const char* name);
    virtual void* createXMLReader(IReadFile* file);
    virtual void* createXMLReaderUTF8(const char* name);
    virtual void* createXMLReaderUTF8(IReadFile* file);
    virtual void* createXMLWriter(const char* name);
    virtual void* createXMLWriter(IWriteFile* file);
    virtual void* createEmptyAttributes(video::IVideoDriver* driver);
    virtual void clear();
};
}
}

class CCustomFileSystem : public glitch::io::CGlfFileSystem {
public:
    virtual __attribute__((used)) ~CCustomFileSystem() {}
    virtual glitch::io::IReadFile* createAndOpenFile(const char* name);
    virtual FilePath getAbsolutePath(const FilePath& filename) const;
};

struct PhonePerf {
    unsigned char unknown0[41];
    bool highQuality; // +41
};

extern PhonePerf gPhonePerf;

// Opens the "_hi" or "_lo" variant of the file, chosen by the phone's speed, when there is one, and
// the file itself otherwise.
glitch::io::IReadFile* CCustomFileSystem::createAndOpenFile(const char* name)
{
    char path[256];
    const char* suffix = gPhonePerf.highQuality ? "_hi" : "_lo";
    const char* extension = strrchr(name, '.');
    const int length = extension - name;
    strncpy(path, name, length);
    path[length] = 0;
    strcat(path, suffix);
    strcat(path, extension);
    glitch::io::IReadFile* result;
    if (glf::fs::DoesFileExist(path)) {
        glitch::io::IReadFile* file =
            new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CCustomFileSystem.cpp", 101, 1)
                glitch::io::CGlfReadFile(path);
        if (file->isOpen()) {
            result = file;
        } else {
            file->drop();
            result = 0;
        }
    } else {
        result = glitch::io::CGlfFileSystem::createAndOpenFile(name);
    }
    return result;
}

FilePath CCustomFileSystem::getAbsolutePath(const FilePath& filename) const
{
    return FilePath(filename.c_str());
}
