// CharacterAnimator::CharacterAnimator(), Miami reconstruction from retail assembly.
// The animator embeds a Data::AnimationSet at offset 0 (its vtable is installed first) and five
// consecutive 32-byte animation layers starting at 0x2d8; the third layer starts with animation -2.
// GCC 4.4 emits identical complete (C1) and base (C2) constructor bodies.
// Partial ABI views only.

namespace Data {
class AnimationSet {
public:
    virtual ~AnimationSet();
    unsigned char unknown4[0x2bc - 4];
};
}

struct AnimationLayer {
    AnimationLayer()
        : active(false), looping(false), queued(false), time(0), animation(-1), priority(125), speed(1.0f),
          nextAnimation(-1), blend(-1), flags(0) {}
    bool active;
    bool looping;
    bool queued;
    int time;
    int animation;
    int priority;
    float speed;
    int nextAnimation;
    int blend;
    int flags;
};

class CharacterAnimator {
public:
    CharacterAnimator();

    Data::AnimationSet animationSet;           // 0x000
    int unknown2bc;                            // 0x2bc
    int unknown2c0;                            // 0x2c0
    int unknown2c4;                            // 0x2c4
    unsigned char unknown2c8[8];
    int unknown2d0;                            // 0x2d0
    int unknown2d4;                            // 0x2d4
    AnimationLayer layer0;                     // 0x2d8
    AnimationLayer layer1;                     // 0x2f8
    AnimationLayer layer2;                     // 0x318
    AnimationLayer layer3;                     // 0x338
    AnimationLayer layer4;                     // 0x358
    int unknown378;                            // 0x378
    bool unknown37c;                           // 0x37c
    bool unknown37d;                           // 0x37d
    float blendSpeed;                          // 0x380
    bool enabled;                              // 0x384
    int priority;                              // 0x388
    float unknown38c;                          // 0x38c
    float unknown390;                          // 0x390
    float unknown394;                          // 0x394
    float unknown398;                          // 0x398
    float unknown39c;                          // 0x39c
    float unknown3a0;                          // 0x3a0
};

CharacterAnimator::CharacterAnimator()
    : unknown2bc(0), unknown2c0(0), unknown2c4(0), unknown2d0(0), unknown2d4(0), unknown378(0),
      unknown37c(false), unknown37d(false), blendSpeed(1.0f), enabled(true), priority(125),
      unknown38c(0.0f), unknown390(0.0f), unknown394(0.0f), unknown398(0.0f), unknown39c(0.0f), unknown3a0(0.0f)
{
    layer2.animation = -2;
}
