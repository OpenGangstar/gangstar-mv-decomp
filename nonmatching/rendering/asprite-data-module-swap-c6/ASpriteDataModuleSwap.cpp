// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/ASpriteData.cpp:22 and :53. See src/game/world/WCH-LICENSE.txt.
// Miami also swaps a packed 32-bit word at +1 for non-image modules.

template<class T> inline void swapOnBigEndian(T& value)
{
    int endian = 1;
    if (*reinterpret_cast<char*>(&endian) == 0) {
        char* first = reinterpret_cast<char*>(&value);
        char* last = first + sizeof(T) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

// Four-byte word with byte alignment, stored at Module+1.
struct ModuleWord {
    unsigned char bytes[4];
};

class ASpriteData {
public:
    struct Module {
        unsigned char kind;     // +0
        unsigned char unknown1; // +1
        short unknown2;         // +2
        short unknown4;         // +4
        short width;            // +6
        short height;           // +8

        void Swap();
    };
};

void ASpriteData::Module::Swap()
{
    switch (kind) {
    case 0:
        swapOnBigEndian(unknown2);
        swapOnBigEndian(unknown4);
        break;
    default:
        swapOnBigEndian(*reinterpret_cast<ModuleWord*>(&unknown1));
        break;
    }
    swapOnBigEndian(width);
    swapOnBigEndian(height);
}
