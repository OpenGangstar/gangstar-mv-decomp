// Reconstructed from Miami retail assembly (Vehicle::applyDamage).
// NONMATCHING: see VehicleApplyDamage.md.
// Partial Miami ABI view; offsets follow the retail loads and stores.

class LevelObject {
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
    virtual bool isDestroyed() const; // +0x88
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
    virtual bool applyDamage(int amount, int type, LevelObject* source); // +0xb8

    unsigned short m_flags4; // +0x4
    unsigned char m_pad6[0x1c - 0x6];
    int m_x1c;               // +0x1c
};

class Character : public LevelObject {
public:
    bool isCurrentPlayer() const;
    unsigned char m_pad20[0x598 - 0x20];
    int m_faction;           // +0x598
};

class PlayerBase {
public:
    virtual void playerBaseVirtual();
};

class Player : public PlayerBase, public Character {
public:
    static Player* s_player;
};

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
    static bool isCop(LevelObject* object);
};

class FactionsManager {
public:
    static FactionsManager* getInstance();
    bool isFriendly(int a, int b);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void pokeCarBar(bool full);
};

class AchievementManager {
public:
    static AchievementManager* s_achievementManager;
    void recordDamage(int amount);
};

class Lock {
public:
    static Lock* getInstance();
    void animate();
    int m_x0;
    LevelObject* m_target;   // +0x4
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void incrementMayhemPoints(int points);
};

template<class T>
class vector {
public:
    unsigned int size() const { return m_end - m_begin; }
    bool empty() const { return m_begin == m_end; }
    T& operator[](unsigned int i) { return m_begin[i]; }
    T* m_begin;
    T* m_end;
    T* m_capacity;
};

class Vehicle : public LevelObject {
public:
    virtual bool applyDamage(int amount, int type, LevelObject* source);

    unsigned char m_pad20[0x280 - 0x20];
    Character* m_driver;               // +0x280
    unsigned char m_pad284[0x39c - 0x284];
    int m_health;                      // +0x39c
    unsigned char m_pad3a0[0x410 - 0x3a0];
    vector<Character*> m_passengers;   // +0x410
};

bool Vehicle::applyDamage(int amount, int type, LevelObject* source)
{
    if (isDestroyed())
        return false;
    if (source && GameObjectManager::isCharacter(source) && m_driver
        && FactionsManager::getInstance()->isFriendly(m_driver->m_faction,
                                                      static_cast<Character*>(source)->m_faction))
        return false;
    if (m_driver)
    {
        m_driver->applyDamage(0, type, source);
        if (m_driver->isCurrentPlayer())
        {
            CHudManager::s_hudManager->pokeCarBar(false);
            AchievementManager::s_achievementManager->recordDamage(amount);
        }
    }
    if (!m_passengers.empty())
    {
        for (int i = 0; (unsigned int)i < m_passengers.size(); i++)
        {
            if (m_passengers[i])
                m_passengers[i]->applyDamage(0, type, source);
        }
    }
    if ((m_driver ? (m_driver->m_flags4 & 4) : (m_flags4 & 4)) || static_cast<Character*>(Player::s_player) == m_driver)
    {
        m_health -= amount;
        if (__builtin_expect(Lock::getInstance()->m_target == this, 1))
            Lock::getInstance()->animate();
    }
    if (m_health <= 0 && static_cast<Character*>(Player::s_player) == source && m_x1c == 0)
    {
        if (GameObjectManager::isCop(this))
            WantedLevelManager::getInstance()->incrementMayhemPoints(2);
        else
            WantedLevelManager::getInstance()->incrementMayhemPoints(1);
    }
    return true;
}
