// Reconstructed from Miami retail assembly.
// CharacterSFXManager::getInstance, the inline singleton accessor from
// CharacterSFXManager.h. Retail keeps it as a weak COMDAT copy.

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

class CharacterSFXManager {
public:
    CharacterSFXManager();

    __attribute__((used)) static CharacterSFXManager* getInstance()
    {
        if (!s_instance)
            s_instance = new ("..\\..\\..\\project_vs2008/..\\sources/IO/Audio/CharacterSFXManager.h", 48, 1)
                CharacterSFXManager();
        return s_instance;
    }

    static CharacterSFXManager* s_instance;

private:
    unsigned char unknown00[20];
};
