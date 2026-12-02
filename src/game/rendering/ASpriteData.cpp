// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASpriteData.cpp and src/game/core/ASpriteData.h.
// License retained in WCH-LICENSE.txt.
// Field meanings follow the reference provisionally. Constructor stores
// establish the seven zero-initialized words at offsets28 through52.
class ASpriteData {
    int imageCount, moduleCount, rectangleCount, frameCount;
    int frameModuleCount, animationCount, animationFrameCount;
    unsigned int images;
    unsigned int modules;
    unsigned int rectangles;
    unsigned int frames;
    unsigned int frameModules;
    unsigned int animations;
    unsigned int animationFrames;
public:
    ASpriteData();
};

ASpriteData::ASpriteData()
    : images(0), modules(0), rectangles(0), frames(0),
      frameModules(0), animations(0), animationFrames(0)
{
}
