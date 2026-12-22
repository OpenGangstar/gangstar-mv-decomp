// Reconstructed from Miami retail assembly.
// OnFootControlHandler::handleAttackButton: the on-foot fire button. A press
// arms the weapon trigger (or plays the dry sound when out of ammo), stops
// sprinting, starts the grenade hold timer, and does a melee attack for
// melee weapons. Holding the button cooks a timed grenade (type 12) or fires
// the weapon. Releasing it throws a held grenade with the measured hold time.

namespace glitch { namespace core { template <class T> class vector3d; } }

struct EvVirtualButton {
    int getType() const { return type; }

    unsigned char unobserved0[8];
    int type;  // +8; 1 = held, 2/3 = released
};

struct WeaponInfos;

class Character;

class Weapon {
public:
    bool isGrenade() const;
    bool isMelee() const;
    int getWeaponType() const;
    int getClip() const;
    bool hasAmmo(WeaponInfos* infos) const;
    void playDrySound(Character* owner);
    void startGrenadeTimer();

    unsigned char unobserved0[112];
    unsigned int cookTime;     // +112
    unsigned char unobserved116[47];
    bool triggerPressed;       // +163
};

class Character {
public:
    virtual void unknownCharacterSlot0();
    virtual void unknownCharacterSlot1();
    virtual void unknownCharacterSlot2();
    virtual void unknownCharacterSlot3();
    virtual void unknownCharacterSlot4();
    virtual void unknownCharacterSlot5();
    virtual void unknownCharacterSlot6();
    virtual void unknownCharacterSlot7();
    virtual void unknownCharacterSlot8();
    virtual void unknownCharacterSlot9();
    virtual void unknownCharacterSlot10();
    virtual void unknownCharacterSlot11();
    virtual void unknownCharacterSlot12();
    virtual void unknownCharacterSlot13();
    virtual void unknownCharacterSlot14();
    virtual void unknownCharacterSlot15();
    virtual void unknownCharacterSlot16();
    virtual void unknownCharacterSlot17();
    virtual void unknownCharacterSlot18();
    virtual void unknownCharacterSlot19();
    virtual void unknownCharacterSlot20();
    virtual void unknownCharacterSlot21();
    virtual void unknownCharacterSlot22();
    virtual void unknownCharacterSlot23();
    virtual void unknownCharacterSlot24();
    virtual void unknownCharacterSlot25();
    virtual void unknownCharacterSlot26();
    virtual void unknownCharacterSlot27();
    virtual void unknownCharacterSlot28();
    virtual void unknownCharacterSlot29();
    virtual void unknownCharacterSlot30();
    virtual void unknownCharacterSlot31();
    virtual void unknownCharacterSlot32();
    virtual void unknownCharacterSlot33();
    virtual void unknownCharacterSlot34();
    virtual void unknownCharacterSlot35();
    virtual void unknownCharacterSlot36();
    virtual void unknownCharacterSlot37();
    virtual void unknownCharacterSlot38();
    virtual void unknownCharacterSlot39();
    virtual void unknownCharacterSlot40();
    virtual void unknownCharacterSlot41();
    virtual void unknownCharacterSlot42();
    virtual void unknownCharacterSlot43();
    virtual void unknownCharacterSlot44();
    virtual void unknownCharacterSlot45();
    virtual void unknownCharacterSlot46();
    virtual void unknownCharacterSlot47();
    virtual void unknownCharacterSlot48();
    virtual void unknownCharacterSlot49();
    virtual void unknownCharacterSlot50();
    virtual void unknownCharacterSlot51();
    virtual void unknownCharacterSlot52();
    virtual void unknownCharacterSlot53();
    virtual void unknownCharacterSlot54();
    virtual void unknownCharacterSlot55();
    virtual void unknownCharacterSlot56();
    virtual void unknownCharacterSlot57();
    virtual void unknownCharacterSlot58();
    virtual void unknownCharacterSlot59();
    virtual void unknownCharacterSlot60();
    virtual void unknownCharacterSlot61();
    virtual void unknownCharacterSlot62();
    virtual void unknownCharacterSlot63();
    virtual void unknownCharacterSlot64();
    virtual void unknownCharacterSlot65();
    virtual void unknownCharacterSlot66();
    virtual void unknownCharacterSlot67();
    virtual void unknownCharacterSlot68();
    virtual void unknownCharacterSlot69();
    virtual void unknownCharacterSlot70();
    virtual void unknownCharacterSlot71();
    virtual void unknownCharacterSlot72();
    virtual void unknownCharacterSlot73();
    virtual void unknownCharacterSlot74();
    virtual void unknownCharacterSlot75();
    virtual void unknownCharacterSlot76();
    virtual void unknownCharacterSlot77();
    virtual void unknownCharacterSlot78();
    virtual Weapon* getCurrentWeapon();             // slot 79 (+316)
    virtual WeaponInfos* getCurrentWeaponInfos();   // slot 80 (+320)

