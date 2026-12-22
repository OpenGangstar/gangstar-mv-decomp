// Reconstructed from Miami retail assembly.
// Header-inline in retail (weak). The CustomAlloc file/line pair is the retail argument (CCustomIrrFactory.h:23).

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

static const char kIrrFactoryFile[] =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\/CCustomIrrFactory.h";

namespace glf {
class Fs;
}

namespace glitch {
namespace io {

class IFileSystem {
public:
    virtual ~IFileSystem();

    int ReferenceCounter;   // +4
};

class CGlfFileSystem : public IFileSystem {
public:
    CGlfFileSystem(glf::Fs& fs);
    virtual ~CGlfFileSystem();

    unsigned char unknown8[40];
};

}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(T* pointer) : px(pointer)
    {
        if (px)
            ++px->ReferenceCounter;
    }

    intrusive_ptr(const intrusive_ptr& other);
    ~intrusive_ptr();

private:
    T* px;
};
}

class CCustomFileSystem : public glitch::io::CGlfFileSystem {
public:
    CCustomFileSystem(glf::Fs& fs) : CGlfFileSystem(fs) {}
    virtual void* createAndOpenFile(const char* name);
};

class CCustomIrrFactor {
public:
    boost::intrusive_ptr<glitch::io::IFileSystem> createFileSystem(glf::Fs& fs);
};

__attribute__((weak)) boost::intrusive_ptr<glitch::io::IFileSystem> CCustomIrrFactor::createFileSystem(glf::Fs& fs)
{
    return new (kIrrFactoryFile, 23) CCustomFileSystem(fs);
}
