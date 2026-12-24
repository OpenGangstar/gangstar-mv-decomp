// ASpriteData.cpp: one source for the retail translation unit ASpriteData.cpp
// (STT_FILE #15924), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the
// former per-function units (ASpriteData.cpp constructors, ASpriteDataRecordSwaps.cpp,
// ASpriteDataImageSwap.cpp, ASpriteDataFrameSwap.cpp, ASpriteDataSwap.cpp and
// ASpriteData::Debug from ASpriteStubs.cpp). Functions appear in retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASpriteData.cpp:22-36,190-226 and src/game/core/ASpriteData.h.
// See src/game/world/WCH-LICENSE.txt. Field meanings follow the reference provisionally.
//
// Miami differences, from retail assembly: the records are packed (Image 20, Module 10,
// rectangle 16, Frame 28, FModule 8, Anim 12 and AFrame 9 bytes), so the per-record loops
// step by those strides. Every record but AFrame has that size naturally; AFrame's
// member swaps take references to its 16-bit fields, so it is declared unpacked and the
// loop steps by its 9-byte retail stride. Retail places Swap's early-return epilogue
// straight after the entry test, which this compiler reproduces only when the
// little-endian/no-op path is the expected one; record arrays are formed as
// (this + section) + index * size.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

class ASpriteData {
public:
    ASpriteData();
    void Debug();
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
    };
    struct Anim {
        short count, firstFrame;
        unsigned int unknown4, nameOffset;
        void Swap();
    };
    struct Image {
        unsigned int unknown0, unknown4, unknown8, unknown12, unknown16;
        void Swap();
    };
    struct Module {
        unsigned char kind, unknown1;
        short unknown2, unknown4, width, height;
        void Swap();
    };
    struct FModule {
        unsigned short module;
        short x, y;
        unsigned char unknown6, flags;
        void Swap();
    };
    struct AFrame {
        enum { STRIDE = 9 };
        unsigned short unknown0, unknown2, unknown4, unknown6;
        unsigned char flags;
        void Swap();
    };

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

typedef char FrameSize[sizeof(ASpriteData::Frame) == 28 ? 1 : -1];
typedef char AnimSize[sizeof(ASpriteData::Anim) == 12 ? 1 : -1];
typedef char ImageSize[sizeof(ASpriteData::Image) == 20 ? 1 : -1];
typedef char ModuleSize[sizeof(ASpriteData::Module) == 10 ? 1 : -1];
typedef char FModuleSize[sizeof(ASpriteData::FModule) == 8 ? 1 : -1];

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

// The constructor zero-initializes the seven section offsets (+28 to +52).
ASpriteData::ASpriteData()
    : images(0), modules(0), rectangles(0), frames(0),
      frameModules(0), animations(0), animationFrames(0)
{
}

void ASpriteData::Debug() {}

void ASpriteData::FModule::Swap()
{
    swapOnBigEndian(module);
    swapOnBigEndian(x);
    swapOnBigEndian(y);
}

void ASpriteData::AFrame::Swap()
{
    swapOnBigEndian(unknown0);
    swapOnBigEndian(unknown2);
    swapOnBigEndian(unknown4);
    swapOnBigEndian(unknown6);
}

void ASpriteData::Module::Swap()
{
    if (kind == 0) {
        swapOnBigEndian(unknown2);
        swapOnBigEndian(unknown4);
    } else {
        swapOnBigEndian(*reinterpret_cast<int*>(&unknown1));
    }
    swapOnBigEndian(width);
    swapOnBigEndian(height);
}

void ASpriteData::Image::Swap()
{
    swapOnBigEndian(unknown0);
    swapOnBigEndian(unknown4);
    swapOnBigEndian(unknown8);
    swapOnBigEndian(unknown12);
}

void ASpriteData::Anim::Swap()
{
    swapOnBigEndian(count);
    swapOnBigEndian(firstFrame);
    swapOnBigEndian(unknown4);
    swapOnBigEndian(nameOffset);
}

void ASpriteData::Frame::Swap()
{
    swapOnBigEndian(moduleCount);
    swapOnBigEndian(unknown2);
    swapOnBigEndian(bounds[0]);
    swapOnBigEndian(bounds[1]);
    swapOnBigEndian(bounds[2]);
    swapOnBigEndian(bounds[3]);
    swapOnBigEndian(firstModule);
    swapOnBigEndian(unknown22);
    swapOnBigEndian(nameOffset);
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
        char* records = reinterpret_cast<char*>(this) + animationFrames;
        reinterpret_cast<AFrame*>(records + i * AFrame::STRIDE)->Swap();
    }
}
