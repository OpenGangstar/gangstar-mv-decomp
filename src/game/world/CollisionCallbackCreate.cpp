// Reconstructed from Miami retail assembly.
// Minimal STLport-compatible deque<void*> view: finish iterator at +16.
// Segment handles are queued only while collision creation is enabled.

namespace std {
template <class T> class allocator {};

template <class T, class A = allocator<T> > class deque {
public:
    void push_back(const T& value)
    {
        if (finishCur != finishLast - 1) {
            *finishCur = value;
            ++finishCur;
        } else {
            _M_push_back_aux_v(value);
        }
    }
    void _M_push_back_aux_v(const T& value);

private:
    T* startCur;
    T* startFirst;
    T* startLast;
    T** startNode;
    T* finishCur;   // +16
    T* finishFirst; // +20
    T* finishLast;  // +24
    T** finishNode; // +28
};
} // namespace std

extern std::deque<void*> gCollisionSegmentHandles;
extern bool g_createCollisions;

void CreateCollisionCallback(int unused, void* handle, void* user)
{
    if (__builtin_expect(g_createCollisions, 0))
        gCollisionSegmentHandles.push_back(handle);
}
