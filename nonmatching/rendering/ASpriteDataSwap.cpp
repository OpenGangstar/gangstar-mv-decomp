// Adapted from WCH 69988911f45f44aa0abe5305ed57be7161e1d984, ASpriteData.cpp/core/ASpriteData.h.
// MIT notice retained in WCH-LICENSE.txt. Isolated partial views; see match evidence.
struct SpriteBounds { int left, right, top, bottom; };
class ASpriteData {
public:
    struct __rect { int left, right, top, bottom; };
    struct Frame {
        short moduleCount, unknown2;
        SpriteBounds bounds;
        short firstModule, unknown22;
        unsigned int nameOffset;
        void Swap();
    };
    struct Anim { short count, firstFrame; unsigned int unknown4, nameOffset; void Swap(); };
    struct Image { unsigned int unknown0, unknown4, unknown8, unknown12, unknown16; void Swap(); };
    struct Module { unsigned char kind, unknown1; short unknown2, unknown4, width, height; void Swap(); };
    struct FModule { unsigned short module; short x, y; unsigned char unknown6, flags; void Swap(); };
    // Only the observed swapped prefix; traversal below uses the actual nine-byte stride.
    struct AFrame { unsigned short unknown0, unknown2, unknown4, unknown6; void Swap(); };
    void Swap();
private:
    int imageCount, moduleCount, rectangleCount, frameCount;
    int frameModuleCount, animationCount, animationFrameCount;
    unsigned int images, modules, rectangles, frames, frameModules, animations, animationFrames;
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

void ASpriteData::Swap()
{
    if (__builtin_expect(imageCount > 65534, 0)) {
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
        for (int i = 0; i < imageCount; ++i)
            reinterpret_cast<Image*>(reinterpret_cast<char*>(this) + images)[i].Swap();
        for (int i = 0; i < moduleCount; ++i)
            reinterpret_cast<Module*>(reinterpret_cast<char*>(this) + modules)[i].Swap();
        for (int i = 0; i < rectangleCount; ++i) {
            __rect& rectangle = reinterpret_cast<__rect*>(reinterpret_cast<char*>(this) + rectangles)[i];
            swapOnBigEndian(rectangle.left);
            swapOnBigEndian(rectangle.right);
            swapOnBigEndian(rectangle.top);
            swapOnBigEndian(rectangle.bottom);
        }
        for (int i = 0; i < frameCount; ++i)
            reinterpret_cast<Frame*>(reinterpret_cast<char*>(this) + frames)[i].Swap();
        for (int i = 0; i < frameModuleCount; ++i)
            reinterpret_cast<FModule*>(reinterpret_cast<char*>(this) + frameModules)[i].Swap();
        for (int i = 0; i < animationCount; ++i)
            reinterpret_cast<Anim*>(reinterpret_cast<char*>(this) + animations)[i].Swap();
        for (int i = 0; i < animationFrameCount; ++i)
            reinterpret_cast<AFrame*>(reinterpret_cast<char*>(this) + animationFrames + i * 9)->Swap();
    }
}
