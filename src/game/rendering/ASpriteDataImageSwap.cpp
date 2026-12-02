// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASpriteData.cpp and src/game/core/ASpriteData.h.
// MIT notice retained in WCH-LICENSE.txt.
class ASpriteData {
public:
    struct Image {
        unsigned int unknown0, unknown4, unknown8, unknown12, unknown16;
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
void ASpriteData::Image::Swap()
{
    swapOnBigEndian(unknown0);
    swapOnBigEndian(unknown4);
    swapOnBigEndian(unknown8);
    swapOnBigEndian(unknown12);
}
