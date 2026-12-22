// Reconstructed from Miami retail assembly.
// CustomSceneNodeAnimatorSet::computeAnimationValues: without filter
// entries (+0x60), defer to glitch's CSceneNodeAnimatorSet. Otherwise
// advance time and, for every unfiltered and bound target of the filter's
// set (CustomSceneNodeAnimatorFilter::s_filter[set]), copy the binding's
// channel default into the target (getTargetSize bytes). For collada
// binding type 2 it then samples the value through an SAnimationAccessor;
// with a database resource that has entries, all targets share the first
// cache slot. The class model follows AnimatorSetApplyValues.cpp
// (nonmatching); vtable slot and field names are inferred from use.

void* memcpy(void* destination, const void* source, unsigned int size);

namespace glitch { namespace collada {
namespace animation_track { class CApplicatorInfo; }

struct SAnimationContext {
    unsigned char unknown0[13];
    bool hasEntries;     // +13
    unsigned char unknownE[2];
};

struct SAnimationAccessor {
    SAnimationAccessor(void* trackData, void* animationData, SAnimationContext* animationContext)
        : track(trackData), data(animationData), context(animationContext) {}

    void* track;
    void* data;
    SAnimationContext* context;

    void getValue(int frame, void* out, int& cache, bool looping) const;
};

struct SAnimationBinding {
    int type;            // +0
    void* channel;       // +4
    void* track;         // +8
};

struct SResourceCounts {
    unsigned char unknown0[0x14];
    int entryCount;      // +0x14
};

struct SResourceInfo {
    unsigned char unknown0[0x20];
    SResourceCounts* counts;   // +0x20
};

struct SResourceHeader {
    unsigned char unknown0[0x24];
    SResourceInfo* info;       // +0x24
};

struct CAnimationDatabase {
    SResourceHeader* header;   // +0
};

class CAnimationChannelApplier {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void apply(void* channel, void* target,
                       animation_track::CApplicatorInfo* applicator);   // slot 28
};

class CAnimationSet {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8();
    virtual CAnimationChannelApplier* getApplier(unsigned int index);   // slot 9

    CAnimationDatabase* getDatabase(int index);
    SAnimationBinding* getBinding(int index) const;
};

struct STimeline {
    unsigned int unknown0;
    int currentFrame;    // +4
};

class ISceneNodeAnimator {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16();
    virtual STimeline* getTimeline();                 // slot 17
    virtual void slot18(); virtual void slot19(); virtual void slot20(); virtual void slot21();
    virtual void slot22(); virtual void slot23(); virtual void slot24(); virtual void slot25();
    virtual void slot26(); virtual void slot27();
    virtual unsigned int getTargetCount();            // slot 28
    virtual unsigned int getTargetSize(int index);    // slot 29

    void updateTime(unsigned int time);

    unsigned char unknown4[0xc - 4];
    int loopMode;               // +0xc
    unsigned char unknown10[0x14 - 0x10];
    unsigned int duration;      // +0x14
    int pendingTargets;         // +0x18
    unsigned char unknown1c[0x24 - 0x1c];
    CAnimationSet* animationSet;   // +0x24
    void** targets;                // +0x28
    unsigned char unknown2c[0x34 - 0x2c];
    animation_track::CApplicatorInfo** applicators;   // +0x34
    unsigned char unknown38[0x40 - 0x38];
    int* caches;                   // +0x40
    unsigned char unknown44[0x4c - 0x44];
    int bindingOffset;             // +0x4c
    int databaseIndex;             // +0x50
};

class CSceneNodeAnimatorSet : public ISceneNodeAnimator {
public:
    void computeAnimationValues(unsigned int time);
    void* getAnimationData(int frame);
};
} }

namespace std {
template <class T>
class vector {
public:
    unsigned int size() const { return finish - start; }
    T* start;
    T* finish;
    T* endOfStorage;
};
}

class CustomSceneNodeAnimatorFilter {
public:
    static std::vector<int> s_filter[2];

    bool isFiltered(int index) const;

    unsigned char unknown0[4];
    int set;     // +4, index into s_filter
    int count;   // +8
};

class CustomSceneNodeAnimatorSet : public glitch::collada::CSceneNodeAnimatorSet {
public:
    void computeAnimationValues(unsigned int time);

    unsigned char unknown54[0x58 - 0x54];
    CustomSceneNodeAnimatorFilter filter;   // +0x58 (count at +0x60)
};

void CustomSceneNodeAnimatorSet::computeAnimationValues(unsigned int time)
{
    if (filter.count <= 0) {
        glitch::collada::CSceneNodeAnimatorSet::computeAnimationValues(time);
    } else {
        updateTime(time);
        glitch::collada::STimeline* timeline = getTimeline();
        int frame;
        if (timeline)
            frame = timeline->currentFrame;
        else
            frame = time % duration;
        const bool looping = loopMode != 1;

        glitch::collada::SAnimationContext context;
        const bool hasEntries =
            animationSet->getDatabase(databaseIndex)->header->info->counts->entryCount != 0;
        context.hasEntries = hasEntries;

        for (int i = 0; (unsigned int)i < CustomSceneNodeAnimatorFilter::s_filter[filter.set].size(); ++i) {
            if (!filter.isFiltered(i)) {
                void* target = targets[i];
                if (target) {
                    glitch::collada::SAnimationBinding* binding =
                        animationSet->getBinding(i + bindingOffset);
                    void* channel = binding->channel;
                    if (channel)
                        memcpy(target, channel, getTargetSize(i));
                    if (binding->type == 2) {
                        void* track = binding->track;
                        const glitch::collada::SAnimationAccessor accessor(
                            track, getAnimationData(frame), &context);
                        accessor.getValue(frame, target, hasEntries ? caches[0] : caches[i],
                                          looping);
                    }
                }
            }
        }
    }
}
