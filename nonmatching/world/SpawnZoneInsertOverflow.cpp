// Near match for the local clone of vector<SpawnZone*>::_M_insert_overflow. To
// reproduce, put this in place of insertSpawnZoneOverflow and the push_back
// specialisation in src/game/world/SpawnPoint.cpp. See SpawnZoneInsertOverflow.md.

void* CustomAlloc(unsigned int size);

inline void* copyTrivial(const void* first, const void* last, void* result)
{
    unsigned int bytes = static_cast<const char*>(last) - static_cast<const char*>(first);
    if (__builtin_expect(bytes != 0, 1))
        return static_cast<char*>(memmove(result, first, bytes)) + bytes;
    return result;
}

template <class T> inline const T& maxOf(const T& a, const T& b)
{
    return a < b ? b : a;
}

// STLport's growth path for the spawn-zone vector. Every caller appends one
// element at the end, so GCC specialises it into a local IPA clone, as retail does
// (0x32e859).
namespace std {
template <>
inline void vector<SpawnZone*, GameAllocator<SpawnZone*> >::_M_insert_overflow(
    SpawnZone** position, SpawnZone* const& value, const __true_type&, unsigned int count, bool atEnd)
{
    const unsigned int oldSize = finish - start;
    const unsigned int length = oldSize + maxOf(oldSize, count);
    SpawnZone** newStart = static_cast<SpawnZone**>(CustomAlloc(length * sizeof(SpawnZone*)));
    SpawnZone** newFinish = static_cast<SpawnZone**>(copyTrivial(start, position, newStart));
    for (unsigned int n = count; n > 0; --n, ++newFinish)
        *newFinish = value;
    if (!atEnd)
        newFinish = static_cast<SpawnZone**>(copyTrivial(position, finish, newFinish));
    CustomFree(start, 0);
    start = newStart;
    finish = newFinish;
    endOfStorage = newStart + length;
}
} // namespace std
