// Reconstructed from Miami retail assembly.
// The default constructor registers the point in gSpawnPoints through an
// STLport-compatible push_back (the overflow path is emitted elsewhere).

namespace std {
struct __true_type {};

template <class T, class A> class vector {
public:
    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            _M_insert_overflow(finish, value, __true_type(), 1, true);
        }
    }
    void _M_insert_overflow(T* position, const T& value, const __true_type& trivial,
                            unsigned int count, bool atEnd);

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
} // namespace std

template <class T> class GameAllocator {};

class SpawnPoint;

extern std::vector<SpawnPoint*, GameAllocator<SpawnPoint*> > gSpawnPoints;

class SpawnPoint {
public:
    SpawnPoint();
    virtual void slot0();

private:
    int unknown4;
    int unknown8;
    int unknown12;
    int unknown16;
    int unknown20;
    int unknown24;
    float scale; // +28
};

SpawnPoint::SpawnPoint()
    : unknown4(0), unknown8(0), unknown12(0), unknown16(0), unknown20(0), unknown24(0),
      scale(1.0f)
{
    gSpawnPoints.push_back(this);
}
