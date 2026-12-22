// Unit animator-blender-destructors selects only the destructor family.
// computeAnimationValues and applyAnimationValues are credited in
// AnimatorBlenderCompute.cpp and AnimatorBlenderApply.cpp. Here they are
// uncredited extras, defined only so this unit emits the vtable, and with
// it the weak inline destructors and thunks.
// Reconstructed from Miami retail assembly.
// CustomSceneNodeAnimatorBlender: computeAnimationValues and
// applyAnimationValues (the key functions, so this unit also emits the
// vtable, VTT and construction vtables as uncredited extras), plus the
// header-inline destructor (weak D1/D0 and thunks; retail has no D2).
//
// computeAnimationValues: without the blender's own filter (+0x70) or a
// non-empty first layer filter, defer to glitch's CSceneNodeAnimatorBlender.
// Otherwise compute every weighted child animator and normalize the
// weights. Then blend each unfiltered target through the first animator's
// track (getAnimationTrackEx, then slot 4). The first two weights are
// forced to 0/1 or 1/0 for targets the first or second layer filter
// excludes, and restored afterwards. applyAnimationValues is the apply twin
// (track slot 6, which also takes the per-target cache at +0x64).
//
// The glitch class declarations follow the retail vtable and
// construction-vtable slot lists: IAttributeExchangingObject, then
// scene::ISceneNodeAnimator (+ IEventReceiver at +4), then
// collada::ISceneNodeAnimator, then CSceneNodeAnimatorBlender, all over the
// virtual IReferenceCounted (+0x8c).
//
// Flags: -finline-limit=50 is a calibration flag. With the default limit
// GCC inlines the inline D1 into D0; retail D0 calls D1. Source variants
// tried (explicit inline destructor, STLport-style vector destructor) did
// not change this. The flag leaves compute/apply unchanged.

void CustomFree(void* pointer, int flags);

template <typename T>
struct VectorView {
    unsigned int size() const { return finish - start; }
    bool empty() const { return finish == start; }
    T& operator[](int index) const { return start[index]; }
    T* data() const { return start; }

    T* start;
    T* finish;
    T* endOfStorage;
};

template <typename T>
struct GameVector : VectorView<T> {
    ~GameVector()
    {
        if (this->start)
            CustomFree(this->start, 0);
    }
};

namespace std { template <class T, class A> class vector; }

namespace glitch {
struct SEvent;

struct SReferenceCount {
    SReferenceCount() : referenceCount(1) {}
    int referenceCount;
};

class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete() {}
};

class IEventReceiver {
public:
    virtual ~IEventReceiver();
    virtual bool onEvent(const SEvent& event) = 0;
};

namespace memory { enum E_MEMORY_HINT { EMH_DEFAULT }; }
namespace core { template <class T, memory::E_MEMORY_HINT Hint> class SAllocator; }

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes* out, SAttributeReadWriteOptions* options) const;
    virtual void deserializeAttributes(IAttributes* in, SAttributeReadWriteOptions* options);
    virtual ~IAttributeExchangingObject();
};
}

namespace scene {
class ISceneNode;
class ITimelineController;

class ISceneNodeAnimator : public io::IAttributeExchangingObject, public IEventReceiver {
public:
    virtual ~ISceneNodeAnimator();
    virtual void animateNode(ISceneNode* node, unsigned int time) = 0;
    virtual void updateTime(unsigned int time);
    virtual ISceneNodeAnimator* createClone() = 0;
    virtual bool isEventReceiverEnabled() const;
    virtual bool onEvent(const SEvent& event);
    virtual int getType() const;
    virtual void onBind(ISceneNode* node);
    virtual void onUnbind(ISceneNode* node);
    virtual void setAnimationClip(int index);
    virtual void setAnimationClip(const char* name);
    virtual int getAnimationClipIndex(const char* name);
    virtual void setTimelineCtrl(ITimelineController* controller);
    virtual const ITimelineController* getTimelineCtrl() const;
    virtual ITimelineController* getTimelineCtrl();
    virtual int getLength() const;
    virtual void computeAnimationValues(unsigned int time);
    virtual void applyAnimationValues(unsigned int time);
};
}

