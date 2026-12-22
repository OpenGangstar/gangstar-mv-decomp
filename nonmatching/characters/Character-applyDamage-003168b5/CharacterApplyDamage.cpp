// Character::applyDamage(int, int, LevelObject*), Miami reconstruction from retail assembly.
// Only the player, or characters with flag 4, take damage. The damage type selects how health
// changes: direct hits, burning and drowning ticks limited by a timer, falls and scripted kills.
// Measured only: the type switch compiles to a jump table, which the generic GOT mode cannot
// verify yet. Partial ABI views; unnamed members are named by offset.

class LevelObject {
public:
    unsigned char unobserved0[28];
    void* body; // 28
};

class Timer {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual unsigned int getTime(); // slot 4 (+16)
};

struct TimerOwner {
    unsigned char unobserved0[32];
    Timer* timer; // 32
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unobserved0[0x179bc];
    TimerOwner* timers; // 0x179bc
};

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
};

class Character;

class Lock {
public:
    static Lock* getInstance();
    void animate();
    unsigned char unobserved0[4];
    Character* target; // 4
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class AchievementManager {
public:
    void recordFallToDeath();
    static AchievementManager* const s_achievementManager;
};

class CharacterBase {
public:
    virtual void slot0();
    virtual void slot1();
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
    virtual void slot51(int sound); // +204
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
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
    virtual int slot89(int damage); // +356
};

class Character : public CharacterBase {
public:
    bool applyDamage(int damage, int type, LevelObject* source);

    bool isPlayer() const;
    bool isInAVehicle() const;
    bool canFightPlayer() const;
    void shout(int line);

    unsigned short flags;                  // 4
    unsigned char unobserved6[1099];
    bool b1105;                            // 1105
    unsigned char unobserved1106[294];
    int health;                            // 1400
    unsigned char unobserved1404[4];
    unsigned int damageTime;               // 1408
    unsigned int stateFlags;               // 1412
    unsigned char unobserved1416[30];
    bool b1446;                            // 1446
    bool b1447;                            // 1447
    unsigned char unobserved1448[44];
    bool b1492;                            // 1492
    unsigned char unobserved1493[11];
    void* p1504;                           // 1504
};

class PlayerBase {
public:
    virtual void slot0();
};

class Player : public PlayerBase, public LevelObject {
public:
    static Player* s_player;
};

bool Character::applyDamage(int damage, int type, LevelObject* source)
{
    if (isPlayer() || (flags & 4)) {
        bool exposed = !isInAVehicle();
        b1446 = exposed;
        if (exposed && static_cast<LevelObject*>(Player::s_player) == source && canFightPlayer())
            b1492 = true;
        if (this == Lock::getInstance()->target)
            Lock::getInstance()->animate();

        switch (type) {
        case 0:
            {
                int dealt = slot89(damage);
                health -= dealt;
            }
            b1447 = true;
            b1105 = true;
            if (!isInAVehicle())
                slot51(13);
            break;
        case 1:
            health -= damage;
            b1105 = true;
            break;
        case 2:
            health -= damage;
            break;
        case 3:
            health -= damage;
            slot89(damage);
            b1447 = true;
            b1105 = GameObjectManager::isCharacter(source);
            break;
        case 4: {
            unsigned int now = Application::GetInstance()->timers->timer->getTime();
            if (now >= damageTime + 200) {
                health -= 10;
                slot89(10);
                damageTime = now;
            }
            b1446 = false;
            break;
        }
        case 5: {
            unsigned int now = Application::GetInstance()->timers->timer->getTime();
            if (now >= damageTime + 200) {
                health -= 1;
                damageTime = now;
                shout(28);
            }
            break;
        }
        case 6:
            health = 0;
            if (isPlayer() && !ScriptManager::getInstance()->isInCinematic())
                AchievementManager::s_achievementManager->recordFallToDeath();
            break;
        case 7: {
            unsigned int now = Application::GetInstance()->timers->timer->getTime();
            if (now >= damageTime + 1000) {
                health -= 10;
                damageTime = now;
            }
            break;
        }
        case 8:
            health -= damage;
            b1105 = !(source && source->body && GameObjectManager::isCharacter(source)
                      && reinterpret_cast<Character*>(source)->p1504
                      && source != static_cast<LevelObject*>(Player::s_player));
            if (isInAVehicle())
                b1446 = false;
            break;
        case 9:
            if (!((stateFlags >> 20) & 1))
                health = 0;
            break;
        }
    }
    return true;
}
