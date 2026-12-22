// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: three GameAllocator vectors of 12-byte elements
// (+0, +12, +24) followed by the bounding box (+36 minimum, +48 maximum).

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

class CollisionMesh {
public:
    CollisionMesh();
    ~CollisionMesh();

private:
    GameVector<glitch::core::vector3d<float> > vertices;  // +0
    GameVector<glitch::core::vector3d<float> > normals;   // +12
    GameVector<glitch::core::vector3d<float> > triangles; // +24
    float minX, minY, minZ; // +36
    float maxX, maxY, maxZ; // +48
};

CollisionMesh::CollisionMesh()
{
    minX = 3.40282347e+38f;
    minY = 3.40282347e+38f;
    minZ = 3.40282347e+38f;
    maxX = -3.40282347e+38f;
    maxY = -3.40282347e+38f;
    maxZ = -3.40282347e+38f;
}

CollisionMesh::~CollisionMesh() {}