    void useWeapon(bool release);
    void shoot(bool force);
    void meleeAttack();
    void stopSprinting();
    void stopShooting();

    unsigned char unobserved4[1089];
    bool continuousFire;        // +1093
    unsigned char unobserved1094[366];
    unsigned int throwHoldTime; // +1460
    unsigned char unobserved1464[174];
    bool sprinting;             // +1638
    unsigned char unobserved1639[137];
    bool attackHeld;            // +1776
};

class Clock {
public:
    virtual void unknownClockSlot0();
    virtual void unknownClockSlot1();
    virtual void unknownClockSlot2();
    virtual void unknownClockSlot3();
    virtual unsigned int getTime();  // slot 4 (+16)
};

struct GameContext {
    unsigned char unobserved0[32];
    Clock* clock;  // +32
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unobserved0[0x179bc];
    GameContext* m_context;  // +0x179bc
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int id, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void pokeThrowBar(bool full);
    void hideSprint(bool instant);
};

class OnFootControlHandler {
public:
    void handleAttackButton(const EvVirtualButton* event);

private:
    void* m_vtable;              // +0
    Character* m_character;      // +4
    unsigned int m_pressTime;    // +8
};

void OnFootControlHandler::handleAttackButton(const EvVirtualButton* event)
{
    if (m_character->getCurrentWeapon()->isGrenade() && m_character->getCurrentWeapon()->getClip() <= 0)
        return;

    if (event->getType() == 2 || event->getType() == 3) {
        if (m_character->getCurrentWeapon()->getWeaponType() == 10) {
            m_character->stopShooting();
            m_character->continuousFire = false;
        }
        if (m_character->getCurrentWeapon()->isGrenade()) {
            unsigned int held = Application::GetInstance()->m_context->clock->getTime() - m_pressTime;
            m_pressTime = held;
            m_character->throwHoldTime = held;
            m_character->useWeapon(true);
            CHudManager::s_hudManager->pokeThrowBar(false);
        }
        m_character->attackHeld = false;
        return;
    }

    if (event->getType() != 1) {
        if (m_character->getCurrentWeapon()->isMelee()
            || m_character->getCurrentWeapon()->getClip() > 0
            || m_character->getCurrentWeapon()->hasAmmo(m_character->getCurrentWeaponInfos()))
            m_character->getCurrentWeapon()->triggerPressed = true;
        else
            m_character->getCurrentWeapon()->playDrySound(m_character);

        if (m_character->sprinting) {
            m_character->stopSprinting();
            m_character->sprinting = false;
            CHudManager::s_hudManager->hideSprint(true);
        }
        if (m_character->getCurrentWeapon()->isGrenade()) {
            m_pressTime = Application::GetInstance()->m_context->clock->getTime();
            if (m_character->getCurrentWeapon()->getWeaponType() == 12) {
                SoundManager::getInstance()->fireAndForget(230, 0, false, 0);
                m_character->getCurrentWeapon()->startGrenadeTimer();
            } else {
                SoundManager::getInstance()->fireAndForget(246, 0, false, 0);
            }
            CHudManager::s_hudManager->pokeThrowBar(false);
        }
        if (m_character->getCurrentWeapon()->isMelee()) {
            m_character->meleeAttack();
            return;
        }
        if (m_character->getCurrentWeapon()->getWeaponType() == 10)
            m_character->continuousFire = true;
    }

    if (m_character->getCurrentWeapon()->isGrenade()) {
        if (m_character->getCurrentWeapon()->getWeaponType() == 12) {
            unsigned int elapsed = Application::GetInstance()->m_context->clock->getTime() - m_pressTime;
            if (elapsed > m_character->getCurrentWeapon()->cookTime) {
                m_character->shoot(true);
                m_pressTime = Application::GetInstance()->m_context->clock->getTime();
            } else if (elapsed > m_character->getCurrentWeapon()->cookTime >> 1) {
                CHudManager::s_hudManager->pokeThrowBar(true);
            } else {
                CHudManager::s_hudManager->pokeThrowBar(false);
            }
        } else {
            CHudManager::s_hudManager->pokeThrowBar(false);
        }
    }
    if (!m_character->getCurrentWeapon()->isMelee())
        m_character->useWeapon(false);
    m_character->attackHeld = true;
}
