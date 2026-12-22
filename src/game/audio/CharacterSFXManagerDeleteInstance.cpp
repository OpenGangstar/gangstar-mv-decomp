// Reconstructed from Miami retail assembly.
// CharacterSFXManager::deleteInstance.

class CharacterSFXManager {
public:
    ~CharacterSFXManager();
    static void deleteInstance();

    static CharacterSFXManager* s_instance;
};

void CharacterSFXManager::deleteInstance()
{
    delete s_instance;
    s_instance = 0;
}
