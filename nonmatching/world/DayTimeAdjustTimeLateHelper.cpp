// Reconstructed from Miami retail assembly; round 33 form 6, see DayTimeAdjustTime.md. The template helper is inferred.

namespace glitch {
namespace scene {
// Clip lengths and playback of an animator.
class ITimelineController {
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
    virtual int getClipLength(int clip);            // +0x28
};

class ISceneNodeAnimator {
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
    virtual int getClipIndex(const char* name);     // +0x38
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual ITimelineController* getTimelineCtrl(); // +0x44
};

// Circular list: the head links to the first node, whose value follows its two links.
struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* previous;
    ISceneNodeAnimator* value;
};

struct AnimatorList {
    AnimatorListNode* begin() const { return head.next; }

    AnimatorListNode head;
};

class ISceneNode {
public:
    const AnimatorList& getAnimators() const;
};
}  // namespace scene
}  // namespace glitch

class GS3DStuff {
public:
    static glitch::scene::ISceneNode* lightNode;
};

struct DayStateInfo {
    const char* name;
    int* start;     // +4
    int* duration;  // +8
};

extern DayStateInfo gDayStateInfos[];

class DayTime {
public:
    void adjustTime();

    static float StartTime;  // hours
};

// Fills in the start and duration of the first count day states: 24 hours are shared out in
// proportion to the lengths of their light animation clips.
template <class T>
inline void spreadStates(glitch::scene::ISceneNodeAnimator* animator,
                         glitch::scene::ITimelineController* controller, T* lengths, int count)
{
    T total = 0;
    for (int i = 0; i < count; ++i) {
        int clip = animator->getClipIndex(gDayStateInfos[i].name);
        lengths[i] = controller->getClipLength(clip);
        total += lengths[i];
    }
    int start = (long long)(DayTime::StartTime * 3600000.0f) % 86400000LL;
    for (int i = 0; i < count; ++i) {
        *gDayStateInfos[i].start = start;
        *gDayStateInfos[i].duration = lengths[i] * 86400000LL / total;
        start += *gDayStateInfos[i].duration;
    }
}

extern template void spreadStates<long long>(glitch::scene::ISceneNodeAnimator*,
                                             glitch::scene::ITimelineController*, long long*, int);

// Spreads the four day states over 24 hours, starting at StartTime.
void DayTime::adjustTime()
{
    glitch::scene::ISceneNodeAnimator* animator = GS3DStuff::lightNode->getAnimators().begin()->value;
    glitch::scene::ITimelineController* controller = animator->getTimelineCtrl();
    long long lengths[4] = {0};
    spreadStates(animator, controller, lengths, 4);
}
