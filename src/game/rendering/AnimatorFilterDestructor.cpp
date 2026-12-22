// Reconstructed from Miami retail assembly.
//
// The destructor is header-inline: retail keeps D1 and D0 as weak COMDAT
// copies and has no D2. `used` makes this translation unit emit them; the D2
// body is discarded. The destructor is the only virtual, so the weak vtable is
// emitted too, as an uncredited extra definition.

void operator delete(void*) throw();

class CustomSceneNodeAnimatorFilter {
public:
    virtual __attribute__((used)) ~CustomSceneNodeAnimatorFilter() {}
};
