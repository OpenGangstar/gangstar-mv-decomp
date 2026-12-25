// CustomSceneNodeAnimator.cpp: one source for the retail translation unit
// CustomSceneNodeAnimator.cpp (STT_FILE #5584), verified in got-tools per-TU mode
// (miami_tu_v1). Reconstructed from Miami retail assembly. It merges the bodies of the
// former per-function units (AnimatorBlenderApply.cpp, AnimatorBlenderCompute.cpp,
// AnimatorBlenderDestructors.cpp, AnimatorFilterDestructor.cpp,
// AnimatorFilterIsFiltered.cpp, AnimatorSetComputeValues.cpp, AnimatorSetDestructors.cpp,
// AnimatorSnapShotConstructor.cpp, AnimatorSnapShotPrepareForCapture.cpp,
// AnimatorSnapShotDestructor.cpp and the CustomSceneNodeAnimator parts of
// AnimatorSetConstructor.cpp, RenderingMiscGlobals.cpp and SceneNodeStubs.cpp) on one
// class view. Functions appear in retail address order.
//
// Class view. The glitch declarations follow the retail vtables of the three animators
// (_ZTV26CustomSceneNodeAnimatorSet, _ZTV31CustomSceneNodeAnimatorSnapShot,
// _ZTV30CustomSceneNodeAnimatorBlender) slot for slot:
// io::IAttributeExchangingObject, then scene::ISceneNodeAnimator (+ IEventReceiver at
// +4), then collada::ISceneNodeAnimator, then CSceneNodeAnimatorSet or
// CSceneNodeAnimatorBlender, all over the virtual IReferenceCounted. The custom classes
// add CustomSceneNodeAnimatorFilter as a second base (+0x58 in Set and SnapShot, +0x70
// in Blender). The animators' key functions are defined here, so this file emits their
// vtables, VTTs and construction vtables (uncredited extras) and with them the
// header-inline destructors and thunks that retail keeps as weak copies.
// IReferenceCounted::onDelete stays out of line, so IReferenceCounted's own weak vtable
// and functions (another TU) are not emitted here.
//
// Field offsets are those of the retail loads and stores; gaps are unobserved padding.
// SnapShot::CaptureFrame is folded in from the legacy-c pool worker.
// The filter storage and its exit-time
// destructor (__tcf_0) are folded in from the rendering pool worker.

void* memcpy(void* destination, const void* source, unsigned int size);
void* CustomAlloc(unsigned int size, const char* source, int line, int category);
void CustomFree(void* pointer, int flags);
void operator delete(void*) throw();

// The source path is a plain literal: retail merged it with another TU's copy, so it
// lies outside this TU's .rodata range.
#define customSceneNodeAnimatorSource \
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CustomSceneNodeAnimator.cpp"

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

template <class T> class GameAllocator;

namespace std {
template <class T, class A>
class vector {
public:
    ~vector();
    unsigned int size() const { return _M_finish - _M_start; }
    T& operator[](unsigned int index) { return _M_start[index]; }
    void resize(unsigned int count, const T& value);   // out of line in retail

private:
    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};
}

extern "C" char* strstr(const char* text, const char* pattern);

// STLport vector storage of the filter tables.
template <class T>
struct FilterList {
    FilterList() : _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    ~FilterList()
    {
        if (_M_start)
            CustomFree(_M_start, 0);
    }

    unsigned int size() const { return _M_finish - _M_start; }
    bool empty() const { return _M_start == _M_finish; }
    void resize(unsigned int count, const T& value)
    {
        reinterpret_cast<std::vector<T, GameAllocator<T> >*>(this)->resize(count, value);
    }
    void clear()
    {
        if (_M_start != _M_finish)
            _M_finish = _M_start;
    }

    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};

namespace glitch {
struct SEvent;

// The reference count lives in a non-polymorphic base so that a complete-object
// constructor stores it before the IReferenceCounted vptr, as retail does.
struct SReferenceCount {
    SReferenceCount() : referenceCount(1) {}
    int referenceCount;
};

class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
    void drop() const;
};

class IEventReceiver {
public:
    virtual ~IEventReceiver();
    virtual bool onEvent(const SEvent& event) = 0;
};

namespace memory { enum E_MEMORY_HINT { EMH_DEFAULT }; }
namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator;

template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X;
    T Y;
    T Z;
};
}

// From the particle headers; the static initializer sets it ahead of s_filter.
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}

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
    virtual void slot7(); virtual void slot8(); virtual void slot9(); virtual void slot10();
    virtual void slot11(); virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16(); virtual void slot17(); virtual void slot18();
    virtual void slot19(); virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual void slot23(); virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void slot27();
    virtual void setValue(void* value, void* target,
                          animation_track::CApplicatorInfo* applicator);   // slot 28
    virtual void slot29(); virtual void slot30();
    virtual void slot31(); virtual void slot32(); virtual void slot33(); virtual void slot34();
    virtual void captureValue(void* target, unsigned char* buffer);   // slot 35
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

