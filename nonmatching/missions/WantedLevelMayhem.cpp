// WantedLevelManager::incrementMayhemPoints (nonmatching).
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional.

class StoryManager {
public:
    static StoryManager* getInstance();

    unsigned int flags;             // +0
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void setTutorialIds(int title, int text);
    int getDepth() const;
    void popAll(bool animate);
};

class GSBlockingTutorial;

class StateMachine {
public:
    static StateMachine* getInstance();
    template<class T> T* pushState();
};

struct MayhemPointTable {
    int unknown0;
    int* pointsPerLevel;            // +4
};

class WantedLevelManager {
public:
    void incrementMayhemPoints(int type);

    static bool s_bTutoWantedLevel;

private:
    int unknown0;
    int level;                      // +4
    unsigned char unknown8[0xc - 0x8];
    int mayhemPoints;               // +12
    unsigned char unknown16[0x14 - 0x10];
    MayhemPointTable** pointTables; // +20
    unsigned char unknown24[0x50 - 0x18];
    double decayTimer;              // +80
    unsigned char unknown88[0x62 - 0x58];
    bool disabled;                  // +98
};

void WantedLevelManager::incrementMayhemPoints(int type)
{
    int oldLevel = level;
    if (oldLevel > 4 || disabled)
        return;
    mayhemPoints += pointTables[type]->pointsPerLevel[oldLevel];
    if (mayhemPoints < 0) {
        mayhemPoints = 0;
    } else {
        if (mayhemPoints > 499) {
            mayhemPoints = 500;
            level = 5;
        } else if (mayhemPoints >= 100) {
            level = mayhemPoints / 100;
        } else {
            decayTimer = 0.0;
            return;
        }
        if (level != oldLevel) {
            if (!s_bTutoWantedLevel && (StoryManager::getInstance()->flags & 1)) {
                MenuManager::getInstance()->setTutorialIds(0x3097, 0x3098);
                if (MenuManager::getInstance()->getDepth() > 0)
                    MenuManager::getInstance()->popAll(false);
                StateMachine::getInstance()->pushState<GSBlockingTutorial>();
                s_bTutoWantedLevel = true;
            }
            mayhemPoints = level * 100;
        }
    }
    decayTimer = 0.0;
}
