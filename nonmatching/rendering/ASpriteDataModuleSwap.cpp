// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASpriteData.cpp and src/game/core/ASpriteData.h.
// MIT notice retained in WCH-LICENSE.txt.
class ASpriteData {
public:
    struct Module {
        unsigned char kind, unknown1;
        short unknown2, unknown4, width, height;
        void Swap();
    };
};
// Byte spans also express the observed unaligned four-byte variant at +1.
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
void ASpriteData::Module::Swap()
{
    if (kind == 0) {
        swapOnBigEndian(unknown2);
        swapOnBigEndian(unknown4);
    } else {
        typedef char PackedWord[4];
        swapOnBigEndian(*reinterpret_cast<PackedWord*>(reinterpret_cast<char*>(this) + 1));
    }
    swapOnBigEndian(width);
    swapOnBigEndian(height);
}
