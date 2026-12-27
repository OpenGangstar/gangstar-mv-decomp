// CCustomIrrFactory.cpp: one source for the retail translation unit CCustomIrrFactory.cpp
// (STT_FILE #5336), verified in got-tools per-TU mode (miami_tu_v1). It merges the former
// per-function units CustomIrrFactorCreateSceneManager.cpp, CustomIrrFactorCreateFileSystem.cpp,
// CustomIrrFactorDestructor.cpp, CustomResFactoryDestructors.cpp and
// CustomResFactoryGetTexture.cpp.
//
// Reconstructed from Miami retail assembly.
// CCustomResFactory::getTexture first tries a performance-tier variant of
// the image file: "<name>_hi<ext>" or "<name>_lo<ext>", picked by
// gPhonePerf, used when it exists.
// - Atlas paths that are not "Bitmaptexture" become CStreamTextures. Each is
//   registered as poolable with the stream texture manager and yields its
//   pool texture.
// - An unchanged path falls back to the base CResFactory.
// - Otherwise the texture manager loads the variant path.
// Textures from the last two paths get the global LOD bias. The poolable vector's
// push_back (and its STLport overflow path) is inline. The 256-byte name
// buffer brings in the stack protector. Field names are inferred from use.

extern "C" {
char* strrchr(const char* text, int character);
char* strncpy(char* destination, const char* source, unsigned int size);
char* strcat(char* destination, const char* source);
char* strstr(const char* text, const char* pattern);
void* memmove(void* destination, const void* source, unsigned int size);
}
void* CustomAlloc(unsigned int size);
void* CustomAlloc(unsigned int size, const char* file, int line, int hint);
void CustomFree(void* pointer, int hint);
void operator delete(void*) throw();
void operator delete[](void*) throw();

#define CCUSTOMIRRFACTORY_FILE \
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CCustomIrrFactory.cpp"

// "atlas", "_lo" and "_hi" are pooled with CCustomFileSystem.cpp's strings
// in retail, so they are named arrays here, each in its own section.
static const char kAtlas[] = "atlas";
static const char kLowSuffix[] = "_lo";
static const char kHighSuffix[] = "_hi";
// The CustomAlloc file argument of the CCustomIrrFactory.h inline members.
static const char customIrrFactoryHeader[] =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\/CCustomIrrFactory.h";

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace glf {
class Fs;
namespace fs {
bool DoesFileExist(const char* path);
}
}

namespace std {
template <class C>
struct char_traits;
template <class C, class Traits, class Alloc>
class basic_string;
}

namespace boost {
template <class T>
class intrusive_ptr {
    typedef intrusive_ptr this_type;
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T* pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        this_type(other).swap(*this);
        return *this;
    }
    intrusive_ptr& operator=(T* other)
    {
        this_type(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* temporary = px;
        px = other.px;
        other.px = temporary;
    }
    T* get() const { return px; }
    T* operator->() const { return px; }
private:
    T* px;
};
}

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    void grab() const { ++referenceCounter; }
    bool drop() const;
private:
    mutable int referenceCounter;   // +4
};
inline void intrusive_ptr_add_ref(const IReferenceCounted* object)
{
    object->grab();
}
inline void intrusive_ptr_release(const IReferenceCounted* object)
{
    object->drop();
}

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
namespace core {
template <class T, memory::E_MEMORY_HINT Hint>
class SAllocator;
}
typedef std::basic_string<char, std::char_traits<char>, core::SAllocator<char, memory::EMH_DEFAULT> >
    stringc;

namespace io {
class IReadFile;

class IFileSystem : public IReferenceCounted {
public:
    virtual ~IFileSystem();
};

class CGlfFileSystem : public IFileSystem {
public:
    CGlfFileSystem(glf::Fs& fs);
    virtual ~CGlfFileSystem();

    unsigned char unknown8[40];
};
}

