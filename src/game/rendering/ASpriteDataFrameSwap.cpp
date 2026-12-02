// Adapted from WCH 69988911f45f44aa0abe5305ed57be7161e1d984, ASpriteData.cpp/core/ASpriteData.h.
// MIT notice retained in WCH-LICENSE.txt. Isolated partial views; see match evidence.
struct SpriteBounds { int left, right, top, bottom; };
class ASpriteData {
public:
    struct Frame {
        short moduleCount, unknown2;
        SpriteBounds bounds;
        short firstModule, unknown22;
        unsigned int nameOffset;
        void Swap();
    };
};

template<class T> inline void swapOnBigEndian(T& value)
{
    int endian = 1;
    if (*reinterpret_cast<char*>(&endian) == 0) {
        char* first = reinterpret_cast<char*>(&value);
        char* last = first + sizeof(T) - 1;
        while (first < last) {
            *first = *first ^ *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

void ASpriteData::Frame::Swap()
{
    swapOnBigEndian(moduleCount);
    swapOnBigEndian(unknown2);
    swapOnBigEndian(bounds.left);
    swapOnBigEndian(bounds.right);
    swapOnBigEndian(bounds.top);
    swapOnBigEndian(bounds.bottom);
    swapOnBigEndian(firstModule);
    swapOnBigEndian(unknown22);
    swapOnBigEndian(nameOffset);
}
