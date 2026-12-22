// Reconstructed from Miami retail assembly.
//
// getTexture is declared first so that it, not the destructor, is the key
// function; the vtable stays external.

namespace glitch {
namespace io { class IReadFile; }
namespace video { class ITexture; class CTextureManager; }
namespace collada {
class CResFile;
struct SImage;
class CResFactory {
public:
    virtual ~CResFactory();
};
}
}

void operator delete[](void*) throw();
void operator delete(void*) throw();

class CCustomResFactory : public glitch::collada::CResFactory {
public:
    virtual glitch::video::ITexture* getTexture(glitch::collada::CResFile*, const char*,
                                               glitch::io::IReadFile*, glitch::video::CTextureManager*,
                                               glitch::collada::SImage*);
    virtual ~CCustomResFactory();

    static char* buffer;
    static char* temp;
};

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
