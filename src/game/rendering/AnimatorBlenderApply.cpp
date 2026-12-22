// Reconstructed from Miami retail assembly.
// CustomSceneNodeAnimatorBlender::applyAnimationValues: the apply twin of
// computeAnimationValues. Without the blender's own filter (+0x70) or a
// non-empty first layer filter, defer to glitch's CSceneNodeAnimatorBlender.
// Otherwise compute every weighted child animator and normalize the
// weights. Then apply each unfiltered target through the first animator's
// applier (slot 22, then slot 6, which also takes the per-target value at
// +0x64).
// The first two weights are forced to 0/1 or 1/0 for targets the first or
// second layer filter excludes, and restored afterwards. Slot and field
// names are inferred from use.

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

class CustomSceneNodeAnimatorFilter {
public:
    bool isFiltered(int index) const;

    unsigned char unknown0[8];
    int count;   // +8
};

namespace glitch { namespace collada {
class IBlendApplier {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5();
    virtual void apply(void* applicator, float* weights, int weightCount, void* target,
                       void* cache);   // slot 6
};

class ISceneNodeAnimator {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18();
    virtual void computeAnimationValues(unsigned int time);   // slot 19
    virtual void slot20(); virtual void slot21();
    virtual IBlendApplier* getBlendApplier(int index);   // slot 22
};

class CSceneNodeAnimatorBlender {
public:
    void applyAnimationValues(unsigned int time);
    void normalizeWeights();

    unsigned char unknown0[0x28];
    VectorView<ISceneNodeAnimator*> animators;   // +0x28
    VectorView<float> weights;                   // +0x34
    unsigned char unknown40[0x4c - 0x40];
    VectorView<void*> applicators;               // +0x4c
    VectorView<void*> targets;                   // +0x58
    VectorView<void*> caches;                    // +0x64
};
} }

class CustomSceneNodeAnimatorBlender : public glitch::collada::CSceneNodeAnimatorBlender {
public:
    void applyAnimationValues(unsigned int time);

    CustomSceneNodeAnimatorFilter filter;                    // +0x70
    unsigned char unknown7c[0x80 - 0x7c];
    VectorView<CustomSceneNodeAnimatorFilter*> layerFilters;  // +0x80
};

void CustomSceneNodeAnimatorBlender::applyAnimationValues(unsigned int time)
{
    if (filter.count <= 0 && (layerFilters.size() == 0 || layerFilters[0]->count <= 0)) {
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
        if (filter.count > 0 && filter.isFiltered(i))
            continue;
        if (!targets[i])
            continue;
        glitch::collada::IBlendApplier* applier = animators[0]->getBlendApplier(i);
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
