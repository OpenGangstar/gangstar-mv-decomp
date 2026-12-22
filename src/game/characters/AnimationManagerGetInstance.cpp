// AnimationManager::getInstance, the out-of-line copy of the singleton
// accessor from AnimationManager.h. Reconstructed from Miami retail assembly.

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

class AnimationManager {
public:
    AnimationManager();

    static AnimationManager* getInstance();
    void init();

    static AnimationManager* s_animMgr;

private:
    unsigned char unobserved[0x48];
};

// Retail binds the header copy WEAK.
__attribute__((weak)) AnimationManager* AnimationManager::getInstance()
{
    if (!s_animMgr) {
        s_animMgr = new("..\\..\\..\\project_vs2008/..\\sources/Game/Gangstar/AnimationManager.h", 180, 1)
            AnimationManager();
        s_animMgr->init();
    }
    return s_animMgr;
}
