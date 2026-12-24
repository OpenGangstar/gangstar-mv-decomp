// Miami Player::addPhotoTarget, reconstructed from the pinned Miami listing
// (no WCH counterpart). The photo target vector (begin/end/capacity at
// +0x7dc/+0x7e0/+0x7e4) grows through CustomAlloc/CustomFree with the
// STLport-style doubling policy and trivial memmove relocation.
typedef unsigned int size_t;
extern "C" void* memmove(void* dest, const void* src, size_t n);
void* CustomAlloc(size_t size);
void CustomFree(void* ptr, int flags);

class LevelObject;

template <class T> inline const T& maxOf(const T& a, const T& b)
{
    return a < b ? b : a;
}


template <class T> struct GameVector {
    T* m_begin;
    T* m_end;
    T* m_capacity;

    static T* copyTrivial(const T* first, const T* last, T* dest)
    {
        const size_t n = reinterpret_cast<const char*>(last) - reinterpret_cast<const char*>(first);
        return n ? reinterpret_cast<T*>(static_cast<char*>(memmove(dest, first, n)) + n) : dest;
    }

    void insertOverflow(T* pos, const T& value, size_t fillLength)
    {
        const size_t oldSize = pos - m_begin;
        const size_t len = oldSize + maxOf(oldSize, fillLength);
        T* newBegin = static_cast<T*>(CustomAlloc(len * sizeof(T)));
        T* newEnd = copyTrivial(m_begin, pos, newBegin);
        *newEnd = value;
        ++newEnd;
        CustomFree(m_begin, 0);
        m_end = newEnd;
        m_begin = newBegin;
        m_capacity = newBegin + len;
    }

    void push_back(const T& value)
    {
        if (m_end != m_capacity) {
            *m_end = value;
            ++m_end;
        } else {
            insertOverflow(m_end, value, 1);
        }
    }
};

class Player {
public:
    void addPhotoTarget(LevelObject* target);

    unsigned char pad0[0x7dc];
    GameVector<LevelObject*> m_photoTargets;
};

void Player::addPhotoTarget(LevelObject* target)
{
    m_photoTargets.push_back(target);
}
