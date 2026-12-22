// Reconstructed from Miami retail assembly.
//
// The destructor is header-inline: retail keeps D1 and D0 as weak COMDAT
// copies and has no D2. `used` makes this translation unit emit them; the D2
// body is discarded. createMaterial() is declared without a body so the vtable stays
// external, as in retail.

void operator delete(void*) throw();

namespace glitch {
namespace collada {
class CColladaFactory {
public:
    virtual ~CColladaFactory();
};
}
}

class CGameFactory : public glitch::collada::CColladaFactory {
public:
    virtual __attribute__((used)) ~CGameFactory() {}
    virtual void* createMaterial();
};
