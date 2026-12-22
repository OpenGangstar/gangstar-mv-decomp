// Reconstructed from Miami retail assembly.
// Path clears its waypoint vector, then the members and the Transformation
// base are destroyed. The STLport-style reverse destroy loop over the
// non-trivial vector3d leaves the retail pointer arithmetic.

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

template<class T> class FloatVector : public GameVectorBase<T> {};

class Transformation {
public:
    virtual ~Transformation();

private:
    char unknown4[100];
};

class Path : public Transformation {
public:
    virtual void slot1();
    virtual ~Path();

private:
    GameVector<glitch::core::vector3d<float> > waypoints; // +104
    FloatVector<float> lengths;                           // +116
};

Path::~Path()
{
    if (waypoints.start != waypoints.finish)
        waypoints.finish = waypoints.start;
}
