// Nonmatching research source for WantedLevelManager::CleanInstance (Miami
// 0x2c9e5d, 36 bytes); see WantedLevelManagerCleanInstance.md. The class view
// is the one in src/game/missions/WantedLevelManagerInstance.cpp with a
// virtual destructor at slot 0.

class WantedLevelManager {
public:
    virtual ~WantedLevelManager();
    static void CleanInstance();

    static WantedLevelManager* sWlm;
};

void WantedLevelManager::CleanInstance()
{
    WantedLevelManager** instance = &sWlm;
    if (*instance)
        delete *instance;
    *instance = 0;
}