namespace collada {
struct SChannel;
namespace animation_track { class CApplicatorInfo; }

class IAnimationTrackEx {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void blend(void* applicator, float* weights, int weightCount, void* target);   // slot 4
    virtual void slot5();
    virtual void apply(void* applicator, float* weights, int weightCount, void* target,
                       void* cache);   // slot 6
};

class ISceneNodeAnimator : public scene::ISceneNodeAnimator {
public:
    virtual void serializeAttributes(io::IAttributes* out, io::SAttributeReadWriteOptions* options) const;
    virtual void deserializeAttributes(io::IAttributes* in, io::SAttributeReadWriteOptions* options);
    virtual ~ISceneNodeAnimator();
    virtual void updateTime(unsigned int time);
    virtual scene::ISceneNodeAnimator* createClone();
    virtual void onBind(scene::ISceneNode* node);
    virtual void onUnbind(scene::ISceneNode* node);
    virtual int getLength() const;
    virtual void* getAnimationTrack(int index) = 0;
    virtual IAnimationTrackEx* getAnimationTrackEx(int index) = 0;
    virtual bool hasCompatibleTarget(const SChannel& channel);
    virtual void setCompatibleTarget(const SChannel& channel, void* target);
    virtual void setTarget(const char* name, void* target);
    virtual void setTarget(int index, void* target, const animation_track::CApplicatorInfo* info) = 0;
    virtual const char* getBindURI(int index) = 0;
    virtual int getTargetCount() = 0;
    virtual int getTargetSize(int index) = 0;
    virtual int getTargetsSize() = 0;
    virtual void getAnimationValue(int track, int index, void* value) = 0;
    virtual bool isTrackEnabled(int index);
    virtual void onUnbindAll();
};

class CSceneNodeAnimatorBlender : public ISceneNodeAnimator {
public:
    virtual ~CSceneNodeAnimatorBlender();
    virtual void animateNode(scene::ISceneNode* node, unsigned int time);
    virtual int getLength() const;
    virtual void computeAnimationValues(unsigned int time);
    virtual void applyAnimationValues(unsigned int time);
    virtual void* getAnimationTrack(int index);
    virtual IAnimationTrackEx* getAnimationTrackEx(int index);
    virtual void setTarget(int index, void* target, const animation_track::CApplicatorInfo* info);
    virtual const char* getBindURI(int index);
    virtual int getTargetCount();
    virtual int getTargetSize(int index);
    virtual int getTargetsSize();
    virtual void getAnimationValue(int track, int index, void* value);
    virtual void compile(std::vector<unsigned char, core::SAllocator<unsigned char, memory::EMH_DEFAULT> >* out);

    void normalizeWeights();

    unsigned char unknown8[0x28 - 8];
    VectorView<ISceneNodeAnimator*> animators;   // +0x28
    VectorView<float> weights;                   // +0x34
    unsigned char unknown40[0x4c - 0x40];
    VectorView<void*> applicators;               // +0x4c
    VectorView<void*> targets;                   // +0x58
    VectorView<void*> caches;                    // +0x64
};
}
}

class CustomSceneNodeAnimatorFilter {
public:
    virtual ~CustomSceneNodeAnimatorFilter() {}
    bool isFiltered(int index) const;

    int first;     // +4
    int count;     // +8
    bool enabled;  // +0xc
};

class CustomSceneNodeAnimatorBlender : public glitch::collada::CSceneNodeAnimatorBlender,
                                       public CustomSceneNodeAnimatorFilter {
public:
    virtual void computeAnimationValues(unsigned int time);
    virtual void applyAnimationValues(unsigned int time);

    CustomSceneNodeAnimatorFilter& filter() { return *this; }

    GameVector<CustomSceneNodeAnimatorFilter*> layerFilters;   // +0x80
};

void CustomSceneNodeAnimatorBlender::computeAnimationValues(unsigned int time)
{
    if (filter().count <= 0 && (layerFilters.size() == 0 || layerFilters[0]->count <= 0)) {
        glitch::collada::CSceneNodeAnimatorBlender::computeAnimationValues(time);
        return;
    }

    for (int i = 0; i < animators.size(); ++i) {
        if (weights[i] != 0.0f)
            animators[i]->computeAnimationValues(time);
    }
    normalizeWeights();

    const float firstWeight = weights[0];
    const float secondWeight = weights[1];
    for (int i = 0; i < targets.size(); ++i) {
        if (filter().count > 0 && filter().isFiltered(i))
            continue;
        if (!targets[i])
            continue;
        glitch::collada::IAnimationTrackEx* applier = animators[0]->getAnimationTrackEx(i);
        if (layerFilters[0]->count > 0 && layerFilters[0]->isFiltered(i)) {
            weights[0] = 0.0f;
            weights[1] = 1.0f;
        } else if (layerFilters[1]->count > 0 && layerFilters[1]->isFiltered(i)) {
            weights[0] = 1.0f;
            weights[1] = 0.0f;
        } else {
            weights[0] = firstWeight;
            weights[1] = secondWeight;
        }
        applier->blend(applicators[i], weights.data(), weights.size(), targets[i]);
    }
    weights[0] = firstWeight;
    weights[1] = secondWeight;
}

void CustomSceneNodeAnimatorBlender::applyAnimationValues(unsigned int time)
{
    if (filter().count <= 0 && (layerFilters.size() == 0 || layerFilters[0]->count <= 0)) {
        glitch::collada::CSceneNodeAnimatorBlender::applyAnimationValues(time);
        return;
    }

    for (int i = 0; i < animators.size(); ++i) {
        if (weights[i] != 0.0f)
            animators[i]->computeAnimationValues(time);
    }
    normalizeWeights();

    const float firstWeight = weights[0];
    const float secondWeight = weights[1];
    for (int i = 0; i < targets.size(); ++i) {
        if (filter().count > 0 && filter().isFiltered(i))
            continue;
        if (!targets[i])
            continue;
        glitch::collada::IAnimationTrackEx* applier = animators[0]->getAnimationTrackEx(i);
        if (layerFilters[0]->count > 0 && layerFilters[0]->isFiltered(i)) {
            weights[0] = 0.0f;
            weights[1] = 1.0f;
        } else if (layerFilters[1]->count > 0 && layerFilters[1]->isFiltered(i)) {
            weights[0] = 1.0f;
            weights[1] = 0.0f;
        } else {
            weights[0] = firstWeight;
            weights[1] = secondWeight;
        }
        applier->apply(applicators[i], weights.data(), weights.size(), targets[i], caches[i]);
    }
    weights[0] = firstWeight;
    weights[1] = secondWeight;
}
