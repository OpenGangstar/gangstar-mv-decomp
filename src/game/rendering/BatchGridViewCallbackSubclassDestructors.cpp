// Reconstructed from Miami retail assembly.
//
// SToProcess and SToDelete destructors are header-inline: retail keeps D1 and
// D0 as weak COMDAT copies and has no D2. `used` makes this translation unit
// emit them; the D2 bodies are discarded. in() is declared here without a
// body, so the vtables stay external (retail emits them with in()).

void operator delete(void*) throw();

class CCustomBatchGridSceneNode {
public:
    class IViewCallback {
    public:
        virtual ~IViewCallback() {}
        virtual void in(int, int, int, int) = 0;
        virtual void out(int, int, int, int) = 0;
    };

    struct SToProcess : public IViewCallback {
        virtual __attribute__((used)) ~SToProcess() {}
        virtual void in(int, int, int, int);
        virtual void out(int, int, int, int) {}
    };

    struct SToDelete : public IViewCallback {
        virtual __attribute__((used)) ~SToDelete() {}
        virtual void in(int, int, int, int);
        virtual void out(int, int, int, int) {}
    };
};
