// Reconstructed from Miami retail assembly.
//
// The destructor is header-inline: retail keeps D1 and D0 as weak COMDAT
// copies and has no D2. `used` makes this translation unit emit them; the D2
// body is discarded. createScene() is declared without a body so the vtable stays
// external.

void operator delete(void*) throw();

namespace glitch {
namespace collada {
class CColladaFactory {
public:
    virtual ~CColladaFactory();
};
}
}

class CGameBillboardFactory : public glitch::collada::CColladaFactory {
public:
    virtual __attribute__((used)) ~CGameBillboardFactory() {}
    virtual void* createScene();
};
