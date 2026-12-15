// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.

namespace glitch {
namespace scene {
// Partial animator controller interface (slot 3 restarts at a time/frame).
class IAnimationController {
public:
    virtual void v0(); virtual void v1(); virtual void v2();
    virtual void setTime(int time);             // 0x0c
};
class ISceneNodeAnimator {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16();
    virtual IAnimationController* getController();  // 0x44
};
struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* prev;
    ISceneNodeAnimator* value;
};
struct AnimatorList {
    AnimatorListNode* first;
};
class ISceneNode {
public:
    const AnimatorList& getAnimators() const;
};
}
}

class Lock {
public:
    void animate();

    void* vtable;
    int unknown4;
    glitch::scene::ISceneNode* node;    // +0x08
};

void Lock::animate()
{
    node->getAnimators().first->value->getController()->setTime(0);
}