namespace video {
class ITexture : public IReferenceCounted {
public:
    void setLODBias(float bias)
    {
        if (bias != lodBias) {
            lodBias = bias;
            dirtyFlags |= 0x100;
        }
    }
private:
    unsigned char unknown8[0x44 - 8];
    unsigned short dirtyFlags;   // +0x44
    unsigned char unknown46[0x4c - 0x46];
    float lodBias;               // +0x4c
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char* name, const char* path);
};
}

namespace collada {
class CResFile;
struct SImage {
    const char* id;     // +0
    const char* sid;    // +4
    const char* path;   // +8
};

class CResFactory {
public:
    virtual ~CResFactory();
    virtual boost::intrusive_ptr<video::ITexture> getTexture(CResFile* file, const stringc& name,
                                                     io::IReadFile* readFile,
                                                     video::CTextureManager* manager,
                                                     SImage* image);
};
}
}

struct PhonePerf {
    unsigned char unknown0[41];
    bool highQuality;   // +41
};
extern PhonePerf gPhonePerf;
extern float g_texLODBias;

class CStreamTexture {
public:
    CStreamTexture(glitch::collada::CResFile* file, const glitch::stringc& name,
                   glitch::io::IReadFile* readFile, glitch::video::CTextureManager* manager,
                   glitch::collada::SImage* image, const char* path);
    glitch::video::ITexture* getPoolTexture();
private:
    unsigned char unknown0[120];
};

// STLport vector<CStreamTexture*> with the GameAllocator (CustomAlloc and
// CustomFree).
struct StreamTextureVector {
    CStreamTexture** start;
    CStreamTexture** finish;
    CStreamTexture** endOfStorage;

    static const unsigned int& maximum(const unsigned int& left, const unsigned int& right)
    {
        return left < right ? right : left;
    }
    static void* copyTrivial(const void* first, const void* last, void* result)
    {
        const unsigned int size = static_cast<const char*>(last) - static_cast<const char*>(first);
        return size ? static_cast<char*>(memmove(result, first, size)) + size : result;
    }
    void insertOverflow(CStreamTexture** position, CStreamTexture* const& value)
    {
        const unsigned int oldSize = finish - start;
        const unsigned int length = oldSize + maximum(oldSize, 1u);
        CStreamTexture** newStart =
            static_cast<CStreamTexture**>(CustomAlloc(length * sizeof(CStreamTexture*)));
        CStreamTexture** newFinish =
            static_cast<CStreamTexture**>(copyTrivial(start, position, newStart));
        *newFinish = value;
        ++newFinish;
        CustomFree(start, 0);
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }
    void push_back(CStreamTexture* const& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            insertOverflow(finish, value);
        }
    }
};

class CStreamTextureManager {
public:
    static CStreamTextureManager* Get();
    StreamTextureVector& getPoolableTextures();
};

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X;
    T Y;
    T Z;
};
typedef vector3d<float> vector3df;
}

// A header constant of the glitch particle system: every including file gets its
// own copy, initialised at startup.
namespace ps {
static const core::vector3df vHalf(0.5f, 0.5f, 0.5f);
}

namespace video { class IVideoDriver; }
namespace gui { class ICursorControl; class IGUIEnvironment; }
class IOSOperator;
namespace scene { class IMeshCache; }

class CIrrFactory {
public:
    CIrrFactory();
    virtual ~CIrrFactory();
    virtual boost::intrusive_ptr<io::IFileSystem> createFileSystem(glf::Fs& fs);
    virtual void* createSceneManager(video::IVideoDriver* driver,
                                     const boost::intrusive_ptr<io::IFileSystem>& fileSystem,
                                     gui::ICursorControl* cursorControl,
                                     gui::IGUIEnvironment* guiEnvironment);
    virtual void* createGUIEnvironment(const boost::intrusive_ptr<io::IFileSystem>& fileSystem,
                                       video::IVideoDriver* driver, IOSOperator* osOperator);
};
}