// --- Animation data, as consumed by CustomSceneNodeAnimatorSet ---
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
    void applyValue(int frame, void* target, animation_track::CApplicatorInfo* applicator,
                    int& cache, bool looping) const;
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

class CAnimationSet : public IReferenceCounted {
public:
    virtual void slot3(); virtual void slot4(); virtual void slot5(); virtual void slot6();
    virtual void slot7(); virtual void slot8();
    virtual IAnimationTrackEx* getAnimationTrackEx(int index);   // slot 9

    CAnimationDatabase* getDatabase(int index);
    SAnimationBinding* getBinding(int index) const;
};

struct STimeline {
    unsigned int unknown0;
    int currentFrame;    // +4
};
}
}

namespace boost {
inline void intrusive_ptr_add_ref(glitch::collada::CAnimationSet* p) { ++p->referenceCount; }
inline void intrusive_ptr_release(glitch::collada::CAnimationSet* p) { p->drop(); }
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(T* p) : px(p) { if (px) intrusive_ptr_add_ref(px); }
    ~intrusive_ptr() { if (px) intrusive_ptr_release(px); }

    typedef T* intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }

private:
    T* px;
};
}

namespace glitch {
namespace collada {
class CSceneNodeAnimatorSet : public ISceneNodeAnimator {
public:
    CSceneNodeAnimatorSet(const boost::intrusive_ptr<CAnimationSet>& animationSet);
    virtual ~CSceneNodeAnimatorSet();
    virtual void animateNode(scene::ISceneNode* node, unsigned int time);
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
    virtual void setCurrentAnimation(int index);
    virtual void getIdentityValue(int index, void* value);

    void* getAnimationData(int frame);

    // Inferred helper: three separate returns are needed for retail's block order.
    bool isActive()
    {
        if (getTargetCount())
            return true;
        if (timelineCtrl)
            return true;
        return false;
    }

    unsigned char unknown8[0xc - 8];
    int loopMode;               // +0xc
    unsigned char unknown10[0x14 - 0x10];
    unsigned int duration;      // +0x14
    boost::intrusive_ptr<scene::ITimelineController> timelineCtrl;   // +0x18
    unsigned char unknown1c[0x24 - 0x1c];
    CAnimationSet* animationSet;   // +0x24
    union {
        void** targets;            // +0x28
        int* values;
    };
    unsigned char unknown2c[0x34 - 0x2c];
    animation_track::CApplicatorInfo** applicators;   // +0x34
    unsigned char unknown38[0x40 - 0x38];
    int* caches;                   // +0x40
    unsigned char unknown44[0x4c - 0x44];
    int bindingOffset;             // +0x4c
    int databaseIndex;             // +0x50
    unsigned char unknown54[0x58 - 0x54];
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

// --- Custom animators ---------------------------------------------------------------
class CustomSceneNodeAnimatorFilter {
public:
    CustomSceneNodeAnimatorFilter() : set(0), mask(0), inverted(false) {}
    virtual ~CustomSceneNodeAnimatorFilter() {}

    void setFilter(int filterSet, int filterMask, bool invert);
    bool isFiltered(int index) const;
    static void destroyFilters();
    static void createFilter(glitch::collada::ISceneNodeAnimator* animator, int filterSet,
                             std::vector<const char*, GameAllocator<const char*> > names, int mask);

    static FilterList<int> s_filter[2];

    int set;        // +4: index into s_filter
    int mask;       // +8: no filtering while <= 0
    bool inverted;  // +0xc
};

class CustomSceneNodeAnimatorBlender : public glitch::collada::CSceneNodeAnimatorBlender,
                                       public CustomSceneNodeAnimatorFilter {
public:
    virtual void computeAnimationValues(unsigned int time);
    virtual void applyAnimationValues(unsigned int time);

    CustomSceneNodeAnimatorFilter& filter() { return *this; }

    GameVector<CustomSceneNodeAnimatorFilter*> layerFilters;   // +0x80
};

class CustomSceneNodeAnimatorSet : public glitch::collada::CSceneNodeAnimatorSet,
                                   public CustomSceneNodeAnimatorFilter {
public:
    // Header-inline: retail keeps the weak C2 in this TU, called by the SnapShot
    // constructors.
    CustomSceneNodeAnimatorSet(glitch::collada::CAnimationSet* animationSet)
        : glitch::collada::CSceneNodeAnimatorSet(boost::intrusive_ptr<glitch::collada::CAnimationSet>(animationSet))
    {
    }
    virtual ~CustomSceneNodeAnimatorSet() {}
    virtual void computeAnimationValues(unsigned int time);
    virtual void applyAnimationValues(unsigned int time);

    CustomSceneNodeAnimatorFilter& filter() { return *this; }
};

class CustomSceneNodeAnimatorSnapShot : public CustomSceneNodeAnimatorSet {
public:
    CustomSceneNodeAnimatorSnapShot(glitch::collada::CAnimationSet* animationSet);
    virtual ~CustomSceneNodeAnimatorSnapShot();
    virtual void computeAnimationValues(unsigned int time);
    virtual void applyAnimationValues(unsigned int time);

