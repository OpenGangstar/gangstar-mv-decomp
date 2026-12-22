// AnimationManager init, destructor and deleteInstance.
// Reconstructed from Miami retail assembly. The destructor frees the two
// global tables with delete[] and clears them.

namespace Data {
struct AnimationSet {
    unsigned char unobserved[692];
};
}  // namespace Data

struct AnimationDescriptor {
    unsigned char unobserved[28];
};

extern Data::AnimationSet* s_animationSet;

class AnimationManager {
public:
    ~AnimationManager();

    void init();
    static void deleteInstance();
    void loadAnimations(const char* file);
    void loadAnimationSets(const char* file);

    static AnimationDescriptor* s_animationDescriptor;
    static AnimationManager* s_animMgr;
};

void AnimationManager::init()
{
    loadAnimations("./anim_ingame.cst.desc.gmap");
    loadAnimationSets("./AnimationSets.gmap");
}

AnimationManager::~AnimationManager()
{
    if (s_animationSet)
        delete[] s_animationSet;
    s_animationSet = 0;
    if (s_animationDescriptor)
        delete[] s_animationDescriptor;
    s_animationDescriptor = 0;
}

void AnimationManager::deleteInstance()
{
    if (s_animMgr) {
        delete s_animMgr;
        s_animMgr = 0;
    }
}
