// FireSplashAnimCallback and particlesFXCallback: reconstructed from Miami retail assembly.
// BloodSplashAnimCallback: adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/characters/Character.cpp:988. See src/game/world/WCH-LICENSE.txt.

namespace glitch {
namespace scene {

class ITimelineController {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void jumpTo(int time);         // vtable +0x0c
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void setScale(float scale);    // vtable +0x48

    unsigned char unknown04[12];
    int startTime;                         // +0x10
};

class ISceneNodeAnimator {
public:
    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual ITimelineController* getTimelineCtrl(); // vtable +0x44
};

struct SceneAnimatorNode {
    SceneAnimatorNode* next;
    SceneAnimatorNode* previous;
    ISceneNodeAnimator* animator; // +0x08
};

struct SceneAnimatorList {
    SceneAnimatorNode* first;
};

class ISceneNode {
public:
    const SceneAnimatorList& getAnimators() const;
};

}
}

void BloodSplashAnimCallback(glitch::scene::ITimelineController*, void* data)
{
    glitch::scene::ISceneNode* node = static_cast<glitch::scene::ISceneNode*>(data);
    glitch::scene::ITimelineController* timeline = node->getAnimators().first->animator->getTimelineCtrl();
    timeline->jumpTo(timeline->startTime);
    timeline->setScale(0.0f);
}

void FireSplashAnimCallback(glitch::scene::ITimelineController*, void* data)
{
    glitch::scene::ISceneNode* node = static_cast<glitch::scene::ISceneNode*>(data);
    glitch::scene::ITimelineController* timeline = node->getAnimators().first->animator->getTimelineCtrl();
    timeline->jumpTo(timeline->startTime);
    timeline->setScale(0.0f);
}

void particlesFXCallback(glitch::scene::ITimelineController* timeline, void*)
{
    if (timeline) {
        timeline->jumpTo(timeline->startTime);
        timeline->setScale(0.0f);
    }
}
