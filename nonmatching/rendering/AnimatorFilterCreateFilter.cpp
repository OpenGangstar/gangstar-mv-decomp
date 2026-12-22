// Reconstructed from Miami retail assembly.
// CustomSceneNodeAnimatorFilter::createFilter ORs a mask into filter slot
// filterIndex for every animator target whose name contains one of the
// given substrings. The filter is sized to the animator's target count on
// first use. Animator slot names are placeholders (vtable slots 27 and 28).
// The out-of-line vector<int>::resize is the retail weak instance.

extern "C" char* strstr(const char* haystack, const char* needle);

template <class T>
class GameAllocator {};

namespace std {
template <class T, class Allocator>
class vector {
public:
    ~vector();
    unsigned int size() const { return finish - start; }
    bool empty() const { return start == finish; }
    T& operator[](unsigned int index) { return start[index]; }
    const T& operator[](unsigned int index) const { return start[index]; }
    void resize(unsigned int count, const T& value);
private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}

namespace glitch { namespace collada {
class ISceneNodeAnimator {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual const char* getTargetName(int index);
    virtual int getTargetCount();
};
} }

class CustomSceneNodeAnimatorFilter {
public:
    static void createFilter(glitch::collada::ISceneNodeAnimator* animator, int filterIndex,
                             std::vector<const char*, GameAllocator<const char*> > names, int mask);

    static std::vector<int, GameAllocator<int> > s_filter[];
};

void CustomSceneNodeAnimatorFilter::createFilter(glitch::collada::ISceneNodeAnimator* animator, int filterIndex,
                                                 std::vector<const char*, GameAllocator<const char*> > names,
                                                 int mask)
{
    if (s_filter[filterIndex].empty())
        s_filter[filterIndex].resize(animator->getTargetCount(), 0);
    for (unsigned int i = 0; i < s_filter[filterIndex].size(); ++i) {
        for (unsigned int j = 0; j < names.size(); ++j) {
            if (strstr(animator->getTargetName(i), names[j]))
                s_filter[filterIndex][i] |= mask;
        }
    }
}
