// Reconstructed from Miami retail assembly. Recursive bisection over a sorted
// float table: narrows [lo, hi] to the pair of entries bracketing value
// (or a single index on an exact hit / out-of-range value). GCC turns the
// tail calls into the retail loop.

template <class T>
class GameAllocator {
};

namespace std {
template <class T, class Allocator>
class vector {
public:
    const T& operator[](unsigned int index) const { return start[index]; }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}  // namespace std

void find_range(const std::vector<float, GameAllocator<float> >& table, const float& value,
                unsigned int lo, unsigned int hi, unsigned int& outLo, unsigned int& outHi)
{
    outLo = lo;
    outHi = hi;
    if (lo >= hi)
        return;
    float low = table[lo];
    float high = table[hi];
    if (hi - lo == 1 && value > low && high > value)
        return;
    if (low >= value) {
        outHi = outLo;
        return;
    }
    if (high <= value) {
        outLo = outHi;
        return;
    }
    unsigned int mid = (lo + hi) / 2;
    float middle = table[mid];
    if (middle > value && low < value)
        find_range(table, value, lo, mid, outLo, outHi);
    else if (middle < value && high > value)
        find_range(table, value, mid, hi, outLo, outHi);
    else if (value == middle) {
        outHi = mid;
        outLo = mid;
    }
}
