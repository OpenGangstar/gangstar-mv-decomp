// SoundManager::getInstance(), Miami reconstruction from retail assembly.
// An inline header member (WEAK in retail; the allocation names SoundManager.h line 396):
// lazily creates the singleton. The `used` attribute emits it here.

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

class SoundManager {
public:
    SoundManager();

    static __attribute__((used)) SoundManager* getInstance()
    {
        if (!s_soundManager)
            s_soundManager = new ("..\\..\\..\\project_vs2008/..\\sources/IO/Audio/SoundManager.h", 396, 1) SoundManager();
        return s_soundManager;
    }

    static SoundManager* s_soundManager;

private:
    unsigned char unobserved[740]; // sizeof(SoundManager) == 0x2e4
};
