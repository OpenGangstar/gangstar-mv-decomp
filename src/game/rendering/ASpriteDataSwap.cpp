// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASpriteData.cpp:22-36,190-226 and
// src/game/core/ASpriteData.h. See src/game/world/WCH-LICENSE.txt.
//
// Miami differences, from retail assembly: the record views are packed
// (Image 20, Module 10, rectangle 16, Frame 28, FModule 8, Anim 12 and
// AFrame 9 bytes), so the per-record loops step by those strides. Retail
// places the early-return epilogue straight after the entry test, which this
// compiler reproduces only when the little-endian/no-op path is the expected
// one; record arrays are formed as (this + section) + index * size.

class ASpriteData {
public:
    void Swap();

    struct __rect {
        int left, right, top, bottom;
    };
    struct Frame {
        short moduleCount, unknown2;
        int bounds[4];
        short firstModule, unknown22;
        unsigned int nameOffset;
        void Swap();
    } __attribute__((packed));
    struct Anim {
        short count, firstFrame;
        unsigned int unknown4, nameOffset;
        void Swap();
    } __attribute__((packed));
    struct Image {
        unsigned int unknown0, unknown4, unknown8, unknown12, unknown16;
        void Swap();
    } __attribute__((packed));
    struct Module {
        unsigned char kind, unknown1;
        short unknown2, unknown4, width, height;
        void Swap();
    } __attribute__((packed));
    struct FModule {
        unsigned short module;
        short x, y;
        unsigned char unknown6, flags;
        void Swap();
    } __attribute__((packed));
    struct AFrame {
        unsigned short unknown0, unknown2, unknown4;
        unsigned char unknown6[2], flags;
        void Swap();
    } __attribute__((packed));

private:
    int imageCount, moduleCount, rectangleCount, frameCount;
    int frameModuleCount, animationCount, animationFrameCount;
    unsigned int images;
    unsigned int modules;
    unsigned int rectangles;
    unsigned int frames;
    unsigned int frameModules;
    unsigned int animations;
    unsigned int animationFrames;
};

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

void ASpriteData::Swap()
{
    if (__builtin_expect(imageCount <= 65534, 1))
        return;

    swapOnBigEndian(imageCount);
    swapOnBigEndian(moduleCount);
    swapOnBigEndian(rectangleCount);
    swapOnBigEndian(frameCount);
    swapOnBigEndian(frameModuleCount);
    swapOnBigEndian(animationCount);
    swapOnBigEndian(animationFrameCount);
    swapOnBigEndian(images);
    swapOnBigEndian(modules);
    swapOnBigEndian(rectangles);
    swapOnBigEndian(frames);
    swapOnBigEndian(frameModules);
    swapOnBigEndian(animations);
    swapOnBigEndian(animationFrames);
    for (int i = 0; i < imageCount; ++i) {
        Image* records = reinterpret_cast<Image*>(reinterpret_cast<char*>(this) + images);
        records[i].Swap();
    }
    for (int i = 0; i < moduleCount; ++i) {
        Module* records = reinterpret_cast<Module*>(reinterpret_cast<char*>(this) + modules);
        records[i].Swap();
    }
    for (int i = 0; i < rectangleCount; ++i) {
        __rect* records = reinterpret_cast<__rect*>(reinterpret_cast<char*>(this) + rectangles);
        __rect& rectangle = records[i];
        swapOnBigEndian(rectangle.left);
        swapOnBigEndian(rectangle.right);
        swapOnBigEndian(rectangle.top);
        swapOnBigEndian(rectangle.bottom);
    }
    for (int i = 0; i < frameCount; ++i) {
        Frame* records = reinterpret_cast<Frame*>(reinterpret_cast<char*>(this) + frames);
        records[i].Swap();
    }
    for (int i = 0; i < frameModuleCount; ++i) {
        FModule* records = reinterpret_cast<FModule*>(reinterpret_cast<char*>(this) + frameModules);
        records[i].Swap();
    }
    for (int i = 0; i < animationCount; ++i) {
        Anim* records = reinterpret_cast<Anim*>(reinterpret_cast<char*>(this) + animations);
        records[i].Swap();
    }
    for (int i = 0; i < animationFrameCount; ++i) {
        AFrame* records = reinterpret_cast<AFrame*>(reinterpret_cast<char*>(this) + animationFrames);
        records[i].Swap();
    }
}
