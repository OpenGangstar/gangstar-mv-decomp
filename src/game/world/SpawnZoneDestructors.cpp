// Reconstructed from Miami retail assembly.
// Partial Miami ABI view of SpawnZone. Frees the three GameAllocator vectors
// (the 44-byte road-block records use the STLport reverse destroy loop) and
// the name string, then runs the SpawnPoint base destructor.
// SpawnZone::slot1 is an undefined key function, so the vtable stays external.

void CustomFree(void* pointer, int hint);

namespace std {
template <class T> class allocator {};
} // namespace std

namespace stlp_priv {
template <class C, class A> class _String_base {
public:
    ~_String_base() { _M_deallocate_block(); }
    void _M_deallocate_block();

private:
    C* start;
    C* finish;
    C* endOfStorage;
    C buffer[12];
};
} // namespace stlp_priv

template <class T> class GameAllocator {
public:
    void deallocate(T* pointer, unsigned int)
    {
        if (pointer)
            CustomFree(pointer, 0);
    }
};

template <class It> class ReverseIterator {
public:
    explicit ReverseIterator(It it) : current(it) {}
    ReverseIterator& operator++()
    {
        --current;
        return *this;
    }

    It current;
};

template <class T> inline void destroyRange(ReverseIterator<T*> first, ReverseIterator<T*> last)
{
    for (; first.current != last.current; ++first) {
        T* p = first.current - 1;
        p->~T();
    }
}

template <class T> class GameVectorBase : private GameAllocator<T> {
public:
    ~GameVectorBase()
    {
        if (start != 0)
            this->deallocate(start, endOfStorage - start);
    }

    T* start;
    T* finish;
    T* endOfStorage;
};

template <class T> class GameVector : public GameVectorBase<T> {
public:
    ~GameVector()
    {
        destroyRange(ReverseIterator<T*>(this->finish), ReverseIterator<T*>(this->start));
    }
};

struct RoadBlockInfo {
    ~RoadBlockInfo() {}
    int values[11];
};

class SpawnPoint {
public:
    virtual void slot0();
    virtual ~SpawnPoint();

private:
    char unknown4[28];
};

class SpawnZone : public SpawnPoint {
public:
    virtual void slot1();
    virtual ~SpawnZone();

private:
    char unknown32[44];
    GameVectorBase<int> metatypes;                                  // +76
    stlp_priv::_String_base<char, std::allocator<char> > name;      // +88
    GameVector<RoadBlockInfo> roadBlocks;                           // +112
    GameVectorBase<int> points;                                     // +124
};

SpawnZone::~SpawnZone() {}
