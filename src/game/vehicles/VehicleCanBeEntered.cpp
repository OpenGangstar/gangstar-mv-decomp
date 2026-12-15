// Miami Vehicle::canBeEntered, reconstructed from the pinned Miami listing
// (no WCH counterpart). Observed offsets: Character faction at +0x598 and an
// enterable flag at +0x454; Vehicle driver at +0x280 and a byte flag at +0x124.
#define VSLOT(n) virtual void slot##n();
#define VSLOT10(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) VSLOT(n##4) \
    VSLOT(n##5) VSLOT(n##6) VSLOT(n##7) VSLOT(n##8) VSLOT(n##9)

class LevelObject {
public:
    VSLOT10(0) VSLOT10(1) VSLOT(20) VSLOT(21) VSLOT(22) VSLOT(23) VSLOT(24)
    VSLOT(25) VSLOT(26) VSLOT(27) VSLOT(28) VSLOT(29) VSLOT(30) VSLOT(31)
    VSLOT(32) VSLOT(33)
    virtual bool isDestroyed(); // vtable +0x88
};

class Character {
public:
    unsigned char pad0[0x454];
    bool m_canDriveAway;
    unsigned char pad1[0x598 - 0x455];
    int m_faction;
};

class GameObjectManager {
public:
    static bool isBoat(LevelObject* object);
};

class FactionsManager {
public:
    static FactionsManager* getInstance();
    bool isFriendly(int a, int b);
};

class Vehicle : public LevelObject {
public:
    bool canBeEntered(Character* character);

    unsigned char pad0[0x124 - 4];
    bool m_boatFlag;
    unsigned char pad1[0x280 - 0x125];
    Character* m_driver;
};

bool Vehicle::canBeEntered(Character* character)
{
    if (isDestroyed())
        return false;
    if (GameObjectManager::isBoat(this) && m_driver
        && !FactionsManager::getInstance()->isFriendly(character->m_faction, m_driver->m_faction))
        return false;
    if (m_boatFlag && !GameObjectManager::isBoat(this))
        return false;
    if (!m_driver)
        return true;
    return m_driver->m_canDriveAway;
}