    void CaptureFrame();
    void GetBufferFrom(CustomSceneNodeAnimatorSnapShot* other);
    void PrepareForCapture(glitch::scene::ISceneNode* node);

    union {
        float* startValues;     // +0x68
        void* capture;
        unsigned char* captureBytes;
    };
    union {
        float* endValues;       // +0x6c
        int* capturedValues;
        void** capturedTargets;
    };
};


// --- Definitions, in retail address order -------------------------------------------

void CustomSceneNodeAnimatorFilter::setFilter(int filterSet, int filterMask, bool invert)
{
    set = filterSet;
    mask = filterMask;
    inverted = invert;
}

bool CustomSceneNodeAnimatorFilter::isFiltered(int index) const
{
    if (!inverted && (s_filter[set]._M_start[index] & mask) == mask)
        return true;
    return inverted && (s_filter[set]._M_start[index] & mask) != mask;
}

// Copies the current value of every bound target into the capture buffer.
void CustomSceneNodeAnimatorSnapShot::CaptureFrame()
{
    const int count = getTargetCount();
    unsigned char* buffer = captureBytes;
    for (int i = 0; i < count; ++i) {
        void* target = capturedTargets[i];
        if (target) {
            const int size = getTargetSize(i);
            getAnimationTrackEx(i)->captureValue(target, buffer);
            buffer += size;
        }
    }
}

// Copies the captured values back into the targets that were bound during the capture.
void CustomSceneNodeAnimatorSnapShot::computeAnimationValues(unsigned int)
{
    const int count = getTargetCount();
    unsigned char* buffer = captureBytes;
    for (int i = 0; i < count; ++i) {
        void* target = targets[i];
        if (capturedTargets[i]) {
            const int size = getTargetSize(i);
            memcpy(target, buffer, size);
            buffer += size;
        }
    }
}

void CustomSceneNodeAnimatorSnapShot::GetBufferFrom(CustomSceneNodeAnimatorSnapShot* other)
{
    void* mine = capture;
    capture = other->capture;
    other->capture = mine;
}

void CustomSceneNodeAnimatorSnapShot::applyAnimationValues(unsigned int) {}

// Without the blender's own filter (+0x70) or a non-empty first layer filter, defer to
// glitch's CSceneNodeAnimatorBlender. Otherwise compute every weighted child animator
// and normalize the weights, then blend each unfiltered target through the first
// animator's track. The first two weights are forced to 0/1 or 1/0 for targets the
// first or second layer filter excludes, and restored afterwards.
void CustomSceneNodeAnimatorBlender::computeAnimationValues(unsigned int time)
{
    if (filter().mask <= 0 && (layerFilters.size() == 0 || layerFilters[0]->mask <= 0)) {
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
        if (filter().mask > 0 && filter().isFiltered(i))
            continue;
        if (!targets[i])
            continue;
        glitch::collada::IAnimationTrackEx* applier = animators[0]->getAnimationTrackEx(i);
        if (layerFilters[0]->mask > 0 && layerFilters[0]->isFiltered(i)) {
            weights[0] = 0.0f;
            weights[1] = 1.0f;
        } else if (layerFilters[1]->mask > 0 && layerFilters[1]->isFiltered(i)) {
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

// The apply twin: track slot 6, which also takes the per-target cache at +0x64.
void CustomSceneNodeAnimatorBlender::applyAnimationValues(unsigned int time)
{
    if (filter().mask <= 0 && (layerFilters.size() == 0 || layerFilters[0]->mask <= 0)) {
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
        if (filter().mask > 0 && filter().isFiltered(i))
            continue;
        if (!targets[i])
            continue;
        glitch::collada::IAnimationTrackEx* applier = animators[0]->getAnimationTrackEx(i);
        if (layerFilters[0]->mask > 0 && layerFilters[0]->isFiltered(i)) {
            weights[0] = 0.0f;
            weights[1] = 1.0f;
        } else if (layerFilters[1]->mask > 0 && layerFilters[1]->isFiltered(i)) {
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

FilterList<int> CustomSceneNodeAnimatorFilter::s_filter[2];

// Allocates the capture buffer and a copy of the animator's current value table
// (tagged allocator, category 2), then captures the node (onBind ... onUnbind).
void CustomSceneNodeAnimatorSnapShot::PrepareForCapture(glitch::scene::ISceneNode* node)
{
    onBind(node);
    capture = CustomAlloc(getTargetsSize(), customSceneNodeAnimatorSource, 319, 2);
    const int count = getTargetCount();
    capturedValues = static_cast<int*>(
        CustomAlloc(count * sizeof(int), customSceneNodeAnimatorSource, 323, 2));
    for (int i = 0; i < count; ++i)
        capturedValues[i] = values[i];
    onUnbind(node);
}

CustomSceneNodeAnimatorSnapShot::~CustomSceneNodeAnimatorSnapShot()
{
    delete[] startValues;
    startValues = 0;
    delete[] endValues;
    endValues = 0;
}

CustomSceneNodeAnimatorSnapShot::CustomSceneNodeAnimatorSnapShot(glitch::collada::CAnimationSet* animationSet)
    : CustomSceneNodeAnimatorSet(animationSet), startValues(0), endValues(0)
{
}

// The apply twin: runs only with bound targets or a timeline controller, writes each
// channel default through the track and applies sampled values with the target's applicator.
void CustomSceneNodeAnimatorSet::applyAnimationValues(unsigned int time)
{
    if (filter().mask > 0) {
        if (isActive()) {
            glitch::collada::ISceneNodeAnimator::updateTime(time);
            glitch::collada::STimeline* timeline =
                reinterpret_cast<glitch::collada::STimeline*>(getTimelineCtrl());
            int frame;
            if (timeline)
                frame = timeline->currentFrame;
            else
                frame = time % duration;
            const bool looping = loopMode != 1;

            glitch::collada::SAnimationContext context;
            context.hasEntries =
                animationSet->getDatabase(databaseIndex)->header->info->counts->entryCount != 0;

            const unsigned int count = getTargetCount();
            for (unsigned int i = 0; i < count; ++i) {
                if (!filter().isFiltered(i)) {
                    void* target = targets[i];
                    if (target) {
                        glitch::collada::SAnimationBinding* binding =
                            animationSet->getBinding(i + bindingOffset);
                        if (binding->channel)
                            animationSet->getAnimationTrackEx(i)->setValue(binding->channel, target,
                                                                           applicators[i]);
                        if (binding->type == 2) {
                            void* track = binding->track;
                            const glitch::collada::SAnimationAccessor accessor(
                                track, getAnimationData(frame), &context);
                            accessor.applyValue(frame, target, applicators[i], caches[i], looping);
                        }
                    }
                }
            }
        }
    } else {
        glitch::collada::CSceneNodeAnimatorSet::applyAnimationValues(time);
    }
}

// Without filter entries (+0x60), defer to glitch's CSceneNodeAnimatorSet. Otherwise
// advance time and, for every unfiltered and bound target of the filter's set, copy the
// binding's channel default into the target (getTargetSize bytes). For collada binding
// type 2 it then samples the value through an SAnimationAccessor; with a database
// resource that has entries, all targets share the first cache slot.
void CustomSceneNodeAnimatorSet::computeAnimationValues(unsigned int time)
{
    if (filter().mask <= 0) {
        glitch::collada::CSceneNodeAnimatorSet::computeAnimationValues(time);
    } else {
        glitch::collada::ISceneNodeAnimator::updateTime(time);
        glitch::collada::STimeline* timeline =
            reinterpret_cast<glitch::collada::STimeline*>(getTimelineCtrl());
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

        for (int i = 0; (unsigned int)i < CustomSceneNodeAnimatorFilter::s_filter[filter().set].size(); ++i) {
            if (!filter().isFiltered(i)) {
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

void CustomSceneNodeAnimatorFilter::destroyFilters()
{
    s_filter[0].clear();
    s_filter[1].clear();
}

// Sets mask in the filter entry of every target whose bind URI contains one of the names.
void CustomSceneNodeAnimatorFilter::createFilter(glitch::collada::ISceneNodeAnimator* animator, int filterSet,
                                                 std::vector<const char*, GameAllocator<const char*> > names,
                                                 int mask)
{
    if (s_filter[filterSet].empty())
        s_filter[filterSet].resize(animator->getTargetCount(), 0);
    for (int i = 0; (unsigned int)i < s_filter[filterSet].size(); ++i) {
        for (int j = 0; (unsigned int)j < names.size(); ++j) {
            if (strstr(animator->getBindURI(i), names[j]))
                s_filter[filterSet]._M_start[i] |= mask;
        }
    }
}
