// Vehicle::addPassenger(Character*), Miami reconstruction from retail assembly.
// Appends to the vehicle's passenger list, an STLport vector<Character*> whose push_back and
// growth path are inlined. The vector is modelled here as a minimal layout view with the
// STLport growth logic written out. Its allocator members are the out-of-line STLport
// instantiations already present in retail.

extern "C" void* memmove(void* destination, const void* source, unsigned int size);

class Character;

namespace std {
template<class T> class allocator {
public:
    T* allocate(unsigned int count, unsigned int& allocated);
    void deallocate(T* pointer, unsigned int count);
};
}

template<class T> inline const T& maxOf(const T& a, const T& b)
{
    return a < b ? b : a;
}

inline void* copyTrivial(const void* first, const void* last, void* result)
{
    unsigned int n = static_cast<const char*>(last) - static_cast<const char*>(first);
    return n ? static_cast<void*>(static_cast<char*>(memmove(result, first, n)) + n) : result;
}

namespace {
struct PassengerVector {
    unsigned int size() const { return finish - start; }

    void push_back(Character* const& value)
    {
        if (finish != endOfStorage) {
            *finish = value;
            ++finish;
        } else {
            insertOverflow(finish, value, 1);
        }
    }

    void insertOverflow(Character** position, Character* const& value, unsigned int fillLength);

    Character** start;
    Character** finish;
    Character** endOfStorage;
};

} // namespace

// Out of class (not implicitly inline), as in STLport's vector.c; internal linkage lets GCC
// inline its single call.
void PassengerVector::insertOverflow(Character** position, Character* const& value, unsigned int fillLength)
{
        const unsigned int oldSize = size();
        unsigned int length = oldSize + maxOf(oldSize, fillLength);
        std::allocator<Character*>& allocator =
            *reinterpret_cast<std::allocator<Character*>*>(&endOfStorage);
        Character** newStart = allocator.allocate(length, length);
        Character** newFinish = static_cast<Character**>(copyTrivial(start, position, newStart));
        for (unsigned int i = fillLength; i > 0; --i)
            *newFinish++ = value;
        allocator.deallocate(start, endOfStorage - start);
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
}

class Vehicle {
public:
    void addPassenger(Character* passenger);

private:
    unsigned char unobserved0[1040];
    PassengerVector passengers; // 1040
};

void Vehicle::addPassenger(Character* passenger)
{
    passengers.push_back(passenger);
}
