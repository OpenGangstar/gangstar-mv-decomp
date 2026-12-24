// Nonmatching candidate. Miami NPC::notifyTargeted, reconstructed from the pinned Miami listing.
// Observed: the targeting character is kept at +0x4b8. Melee weapons are
// ignored; a cop targeted by the player adds mayhem points; the first
// targeter triggers NPC vtable +0xcc with 5. Player's Character base is at +4.
// Unnamed vtable slots are placeholders.
#define VSLOT(n) virtual void slot##n();
#define VSLOT10(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) VSLOT(n##4) \
    VSLOT(n##5) VSLOT(n##6) VSLOT(n##7) VSLOT(n##8) VSLOT(n##9)

class Application {
public:
    static Application* GetInstance();
};

class Weapon {
public:
    int getWeaponType() const;
};

class WeaponManager {
public:
    static bool isMeleeWeapon(int type);
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void incrementMayhemPoints(int points);
};

class Character {
public:
    VSLOT10(0) VSLOT10(1) VSLOT10(2) VSLOT10(3) VSLOT10(4)
    VSLOT(50)
    virtual void onTargeted(int reason); // vtable +0xcc, name provisional
    VSLOT(52) VSLOT(53) VSLOT(54) VSLOT(55) VSLOT(56) VSLOT(57) VSLOT(58) VSLOT(59)
    VSLOT10(6)
    VSLOT(70) VSLOT(71) VSLOT(72) VSLOT(73) VSLOT(74) VSLOT(75) VSLOT(76) VSLOT(77)
    VSLOT(78)
    virtual Weapon* getWeapon(); // vtable +0x13c
};

class GameObjectManager {
public:
    static bool isCop(const Character* character);
};

class PlayerPrimaryBase {
public:
    virtual void slot0();
};

class Player : public PlayerPrimaryBase, public Character {
public:
    static Player* s_player;
};

class NPC : public Character {
public:
    void notifyTargeted(bool targeted, Character* character);

private:
    unsigned char beforeTargeter[0x4b8 - 4];
    Character* m_targeter;
};

void NPC::notifyTargeted(bool targeted, Character* character)
{
    Application::GetInstance();
    if (targeted) {
        if (WeaponManager::isMeleeWeapon(character->getWeapon()->getWeaponType()))
            return;
        if (Player::s_player == character) {
            if (GameObjectManager::isCop(this))
                WantedLevelManager::getInstance()->incrementMayhemPoints(0);
        }
        if (!m_targeter)
            onTargeted(5);
        m_targeter = character;
    } else {
        m_targeter = 0;
    }
}
