// Reconstructed from Miami retail assembly (CCustomBatchGridSceneNode.cpp).
// The streaming callback queues the segment handle when collisions are being
// created, then sleeps for 5 ms every third call while streaming sleep is
// forced.
//
// The TU's anchored .bss block (0xaa54ec) starts with two function-local
// counters of CCustomBatchGridSceneNode members and glitch::ps::vHalf; they
// belong to other functions and are only reserved here (foreign rows).

namespace std {
template <class T> class allocator {};

template <class T, class A = allocator<T> >
class deque {
public:
    struct iterator {
        T* _M_cur;
        T* _M_first;
        T* _M_last;
        T** _M_node;
    };

    void push_back(const T& value)
    {
        if (_M_finish._M_cur != _M_finish._M_last - 1) {
            *_M_finish._M_cur = value;
            ++_M_finish._M_cur;
        } else {
            _M_push_back_aux_v(value);
        }
    }
    void _M_push_back_aux_v(const T& value);

    iterator _M_start;
    iterator _M_finish;
    T** _M_map;
    unsigned _M_map_size;
};
}

namespace glf {
class Thread {
public:
    static void Sleep(unsigned ms);
};
}

extern bool g_createCollisions;
extern bool g_forceStreamingSleep;
extern std::deque<void*> gCollisionSegmentHandles;

static int reservedCreateCollisionsCount __attribute__((used));
static int reservedCreateCollisionsListCountcol __attribute__((used));
static float reservedParticleHalf[3] __attribute__((used));

void CreateCollisionCallbackWithSleep(int, void* handle, void*)
{
    static int count;
    if (__builtin_expect(g_createCollisions, 0))
        gCollisionSegmentHandles.push_back(handle);
    if (++count > 2 && __builtin_expect(g_forceStreamingSleep, 0)) {
        count = 0;
        glf::Thread::Sleep(5);
    }
}
