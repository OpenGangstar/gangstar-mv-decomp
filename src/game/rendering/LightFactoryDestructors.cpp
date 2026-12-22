// Reconstructed from Miami retail assembly.
//
// The destructor is header-inline: retail keeps D1 and D0 as weak COMDAT
// copies and has no D2. `used` makes this translation unit emit them; the D2
// body is discarded. createScene() is the key function, declared here without a
// body, so the vtable stays external.

void operator delete(void*) throw();

namespace glitch {
namespace collada {
class CColladaDatabase;
class CColladaFactory {
public:
    virtual ~CColladaFactory();
};
}
}

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    virtual __attribute__((used)) ~CLightFactory() {}
    virtual void* createScene(const glitch::collada::CColladaDatabase& database);
};
