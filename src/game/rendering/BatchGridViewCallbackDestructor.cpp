// Reconstructed from Miami retail assembly.
//
// IViewCallback is header-inline: retail keeps D1, D0 and the vtable as weak
// COMDAT copies and has no D2. `used` makes this translation unit emit them;
// the D2 body is discarded and the vtable is an uncredited extra definition.

void operator delete(void*) throw();

class CCustomBatchGridSceneNode {
public:
    class IViewCallback {
    public:
        virtual __attribute__((used)) ~IViewCallback() {}
        virtual void in(int, int, int, int) = 0;
        virtual void out(int, int, int, int) = 0;
    };
};