class CCustomFileSystem : public glitch::io::CGlfFileSystem {
public:
    CCustomFileSystem(glf::Fs& fs) : CGlfFileSystem(fs) {}
    virtual void* createAndOpenFile(const char* name);
};

class CCustomSceneManager {
public:
    CCustomSceneManager(glitch::video::IVideoDriver* driver,
                        const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                        glitch::gui::ICursorControl* cursorControl,
                        glitch::scene::IMeshCache* meshCache,
                        glitch::gui::IGUIEnvironment* guiEnvironment);

private:
    unsigned char storage[684];
};

// CCustomIrrFactory.h: every member is inline, so retail keeps the destructor,
// createFileSystem, createSceneManager and the vtable as WEAK COMDAT copies. The
// global customFactory's construction and atexit registration pull them in.
class CCustomIrrFactor : public glitch::CIrrFactory {
public:
    virtual ~CCustomIrrFactor() {}

    virtual boost::intrusive_ptr<glitch::io::IFileSystem> createFileSystem(glf::Fs& fs)
    {
        return new (customIrrFactoryHeader, 23, 1) CCustomFileSystem(fs);
    }

    virtual void* createSceneManager(glitch::video::IVideoDriver* driver,
                                     const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                                     glitch::gui::ICursorControl* cursorControl,
                                     glitch::gui::IGUIEnvironment* guiEnvironment)
    {
        return new (customIrrFactoryHeader, 18, 1)
            CCustomSceneManager(driver, fileSystem, cursorControl, 0, guiEnvironment);
    }
};

CCustomIrrFactor customFactory;

class CCustomResFactory : public glitch::collada::CResFactory {
public:
    virtual ~CCustomResFactory();
    virtual boost::intrusive_ptr<glitch::video::ITexture> getTexture(
        glitch::collada::CResFile* file, const glitch::stringc& name,
        glitch::io::IReadFile* readFile, glitch::video::CTextureManager* manager,
        glitch::collada::SImage* image);

    static char* buffer;
    static char* temp;
};

char* CCustomResFactory::buffer;
char* CCustomResFactory::temp;

boost::intrusive_ptr<glitch::video::ITexture> CCustomResFactory::getTexture(
    glitch::collada::CResFile* file, const glitch::stringc& name,
    glitch::io::IReadFile* readFile, glitch::video::CTextureManager* manager,
    glitch::collada::SImage* image)
{
    boost::intrusive_ptr<glitch::video::ITexture> texture;
    const char* path = image->path;
    const char* suffix = gPhonePerf.highQuality ? kHighSuffix : kLowSuffix;
    char variant[256];
    const char* extension = strrchr(path, '.');
    strncpy(variant, path, extension - path);
    variant[extension - path] = 0;
    strcat(variant, suffix);
    strcat(variant, extension);
    if (glf::fs::DoesFileExist(variant))
        path = variant;

    const char* bitmap = strstr(path, "Bitmaptexture");
    const char* atlas = strstr(path, kAtlas);
    if (atlas && !bitmap) {
        CStreamTexture* streamTexture = new (CCUSTOMIRRFACTORY_FILE, 72, 1)
            CStreamTexture(file, name, readFile, manager, image, path);
        CStreamTextureManager::Get()->getPoolableTextures().push_back(streamTexture);
        texture = streamTexture->getPoolTexture();
    } else {
        if (image->path == path)
            texture = glitch::collada::CResFactory::getTexture(file, name, readFile, manager, image);
        else
            texture = manager->getTexture(path, 0);
        if (texture.get())
            texture->setLODBias(g_texLODBias);
    }
    return texture;
}

CCustomResFactory::~CCustomResFactory()
{
    if (buffer) {
        delete[] buffer;
        buffer = 0;
    }
    if (temp) {
        delete[] temp;
        temp = 0;
    }
}
