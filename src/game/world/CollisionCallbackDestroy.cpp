// Reconstructed from Miami retail assembly.
// Minimal STLport-compatible deque<void*> view: finish iterator at +16.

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

extern std::deque<void*> g_removedCollisionSegmentHandles;

void DestroyCollisionCallback(int unused, void* handle, void* user)
{
    g_removedCollisionSegmentHandles.push_back(handle);
}
