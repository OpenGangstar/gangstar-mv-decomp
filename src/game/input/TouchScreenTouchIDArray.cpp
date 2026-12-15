// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.cpp (getTouchIDList). MIT notice retained in
// ../world/WCH-LICENSE.txt. Miami adds an array overload bounded by the caller.
// Miami touch points: 8 entries of 56 bytes from +52, active flag first.

namespace std {
template <class RandomAccessIterator>
void sort(RandomAccessIterator first, RandomAccessIterator last);
}

class TouchScreenBase {
public:
    unsigned int getTouchIDList(long* ids, unsigned int capacity) const;

private:
    struct _TouchPointInfo {
        bool active;
        unsigned char unobserved1[55];
    };

    void* vtable;
    unsigned char unobserved4[48];
    _TouchPointInfo points[8];  // +52
};

unsigned int TouchScreenBase::getTouchIDList(long* ids, unsigned int capacity) const
{
    unsigned int count = 0;
    for (int i = 0; i < 8; ++i) {
        if (points[i].active && count < capacity)
            ids[count++] = i;
    }
    std::sort(ids, ids + count);
    return count;
}
