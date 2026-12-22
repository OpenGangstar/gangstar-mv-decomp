// Reconstructed from Miami retail assembly.
//
// The callback classes are header-inline; retail keeps their destructors, out()
// overrides and vtables as weak COMDAT copies. A local, otherwise unused
// constructor helper instantiates the vtables so that D1/D0 are emitted. out()
// and the vtables are uncredited extra definitions linked at retail addresses.

inline void* operator new(unsigned int, void* place) throw() { return place; }
void operator delete(void*) throw();

class CCustomBatchGridSceneNode {
public:
    class IViewCallback {
    public:
        virtual ~IViewCallback() {}
        virtual void out(int, int, int, int) = 0;
    };

    struct SToProcess : public IViewCallback {
        virtual void out(int, int, int, int) {}
    };

    struct SToDelete : public IViewCallback {
        virtual void out(int, int, int, int) {}
    };
};

__attribute__((used)) static void instantiateCallbacks(void* process, void* remove)
{
    new (process) CCustomBatchGridSceneNode::SToProcess();
    new (remove) CCustomBatchGridSceneNode::SToDelete();
}
