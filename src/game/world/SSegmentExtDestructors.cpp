// Reconstructed from Miami retail assembly.
// Frees the pooled body definition, drops the live segment count and
// destroys the 10-byte contact records (STLport-style reverse destroy loop).

void CustomFree(void* pointer, int hint);

namespace glitch {
namespace core {
template<class T> struct vector3d {
    ~vector3d() {}
    T X, Y, Z;
};
} // namespace core
} // namespace glitch

template<class T> class GameAllocator {
public:
    void deallocate(T* pointer, unsigned int)
    {
        if (pointer)
            CustomFree(pointer, 0);
    }
};

template<class It> class ReverseIterator {
public:
    explicit ReverseIterator(It it) : current(it) {}
    It base() const { return current; }
    ReverseIterator& operator++()
    {
        --current;
        return *this;
    }

    It current;
};

template<class T> inline void destroyRange(ReverseIterator<T*> first, ReverseIterator<T*> last)
{
    for (; first.current != last.current; ++first) {
        T* p = first.current - 1;
        p->~T();
    }
}

template<class T> class GameVectorBase : private GameAllocator<T> {
public:
    GameVectorBase() : start(0), finish(0), endOfStorage(0) {}
    ~GameVectorBase()
    {
        if (start != 0)
            this->deallocate(start, endOfStorage - start);
    }

    T* start;
    T* finish;
    T* endOfStorage;
};

template<class T> class GameVector : public GameVectorBase<T> {
public:
    ~GameVector()
    {
        destroyRange(ReverseIterator<T*>(this->finish), ReverseIterator<T*>(this->start));
    }
};

struct SegmentContact {
    ~SegmentContact() {}
    short values[5];
};

struct CollisionBodyDef {
    ~CollisionBodyDef();
    static void Free(void* pointer);
    static void operator delete(void* pointer) { Free(pointer); }
};

extern int gNumSegments;

struct SSegmentExt {
    ~SSegmentExt();

    short unknown0;
    short unknown2;
    CollisionBodyDef* body;            // +4
    GameVector<SegmentContact> contacts; // +8
    void* owner;                       // +20
};

SSegmentExt::~SSegmentExt()
{
    delete body;
    body = 0;
    --gNumSegments;
}
