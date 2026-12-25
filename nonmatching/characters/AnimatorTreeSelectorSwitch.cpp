// Reconstructed from Miami retail assembly (no WCH counterpart).
// AnimatorTreeSelector::switchAnimation picks the animator tree for a main
// clip plus an optional sub clip (blend-2 and blend-9 clips use the
// four-animator tree, plain sub clips the two-animator tree). It then
// binds the clips and carries the playback frames and blend weights over
// from the previous tree. A positive transition time captures a snapshot
// to blend from.

class ClipControl {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void setFrame(int frame);           // +12
    virtual void setClip(int clip);             // +16
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual int getStartFrame();                // +44
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual int getClip();                      // +56
    virtual void unknownSlot15();
    virtual void setLoop(bool loop);            // +64
    virtual void unknownSlot17();
    virtual void setScale(int scale);           // +72

    int frame;                                  // +4
    unsigned char unknown08[16 - 8];
    int firstFrame;                             // +16
};

class CustomSceneNodeAnimatorFilter {
public:
    void setFilter(int start, int end, bool enabled);
};

class CustomSceneNodeAnimatorSnapShot {
public:
    void CaptureFrame();
};

class Animator {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual ClipControl* getControl();          // +68

    unsigned char unknown04[88 - 4];
    CustomSceneNodeAnimatorFilter filter;       // +88
};

class Blender {
public:
    unsigned char unknown00[52];
    float* weights;                             // +52
    unsigned char unknown38[112 - 56];
    CustomSceneNodeAnimatorFilter filter;       // +112
};

class AnimationManager {
public:
    struct Clip {
        bool loop;                              // +0
        bool playing;                           // +1
        unsigned char unknown02[8 - 2];
        int clip;                               // +8
        unsigned char unknown0c[16 - 12];
        int scale;                              // +16
        int syncGroup;                          // +20
        int animation;                          // +24
    };

    static bool isBlend2Animation(int animation);
    static bool isBlend9Animation(int animation);
    static bool isSynchronizable(int first, int second);
};

class AnimatorTreeSelector {
public:
    void switchAnimation(int filterStart, AnimationManager::Clip* main, int transition,
                         AnimationManager::Clip* sub, int filterEnd);
    void selectTree(bool transition, bool keepState);

private:
    unsigned char unknown00[32];
    Animator* animators[5];                     // +32
    Blender* blenders[4];                       // +52
    Blender* mixer;                             // +68
    CustomSceneNodeAnimatorSnapShot* snapshot;  // +72
    int transitionTime;                         // +76
    int transitionLeft;                         // +80
    int baseTree;                               // +84
};

void AnimatorTreeSelector::switchAnimation(int filterStart, AnimationManager::Clip* main,
                                           int transition, AnimationManager::Clip* sub,
                                           int filterEnd)
{
    baseTree = 0;
    bool blend2 = false;
    if (AnimationManager::isBlend2Animation(main->animation)) {
        blend2 = true;
        sub = main;
        filterEnd = 0;
    }

    int clip2;
    int clip3;
    if (sub) {
        if (AnimationManager::isBlend9Animation(sub->animation) ||
            AnimationManager::isBlend2Animation(sub->animation)) {
            baseTree = 4;
            clip2 = sub->clip;
            clip3 = sub->clip;
        } else if (sub->clip >= 0) {
            baseTree = 2;
        }
    }

    int mainFrame = 0;
    if (animators[0] && main->loop &&
        main->clip == animators[0]->getControl()->getClip())
        mainFrame = animators[0]->getControl()->frame;

    bool hasSub = sub != 0;
    float weight0 = 0.5f;
    float weight1 = 0.5f;
    float weight2 = 0.5f;
    float weight3 = 0.5f;
    int subFrame = 0;
    if (hasSub) {
        const bool playing = animators[1] != 0;
        if (playing && AnimationManager::isSynchronizable(main->syncGroup, sub->syncGroup)) {
            int start = animators[0]->getControl()->getStartFrame();
            int frame = animators[0]->getControl()->frame;
            subFrame = frame + animators[1]->getControl()->getStartFrame() - start;
            if (baseTree == 4) {
                weight0 = blenders[1]->weights[0];
                weight1 = blenders[1]->weights[1];
                weight2 = blenders[2]->weights[0];
                weight3 = blenders[2]->weights[1];
            }
        } else if (playing && sub->clip == animators[1]->getControl()->getClip()) {
            subFrame = animators[1]->getControl()->frame;
            if (baseTree == 4) {
                weight0 = blenders[1]->weights[0];
                weight1 = blenders[1]->weights[1];
                weight2 = blenders[2]->weights[0];
                weight3 = blenders[2]->weights[1];
            }
        }
    }

    selectTree(transition > 0, false);

    if (blenders[0]) {
        if (blend2) {
            blenders[0]->weights[0] = 0.0f;
            blenders[0]->weights[1] = 1.0f;
        } else {
            blenders[0]->weights[0] = 0.5f;
            blenders[0]->weights[1] = 0.5f;
        }
    }

    main->playing = true;
    animators[0]->getControl()->setClip(main->clip);
    animators[0]->getControl()->setLoop(main->loop);
    animators[0]->getControl()->setScale(main->scale);
    if (mainFrame)
        animators[0]->getControl()->setFrame(mainFrame);
    else
        animators[0]->getControl()->setFrame(animators[0]->getControl()->firstFrame);
    animators[0]->filter.setFilter(filterStart, filterEnd, false);

    if (hasSub && sub->clip >= 0) {
        sub->playing = true;
        animators[1]->getControl()->setClip(sub->clip);
        animators[1]->getControl()->setLoop(sub->loop);
        animators[1]->getControl()->setScale(sub->scale);
        if (baseTree == 4) {
            animators[2]->getControl()->setClip(clip2);
            animators[3]->getControl()->setClip(clip3);
        }
        if (subFrame == 0) {
            animators[1]->getControl()->setFrame(animators[1]->getControl()->firstFrame);
        } else {
            animators[1]->getControl()->setFrame(subFrame);
            if (baseTree == 4) {
                animators[2]->getControl()->setFrame(subFrame);
                animators[3]->getControl()->setFrame(subFrame);
                blenders[1]->weights[0] = weight0;
                blenders[1]->weights[1] = weight1;
                blenders[2]->weights[0] = weight2;
                blenders[2]->weights[1] = weight3;
            }
        }
        animators[1]->filter.setFilter(filterStart, filterEnd, true);
        if (blenders[1])
            blenders[1]->filter.setFilter(filterStart, filterEnd, true);
        if (baseTree == 4) {
            animators[2]->filter.setFilter(filterStart, filterEnd, true);
            animators[3]->filter.setFilter(filterStart, filterEnd, true);
            blenders[2]->filter.setFilter(filterStart, filterEnd, true);
        }
    }

    if (transition > 0) {
        snapshot->CaptureFrame();
        transitionTime = transition;
        transitionLeft = transition;
    }
}
