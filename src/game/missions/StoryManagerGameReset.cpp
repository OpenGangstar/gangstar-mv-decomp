// StoryManager::gameReset: return the story, player and tutorial state to a new game.
// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot and field names are provisional.

extern "C" void* memset(void* destination, int value, unsigned int size);

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();

class ISceneNode {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15)
    UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17)
    virtual void setVisible(bool visible);  // +72
};

class LevelObject {
public:
    static signed char s_type[];

    void* vtable;
    unsigned char unknown4[8];
    LevelObject* next;              // +12
    ISceneNode* sceneNode;          // +16
    unsigned char unknown20[16];
    unsigned char type;             // +36
};

class Shop : public LevelObject {
public:
    void lock();
};

class GameObjectManager {
public:
    LevelObject* GetFirst(int list);

    static GameObjectManager* s_gom;
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool show, bool force);
    void hideMinisave();

    static CHudManager* s_hudManager;
};

class WeaponInfos;

class WeaponManager {
public:
    void lockAllWeapons(WeaponInfos& infos);

    static WeaponManager* s_weaponManager;
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void forceWantedLevel(int level);

    static bool s_bTutoWantedLevel;
};

class MarkerInterface {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15)
    UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17) UNOBSERVED_SLOT(18) UNOBSERVED_SLOT(19)
    UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21) UNOBSERVED_SLOT(22) UNOBSERVED_SLOT(23)
    UNOBSERVED_SLOT(24) UNOBSERVED_SLOT(25) UNOBSERVED_SLOT(26) UNOBSERVED_SLOT(27)
    UNOBSERVED_SLOT(28) UNOBSERVED_SLOT(29) UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31)
    UNOBSERVED_SLOT(32) UNOBSERVED_SLOT(33) UNOBSERVED_SLOT(34) UNOBSERVED_SLOT(35)
    virtual WeaponInfos& getWeaponInfos() const;   // +144
};

class Character {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15)
    UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17) UNOBSERVED_SLOT(18) UNOBSERVED_SLOT(19)
    UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21) UNOBSERVED_SLOT(22) UNOBSERVED_SLOT(23)
    UNOBSERVED_SLOT(24) UNOBSERVED_SLOT(25) UNOBSERVED_SLOT(26) UNOBSERVED_SLOT(27)
    UNOBSERVED_SLOT(28) UNOBSERVED_SLOT(29) UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31)
    virtual int getMaxHealth() const;   // +128

    unsigned char unknown4[1400 - 4];
    int health;                         // +1400
    int armor;                          // +1404
};

class Player : public MarkerInterface, public Character {
public:
    void setCash(int cash);
    void addArmor(int amount);

    static Player* s_player;
};

#undef UNOBSERVED_SLOT

class GSFailure {
public:
    static bool s_bCutsceneDie;
    static bool s_bCutsceneBusted;
    static bool s_bCutsceneMissionFailed;
};

class AchievementManager {
public:
    void resetNumMissionStat();

    static AchievementManager* s_achievementManager;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void resetStoryScripts(bool keepProgress, int chapter);

    static bool s_bTutoCallContact;

    unsigned char unknown0[956];
    unsigned char tutorialState[72];    // +956
};

class CControlManager {
public:
    static bool s_cameraTutorial;
    static bool s_sniperTutorial;
};

class Moto {
public:
    static bool s_motoTutorial;
};

class Mission {
public:
    void idle();
    int* getMissionMasks();
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    void MiniSaveErase();

private:
    int unknown0;
    int unknown4;
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void gameReset(bool keepProgress, int chapter);

    static int s_bribeTimer;

private:
    int unknown0;
    Mission* mission;               // +4
};

void StoryManager::gameReset(bool keepProgress, int chapter)
{
    getInstance()->mission->idle();
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
        switch (LevelObject::s_type[object->type]) {
        case 9:
            CHudManager::displayOnMinimap(object, false, true);
            object->sceneNode->setVisible(false);
            break;
        case 21:
            static_cast<Shop*>(object)->lock();
            break;
        }
    }

    Player* player = Player::s_player;
    player->health = player->getMaxHealth();
    player->setCash(0);
    player->armor = 0;
    player->addArmor(0);
    WantedLevelManager::getInstance()->forceWantedLevel(0);
    WantedLevelManager::s_bTutoWantedLevel = false;
    WeaponManager::s_weaponManager->lockAllWeapons(Player::s_player->getWeaponInfos());
    GSFailure::s_bCutsceneDie = false;
    GSFailure::s_bCutsceneBusted = false;
    GSFailure::s_bCutsceneMissionFailed = false;
    AchievementManager::s_achievementManager->resetNumMissionStat();
    ScriptManager::s_bTutoCallContact = false;
    CControlManager::s_cameraTutorial = false;
    CControlManager::s_sniperTutorial = false;
    Moto::s_motoTutorial = false;
    ScriptManager::getInstance()->resetStoryScripts(keepProgress, chapter);
    s_bribeTimer = -9999;

    int* masks = mission->getMissionMasks();
    memset(masks, 0, 8 * sizeof(int));

    SaveGame save;
    save.MiniSaveErase();
    CHudManager::s_hudManager->hideMinisave();
    memset(ScriptManager::getInstance()->tutorialState, 0, sizeof(ScriptManager::getInstance()->tutorialState));
}
