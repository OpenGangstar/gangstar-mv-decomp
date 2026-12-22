// Reconstructed from Miami retail assembly.
// CCustomFileSystem::createAndOpenFile first tries a quality-specific
// variant of the requested file. It inserts "_hi" (when the gPhonePerf
// flag at +41 is set) or "_lo" before the extension. When that variant
// exists and opens, it is returned as a CGlfReadFile. A variant that exists
// but does not open is dropped and 0 is returned. Otherwise the request
// goes to glitch's CGlfFileSystem. The allocation records the original
// source path and line 101. The function uses a 256-byte stack buffer,
// which -fstack-protector guards. The class views are partial; gPhonePerf
// field names are placeholders.

extern "C" {
char* strrchr(const char* text, int character);
char* strncpy(char* destination, const char* source, unsigned int count);
char* strcat(char* destination, const char* source);
}

void* CustomAlloc(unsigned int size, const char* source, int line, int category);

inline void* operator new(unsigned int size, const char* source, int line, int category)
{
    return CustomAlloc(size, source, line, category);
}

namespace glf { namespace fs {
bool DoesFileExist(const char* path);
} }

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;
};

namespace io {
class IReadFile : public virtual IReferenceCounted {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual bool isOpen() const;
};
}
}

struct PhonePerformance {
    unsigned char unknown0[41];
    bool highQuality;   // +41
};

extern PhonePerformance gPhonePerf;

namespace glitch { namespace io {
class CGlfReadFile {
public:
    CGlfReadFile(const char* fileName);
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual bool isOpen() const;
    bool drop() const { return reinterpret_cast<const IReferenceCounted*>(this)->drop(); }
private:
    unsigned char storage[40];   // 44-byte object (retail allocation size)
};

class CGlfFileSystem {
public:
    CGlfReadFile* createAndOpenFile(const char* fileName);
};
} }

class CCustomFileSystem : public glitch::io::CGlfFileSystem {
public:
    glitch::io::CGlfReadFile* createAndOpenFile(const char* fileName);
};

glitch::io::CGlfReadFile* CCustomFileSystem::createAndOpenFile(const char* fileName)
{
    char path[256];
    const char* suffix = gPhonePerf.highQuality ? "_hi" : "_lo";
    const char* extension = strrchr(fileName, '.');
    int length = extension - fileName;
    strncpy(path, fileName, length);
    path[length] = 0;
    strcat(path, suffix);
    strcat(path, extension);
    if (glf::fs::DoesFileExist(path)) {
        glitch::io::CGlfReadFile* file = new (
            "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CCustomFileSystem.cpp", 101, 1)
            glitch::io::CGlfReadFile(path);
        if (!file->isOpen()) {
            file->drop();
            file = 0;
        }
        return file;
    }
    return glitch::io::CGlfFileSystem::createAndOpenFile(fileName);
}
