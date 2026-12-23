// Reconstructed from Miami retail assembly.
//
// The destructor is header-inline: retail keeps D1 and D0 as weak COMDAT
// copies and has no D2. `used` makes this translation unit emit them; the D2
// body is discarded. createAndOpenFile() is declared without a body so the vtable stays
// external, as in retail.

void operator delete(void*) throw();

namespace glitch {
namespace io {
class CGlfFileSystem {
public:
    virtual ~CGlfFileSystem();
};
}
}

class CCustomFileSystem : public glitch::io::CGlfFileSystem {
public:
    virtual __attribute__((used)) ~CCustomFileSystem() {}
    virtual void* createAndOpenFile(const char* name);
};
