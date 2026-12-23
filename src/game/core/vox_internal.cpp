// vox_internal.cpp: Miami translation unit (retail file symbol index 41328), verified in
// per-TU mode (miami_tu_v1). Reconstructed from Miami retail assembly; the function comes
// from the pool worker misc-1 (ApplicationLifecycle.cpp).
//
// The linker kept this file's WEAK copy of the template instance. Its caller is not matched,
// so an explicit instantiation emits it (kept_weak).

namespace vox {
class StreamInterface {
public:
    virtual ~StreamInterface();
};
}

template <class T> void Destruct(T* object)
{
    object->~T();
}

template void Destruct<vox::StreamInterface>(vox::StreamInterface*);
