// StoryManager::addEscapeTarget and addProtectTarget (exact bodies), with the closest
// stand-in for the vector growth clone they call. See StoryManagerAddTargets.md.
// Reconstructed from Miami retail assembly; partial views only.

extern "C" void* memmove(void*, const void*, unsigned int);
void CustomFree(void* pointer, int hint);
void* CustomAlloc(unsigned int size);

class LevelObject;

inline void* operator new(unsigned int, void* place)
{
    return place;
}

static inline void* copyTrivial(const void* first, const void* last, void* result)
{
    const unsigned int bytes = static_cast<const char*>(last) - static_cast<const char*>(first);
    return __builtin_expect(bytes != 0, 1) ? static_cast<char*>(memmove(result, first, bytes)) + bytes : result;
}

template<class T> inline const T& maxOf(const T& a, const T& b)
{
    return a < b ? b : a;
}

template<class T> class GameAllocator {
public:
    T* allocate(unsigned int count) { return static_cast<T*>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T* pointer) { CustomFree(pointer, 0); }
};

template<class T> class GameVector {
public:
    GameVector() : start(0), finish(0), endOfStorage(0) {}

    ~GameVector()
    {
        if (start)
            CustomFree(start, 0);
    }

    unsigned int size() const { return finish - start; }

    void clear()
    {
        if (start != finish)
            finish = start;
    }

    void push_back(const T& value)
    {
        if (finish != endOfStorage) {
            new (finish) T(value);
            ++finish;
        } else {
            insertOverflowAtEnd(finish, value);
        }
    }

    // _M_insert_overflow with its last two arguments (one element, at the end) folded in, as
    // in the clone GCC makes for retail.
    __attribute__((noinline)) void insertOverflowAtEnd(T* position, const T& value);

    void erase(T* position)
    {
        T* next = position + 1;
        if (next != finish) {
            const int bytes = reinterpret_cast<char*>(finish) - reinterpret_cast<char*>(next);
            if (bytes != 0)
                memmove(position, next, bytes);
        }
        --finish;
    }

    T* start;
    T* finish;
    T* endOfStorage;
};

// Stands in for the retail IPA clone of STLport's _M_insert_overflow. The clone does not
// treat the copy of the old elements as unlikely, hence the hint in copyTrivial.
template<class T> void GameVector<T>::insertOverflowAtEnd(T* position, const T& value)
{
    const unsigned int oldSize = size();
    const unsigned int length = oldSize + maxOf(oldSize, 1u);
    T* newStart = GameAllocator<T>().allocate(length);
    T* newFinish = static_cast<T*>(copyTrivial(start, position, newStart));
    T* const element = newFinish++;
    new (element) T(value);
    GameAllocator<T>().deallocate(start);
    start = newStart;
    finish = newFinish;
    endOfStorage = newStart + length;
}

struct TargetEntry {
    TargetEntry(LevelObject* object, int value) : object(object), value(value) {}
    TargetEntry(const TargetEntry& other) : object(other.object), value(other.value) {}

    LevelObject* object;
    int value;
};

class StoryManager {
public:
    void addEscapeTarget(LevelObject* object, int value);
    void addProtectTarget(LevelObject* object, int value);

private:
    unsigned char unknown0[24];
    GameVector<TargetEntry> escapeTargets;  // +24
    GameVector<TargetEntry> protectTargets; // +36
};

void StoryManager::addEscapeTarget(LevelObject* object, int value)
{
    escapeTargets.push_back(TargetEntry(object, value));
}

void StoryManager::addProtectTarget(LevelObject* object, int value)
{
    protectTargets.push_back(TargetEntry(object, value));
}
