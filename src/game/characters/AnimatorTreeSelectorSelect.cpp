// Reconstructed from Miami retail assembly (no WCH counterpart).
// AnimatorTreeSelector::selectTree switches to tree (base + sub) and
// rebinds the animator, blender, and snapshot slots from that tree's node
// table. When keepState is set, each new node copies the clip, frame,
// scale, weight, and filter state of the node that held its slot before.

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
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual int getClip();                      // +56
    virtual void unknownSlot15();
    virtual void setLoop(int loop);             // +64
    virtual int getLoop();                      // +68
    virtual void setScale(int scale);           // +72
    virtual int getScale();                     // +76

    int frame;                                  // +4
};

class CustomSceneNodeAnimatorFilter {
public:
    void setFilter(int start, int end, bool enabled);
};

class CustomSceneNodeAnimatorSnapShot {
public:
    void GetBufferFrom(CustomSceneNodeAnimatorSnapShot* other);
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
    unsigned char unknown59[92 - 89];
    int filterStart;                            // +92
    int filterEnd;                              // +96
    bool filterEnabled;                         // +100
};

class Blender {
public:
    unsigned char unknown00[52];
    float* weights;                             // +52
    unsigned char unknown38[112 - 56];
    CustomSceneNodeAnimatorFilter filter;       // +112
    unsigned char unknown71[116 - 113];
    int filterStart;                            // +116
    int filterEnd;                              // +120
    bool filterEnabled;                         // +124
};

struct TreeNode {
    int id;
    void* node;
};

class AnimatorTreeSelector {
public:
    void selectTree(bool sub, bool keepState);
    void resetAnimators();
    void resetBlenders();

private:
    unsigned char unknown00[4];
    TreeNode* trees[6];                         // +4
    int current;                                // +28
    Animator* animators[5];                     // +32
    Blender* blenders[4];                       // +52
    Blender* mixer;                             // +68
    CustomSceneNodeAnimatorSnapShot* snapshot;  // +72
    unsigned char unknown76[84 - 76];
    int baseTree;                               // +84
};

void AnimatorTreeSelector::selectTree(bool sub, bool keepState)
{
    int tree = baseTree;
    if (sub)
        tree++;
    if (current == tree)
        return;

    Animator* oldAnimators[5];
    Blender* oldBlenders[4];
    for (int i = 0; i < 5; i++)
        oldAnimators[i] = animators[i];
    oldBlenders[0] = blenders[0];
    oldBlenders[1] = blenders[1];
    oldBlenders[2] = blenders[2];
    oldBlenders[3] = blenders[3];
    Blender* oldMixer = mixer;
    CustomSceneNodeAnimatorSnapShot* oldSnapshot = snapshot;

    current = tree;
    resetAnimators();
    resetBlenders();
    mixer = 0;
    snapshot = 0;

    if (current == 0) {
        TreeNode* nodes = trees[0];
        animators[0] = (Animator*)nodes[0].node;
    } else if (current == 1) {
        TreeNode* nodes = trees[1];
        mixer = (Blender*)nodes[0].node;
        animators[0] = (Animator*)nodes[1].node;
        snapshot = (CustomSceneNodeAnimatorSnapShot*)nodes[2].node;
    } else if (current == 2) {
        TreeNode* nodes = trees[2];
        blenders[0] = (Blender*)nodes[0].node;
        animators[0] = (Animator*)nodes[1].node;
        animators[1] = (Animator*)nodes[2].node;
    } else if (current == 3) {
        TreeNode* nodes = trees[3];
        mixer = (Blender*)nodes[0].node;
        blenders[0] = (Blender*)nodes[1].node;
        animators[0] = (Animator*)nodes[2].node;
        animators[1] = (Animator*)nodes[3].node;
        snapshot = (CustomSceneNodeAnimatorSnapShot*)nodes[4].node;
    } else if (current == 4) {
        TreeNode* nodes = trees[4];
        blenders[0] = (Blender*)nodes[0].node;
        animators[0] = (Animator*)nodes[1].node;
        blenders[1] = (Blender*)nodes[2].node;
        animators[1] = (Animator*)nodes[6].node;
        blenders[2] = (Blender*)nodes[3].node;
        animators[2] = (Animator*)nodes[4].node;
        animators[3] = (Animator*)nodes[5].node;
    } else if (current == 5) {
        TreeNode* nodes = trees[5];
        mixer = (Blender*)nodes[0].node;
        blenders[0] = (Blender*)nodes[1].node;
        animators[0] = (Animator*)nodes[2].node;
        blenders[1] = (Blender*)nodes[3].node;
        animators[1] = (Animator*)nodes[7].node;
        blenders[2] = (Blender*)nodes[4].node;
        animators[2] = (Animator*)nodes[5].node;
        animators[3] = (Animator*)nodes[6].node;
        snapshot = (CustomSceneNodeAnimatorSnapShot*)nodes[8].node;
    }

    if (!keepState)
        return;

    for (int i = 0; i < 5; i++) {
        Animator* old = oldAnimators[i];
        if (old && animators[i]) {
            animators[i]->getControl()->setClip(old->getControl()->getClip());
            animators[i]->getControl()->setFrame(old->getControl()->frame);
            animators[i]->getControl()->setLoop(old->getControl()->getLoop());
            animators[i]->getControl()->setScale(old->getControl()->getScale());
            animators[i]->filter.setFilter(old->filterStart, old->filterEnd, old->filterEnabled);
        }
    }
    for (int i = 0; i < 4; i++) {
        Blender* old = oldBlenders[i];
        if (old && blenders[i]) {
            blenders[i]->weights[0] = old->weights[0];
            blenders[i]->weights[1] = old->weights[1];
            blenders[i]->filter.setFilter(old->filterStart, old->filterEnd, old->filterEnabled);
        }
    }
    if (oldMixer && mixer) {
        mixer->weights[0] = oldMixer->weights[0];
        mixer->weights[1] = oldMixer->weights[1];
    }
    if (oldSnapshot && snapshot)
        snapshot->GetBufferFrom(oldSnapshot);
}
