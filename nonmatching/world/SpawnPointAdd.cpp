// Reconstructed from Miami retail assembly.
// Registers a spawn point in SpawnPoint::s_spawnPoints, first reserving room
// for 2000 entries (STLport-compatible reserve/push_back; the overflow path
// is emitted elsewhere).

extern "C" void* memcpy(void* destination, const void* source, unsigned int size);
void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int hint);

namespace std {
struct __true_type {};

inline void* __ucopy_trivial(const void* first, const void* last, void* result)
{
    return (last == first)
        ? result
        : ((char*)memcpy(result, first, ((const char*)last - (const char*)first))) +
            ((const char*)last - (const char*)first);
}

template <class T, class A> class vector {
public:
    unsigned int size() const { return finish - start; }
    unsigned int capacity() const { return endOfStorage - start; }

    void reserve(unsigned int count)
    {
        if (capacity() < count) {
            const unsigned int oldSize = size();
            T* storage;
            if (start) {
                storage = _M_allocate_and_copy(count, start, finish);
                _M_clear();
            } else {
                storage = allocate(count);
            }
            _M_set(storage, storage + oldSize, storage + count);
        }
    }

    static T* allocate(unsigned int count)
    {
        return static_cast<T*>(CustomAlloc(count * sizeof(T)));
    }
    T* _M_allocate_and_copy(unsigned int count, T* first, T* last)
    {
        T* result = allocate(count);
        __ucopy_trivial(first, last, result);
        return result;
    }
    void _M_clear() { CustomFree(start, 0); }
    void _M_set(T* newStart, T* newFinish, T* newEndOfStorage)
    {
        start = newStart;
        finish = newFinish;
        endOfStorage = newEndOfStorage;
    }

    void push_back(const T& value)
    {
        if (endOfStorage != finish) {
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

class SpawnPoint {
public:
    static void add(SpawnPoint* point);
    static std::vector<SpawnPoint*, GameAllocator<SpawnPoint*> > s_spawnPoints;
};

void SpawnPoint::add(SpawnPoint* point)
{
    if (s_spawnPoints.capacity() < 2000)
        s_spawnPoints.reserve(2000);
    s_spawnPoints.push_back(point);
}
