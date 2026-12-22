// Reconstructed from Miami retail assembly.
//
// The destructor is header-inline: retail keeps D1 and D0 as weak COMDAT
// copies and has no D2. `used` makes this translation unit emit them; the D2
// body is discarded. createFileSystem() is declared without a body so the vtable stays
// external.

void operator delete(void*) throw();

namespace glitch {
class CIrrFactory {
public:
    virtual ~CIrrFactory();
};
}

class CCustomIrrFactor : public glitch::CIrrFactory {
public:
    virtual __attribute__((used)) ~CCustomIrrFactor() {}
    virtual void* createFileSystem();
};
