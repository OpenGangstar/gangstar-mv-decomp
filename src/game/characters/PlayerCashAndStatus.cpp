// Player health, armor and cash helpers, DeletePlayer and onTargetCancelled.
// Reconstructed from Miami retail assembly. Player's virtuals are declared in
// retail _ZTV6Player primary order (see PlayerCharacterThunks.cpp), so the
// virtual Stop and deleting-destructor calls use the retail slots.

class Vehicle;
class LevelObject;
class Weapon;
class WeaponInfos;
class IEvent;
class EventManager;
namespace Structs { struct Player; }
namespace glitch {
namespace collada { class CColladaFactory; }
namespace video { class IVideoDriver; }
}

class MarkerInterface {
public:
    virtual int getMarkerType() = 0;
};

// Character virtuals that Player overrides here; slot order within Character
// is not relied on.
class Character {
public:
    virtual void enable();
    virtual bool isInSnipingHUD();
    virtual void leaveCombat();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Weapon* getWeapon() const;
    virtual void damageArmor(int);
    virtual bool isCovered() const;
    virtual WeaponInfos* getWeaponInfos() const;
    virtual bool isTargetable();
    virtual bool hasFinishedEnteringVehicle() const;
    virtual bool hasGun() const;
};

class CHudManager {
public:
    void pokeArmorBar(bool);
    void pokeHealthBar(bool);
    void addCash(int);
    void subCash(int);
    void activateScreen();
    static CHudManager* s_hudManager;
};

class AchievementManager {
public:
    void recordCashSpent(int);
    static AchievementManager* s_achievementManager;
};

enum { PLAYER_MAX_ARMOR = 200 };

class Player : public MarkerInterface, public Character {
public:
    virtual int getMarkerType();
    virtual ~Player();
    virtual void Load(const Structs::Player&, glitch::collada::CColladaFactory*);
    virtual void enable();
    virtual bool isInSnipingHUD();
    virtual void leaveCombat();
    virtual void Update(int);
    virtual void Stop();
    virtual void setVehicle(Vehicle*);
    virtual void move(float, float);
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual void show(bool);
    virtual void hide();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void startDriving();
    virtual Vehicle* getVehicle() const;
    virtual Weapon* getWeapon() const;
    virtual void disable();
    virtual void teleportTo(const LevelObject*);
    virtual void finishedStopDriving();
    virtual void drive();
    virtual void stopDrive();
    virtual void moveOutOfVehicle(bool);
    virtual void moveTo(LevelObject*);
    virtual void die(bool, bool);
    virtual void damageArmor(int);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void setWeapon(int);
    virtual void pollForCover();
    virtual void toggleInCover();
    virtual void takeCover();
    virtual void leaveCover();
    virtual bool isCovered() const;
    virtual bool inCoverRange() const;
    virtual WeaponInfos* getWeaponInfos() const;
    virtual bool isTargetable();
    virtual bool canDetect(Character*);
    virtual float getThreatFactor(Character*);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual bool hasGun() const;


    static void DeletePlayer();
    void addArmor(int armor);
    void addHealth(int health);
    void addCash(int amount, int reason);
    void subCash(int amount);
    void onTargetCancelled();
    void stopStealingVehicle();

    static Player* s_player;
    static Player* s_defaultPlayer;

private:
    unsigned char unknown8[0x578 - 0x8];
    int maxHealth;                  // +0x578
    int health;                     // +0x57c
    int armor;                      // +0x580
    unsigned char unknown584[0x748 - 0x584];
    bool richAsCroesus;             // +0x748
    unsigned char unknown749[3];
    int cash;                       // +0x74c
};

void Player::DeletePlayer()
{
    delete s_player;
    s_player = 0;
    s_defaultPlayer = 0;
}

void Player::addArmor(int amount)
{
    CHudManager::s_hudManager->pokeArmorBar(true);
    armor += amount;
    if (armor > PLAYER_MAX_ARMOR)
        armor = PLAYER_MAX_ARMOR;
}

void Player::addHealth(int amount)
{
    CHudManager::s_hudManager->pokeHealthBar(true);
    health += amount;
    if (health > maxHealth)
        health = maxHealth;
}

void Player::addCash(int amount, int)
{
    if (richAsCroesus && amount <= 0)
        return;
    cash += amount;
    CHudManager::s_hudManager->addCash(amount);
}

void Player::subCash(int amount)
{
    if (richAsCroesus && amount >= 0)
        return;
    if (amount > cash)
        amount = cash;
    cash -= amount;
    AchievementManager::s_achievementManager->recordCashSpent(amount);
    CHudManager::s_hudManager->subCash(amount);
}

void Player::onTargetCancelled()
{
    Stop();
    CHudManager::s_hudManager->activateScreen();
    stopStealingVehicle();
}
