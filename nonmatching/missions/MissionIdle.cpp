// Proposal for isolated Mission::idle verification.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/Mission.cpp:208. License in src/game/rendering/WCH-LICENSE.txt.

class Message {
public:
    void clearMessage(bool clearAnimation);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    // Only members used by this method are named. The objective slot holds a
    // MissionObjective whose Message base starts at the same address.
    unsigned char prefix[196];
    Message* missionMessage;
    unsigned char interveningField[4];
    Message* missionObjective;
};

class MenuManager {
public:
    enum eText {
        MissionObjectiveText = 10,
        MissionIntroText = 11,
        TextForceWidth = 0x7fffffff
    };

    static MenuManager* getInstance();
    void setText(eText slot, int textId, int* arguments);
};

// Same ABI prefix as the existing Miami Mission accessors.
class Mission {
    const void* vtable;
    int currentMissionId;
    int unknown8;
    int unknown12;
    int unknown16;
    int currentMessage;
    int lastObjectiveText;
    int state;

public:
    int setTextToPrint(int);
    int getCurrentMessage() const;
    int getState() const;
    void clearConditions();
    void idle();
};

void Mission::idle()
{
    unknown8 = 0;
    unknown12 = 0;
    currentMissionId = -1;
    setTextToPrint(-1);
    clearConditions();

    MenuManager::getInstance()->setText(MenuManager::MissionIntroText, -1, 0);
    MenuManager::getInstance()->setText(MenuManager::MissionObjectiveText, -1, 0);

    CHudManager* hud = CHudManager::s_hudManager;
    hud->missionObjective->clearMessage(true);
    hud->missionMessage->clearMessage(true);
    state = 0;
}

