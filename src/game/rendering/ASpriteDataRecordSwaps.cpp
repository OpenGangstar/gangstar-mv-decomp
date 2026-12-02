// Adapted from the MIT-licensed West Coast Hustle decompilation at
// 69988911f45f44aa0abe5305ed57be7161e1d984, ASpriteData.cpp/ASpriteData.h.
// Copyright (c) 2026 the Gangstar: West Coast Hustle decompilation contributors.
// The notice is retained in WCH-LICENSE.txt beside this file.

class ASpriteData {
public:
    struct FModule {
        unsigned short unknown0;
        short unknown2, unknown4;
        unsigned char unknown6, unknown7;
        void Swap();
    };
    struct Anim {
        short count, firstFrame;
        unsigned int unknown4, unknown8;
        void Swap();
    };
    // Isolated eight-byte field-prefix view. Actual Miami animation-frame
    // records have a nine-byte stride; this method does not traverse records.
    struct AFrame {
        unsigned short unknown0, unknown2, unknown4, unknown6;
        void Swap();
    };
};

typedef char FModuleSize[sizeof(ASpriteData::FModule) == 8 ? 1 : -1];
typedef char AnimSize[sizeof(ASpriteData::Anim) == 12 ? 1 : -1];
typedef char AnimWordOffset[__builtin_offsetof(ASpriteData::Anim, unknown8) == 8 ? 1 : -1];
typedef char AFrameLastField[__builtin_offsetof(ASpriteData::AFrame, unknown6) == 6 ? 1 : -1];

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

void ASpriteData::FModule::Swap()
{
    swapOnBigEndian(unknown0);
    swapOnBigEndian(unknown2);
    swapOnBigEndian(unknown4);
}

void ASpriteData::Anim::Swap()
{
    swapOnBigEndian(count);
    swapOnBigEndian(firstFrame);
    swapOnBigEndian(unknown4);
    swapOnBigEndian(unknown8);
}

void ASpriteData::AFrame::Swap()
{
    swapOnBigEndian(unknown0);
    swapOnBigEndian(unknown2);
    swapOnBigEndian(unknown4);
    swapOnBigEndian(unknown6);
}
