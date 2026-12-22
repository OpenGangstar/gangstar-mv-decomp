// SideMission::stop.
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; class, field and slot names are provisional.
// The virtual slots before the named ones are placeholders, and none of these
// virtuals is defined here, so no vtable is emitted.

class MenuManager {
public:
    enum eText {};
    static MenuManager* getInstance();
    void setText(eText text, const char* string, int* values);
};

class Message {
public:
    void setMessage(int text, int duration, MenuManager::eText type);
};

class CHudManager {
public:
    unsigned char unknown0[0xc4];
    Message* missionMessage;        // +196
    static CHudManager* s_hudManager;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void unlockFrozenScripts();
};

class CharacterAnimator {
public:
    bool isCurrentAnimation(int animation, bool exact) const;
};

class LevelObject {
public:
    virtual void slot0();
    virtual void slot1();
};

class Character : public LevelObject {
public:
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
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void stopAnimation(int layer, int blend);           // +244
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void slot72();
    virtual void slot73();
    virtual void slot74();
    virtual void slot75();
    virtual void slot76();
    virtual void slot77();
    virtual void slot78();
    virtual void slot79();
    virtual void slot80();
    virtual void slot81();
    virtual void slot82();
    virtual void slot83();
    virtual void slot84();
    virtual void slot85();
    virtual void slot86();
    virtual void slot87();
    virtual void slot88();
    virtual void slot89();
    virtual void slot90();
    virtual void slot91();
    virtual void slot92();
    virtual void slot93();
    virtual void slot94();
    virtual void slot95();
    virtual void slot96();
    virtual void playAnimation(int animation, float speed, int start, int blend,
        int priority, int flags);                               // +388

    void goToIdle();

    unsigned short flags;           // +4
    unsigned char unknown6[0x2c - 0x6];
    CharacterAnimator animator;     // +44
};

class GameObjectManager {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void Remove(LevelObject* object);                   // +8

    void Add(LevelObject* object, int layer);
    static GameObjectManager* s_gom;
};

class AchievementManager {
public:
    void clearTaxiSideMission();
    void clearDeliverySideMission();
    void clearAmbulanceSideMission();
    static AchievementManager* s_achievementManager;
};

class SideMission;

class SideMissionManager {
public:
    static SideMission* s_taxiSideMission;
    static SideMission* s_deliverySideMission;
    static SideMission* s_ambulanceSideMission;
};

class SideMission {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void reset();                                       // +16

    void stop(bool failed);
    bool inProgress();

protected:
    int value4;                     // +4
    unsigned char unknown8[0xc - 0x8];
    int value12;                    // +12
    float value16;                  // +16
    unsigned char unknown20[0x18 - 0x14];
    Character* npc;                 // +24
};

void SideMission::stop(bool failed)
{
    if (!inProgress())
        return;
    if (failed)
        CHudManager::s_hudManager->missionMessage->setMessage(0x3058, 3000,
            (MenuManager::eText)9);
    ScriptManager::getInstance()->unlockFrozenScripts();
    if (npc) {
        npc->flags |= 0x80;
        GameObjectManager::s_gom->Remove(npc);
        GameObjectManager::s_gom->Add(npc, 0);
        if (npc->animator.isCurrentAnimation(217, true)) {
            npc->playAnimation(-1, 1.0f, 0, 6, 125, 0);
            npc->stopAnimation(0, 1);
        } else {
            npc->goToIdle();
        }
    }
    value16 = 0;
    value12 = -9999;
    value4 = 0;
    reset();
    if (this == SideMissionManager::s_taxiSideMission)
        AchievementManager::s_achievementManager->clearTaxiSideMission();
    else if (this == SideMissionManager::s_deliverySideMission)
        AchievementManager::s_achievementManager->clearDeliverySideMission();
    else if (this == SideMissionManager::s_ambulanceSideMission)
        AchievementManager::s_achievementManager->clearAmbulanceSideMission();
    MenuManager::getInstance()->setText((MenuManager::eText)16, 0, 0);
}
