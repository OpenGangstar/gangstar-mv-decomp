// Player::switchPlayer: hand control from the current player to another player.
// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI view only; slot and field names are provisional.

class Character;
class Behavior;
class Weapon;
class WeaponInfos;

struct vector3df {
    float X;
    float Y;
    float Z;
};

class AIController {
public:
    void setBehavior(const Behavior* behavior);
};

class AnimationManager {
public:
    struct Clip;
    static AnimationManager* getInstance();
    void getCombatAnimList(Character& character, const Weapon& weapon) const;
};

class BehaviorManager {
public:
    static const Behavior* PLAYER;
    static const Behavior* NOPATH;
};

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();

class LevelObject {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3) UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5)
    UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7) UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15) UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17)
    UNOBSERVED_SLOT(18) UNOBSERVED_SLOT(19) UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21) UNOBSERVED_SLOT(22)
    virtual vector3df GetPosition() const;                // +92
    UNOBSERVED_SLOT(24) UNOBSERVED_SLOT(25) UNOBSERVED_SLOT(26)
    virtual void setPosition(const vector3df& position);  // +108
    UNOBSERVED_SLOT(28) UNOBSERVED_SLOT(29) UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31) UNOBSERVED_SLOT(32) UNOBSERVED_SLOT(33)
    UNOBSERVED_SLOT(34) UNOBSERVED_SLOT(35) UNOBSERVED_SLOT(36) UNOBSERVED_SLOT(37) UNOBSERVED_SLOT(38) UNOBSERVED_SLOT(39)
    UNOBSERVED_SLOT(40) UNOBSERVED_SLOT(41) UNOBSERVED_SLOT(42) UNOBSERVED_SLOT(43)
    virtual void enable();                                 // +176
    UNOBSERVED_SLOT(45) UNOBSERVED_SLOT(46) UNOBSERVED_SLOT(47) UNOBSERVED_SLOT(48) UNOBSERVED_SLOT(49) UNOBSERVED_SLOT(50)
    UNOBSERVED_SLOT(51) UNOBSERVED_SLOT(52) UNOBSERVED_SLOT(53) UNOBSERVED_SLOT(54) UNOBSERVED_SLOT(55) UNOBSERVED_SLOT(56)
    UNOBSERVED_SLOT(57) UNOBSERVED_SLOT(58) UNOBSERVED_SLOT(59) UNOBSERVED_SLOT(60) UNOBSERVED_SLOT(61) UNOBSERVED_SLOT(62)
    UNOBSERVED_SLOT(63) UNOBSERVED_SLOT(64) UNOBSERVED_SLOT(65) UNOBSERVED_SLOT(66) UNOBSERVED_SLOT(67) UNOBSERVED_SLOT(68)
    UNOBSERVED_SLOT(69) UNOBSERVED_SLOT(70) UNOBSERVED_SLOT(71) UNOBSERVED_SLOT(72) UNOBSERVED_SLOT(73) UNOBSERVED_SLOT(74)
    UNOBSERVED_SLOT(75) UNOBSERVED_SLOT(76) UNOBSERVED_SLOT(77) UNOBSERVED_SLOT(78) UNOBSERVED_SLOT(79) UNOBSERVED_SLOT(80)
    UNOBSERVED_SLOT(81) UNOBSERVED_SLOT(82) UNOBSERVED_SLOT(83) UNOBSERVED_SLOT(84) UNOBSERVED_SLOT(85) UNOBSERVED_SLOT(86)
    UNOBSERVED_SLOT(87) UNOBSERVED_SLOT(88) UNOBSERVED_SLOT(89) UNOBSERVED_SLOT(90)
    virtual AIController* getAIController();               // +364
    UNOBSERVED_SLOT(92) UNOBSERVED_SLOT(93) UNOBSERVED_SLOT(94) UNOBSERVED_SLOT(95) UNOBSERVED_SLOT(96) UNOBSERVED_SLOT(97)
    virtual bool setAnimation2(int id, float speed, bool loop, int layer, int blendTime,
        bool (*callback)(Character*, AnimationManager::Clip)); // +392
};

class Character : public LevelObject {
public:
    void reparentToWorld();

    unsigned char unknown4[1084 - 4];
    int unknown1084;                    // +1084
    unsigned char unknown1088[1105 - 1088];
    bool unknown1105;                   // +1105
    unsigned char unknown1106[1120 - 1106];
    unsigned int stateFlags;            // +1120
    unsigned char unknown1124[1149 - 1124];
    bool active;                        // +1149
    unsigned char unknown1150[1368 - 1150];
    int context;                        // +1368
    unsigned char unknown1372[1446 - 1372];
    bool unknown1446;                   // +1446
    unsigned char unknown1447[1872 - 1447];
    LevelObject* vehicle;               // +1872
};

class PlayerPrimary {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3) UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5)
    UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    virtual void deactivate();                             // +32
    UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11) UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14)
    UNOBSERVED_SLOT(15) UNOBSERVED_SLOT(16)
    virtual LevelObject* getVehicle() const;               // +68
    virtual Weapon* getCurrentWeapon();                    // +72
    UNOBSERVED_SLOT(19) UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21) UNOBSERVED_SLOT(22) UNOBSERVED_SLOT(23)
    virtual void leaveVehicle(bool immediate);             // +96
    virtual void enterVehicle(LevelObject* vehicle);       // +100
    UNOBSERVED_SLOT(26) UNOBSERVED_SLOT(27) UNOBSERVED_SLOT(28) UNOBSERVED_SLOT(29) UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31)
    UNOBSERVED_SLOT(32) UNOBSERVED_SLOT(33) UNOBSERVED_SLOT(34) UNOBSERVED_SLOT(35)
    virtual WeaponInfos& getWeaponInfos() const;           // +144
};

#undef UNOBSERVED_SLOT

class Player : public PlayerPrimary, public Character {
public:
    enum eContext { CONTEXT_DEFAULT };

    Character* character() { return this; }

    static void switchPlayer(Player* player);
    void switchContext(eContext context, bool save);

    static Player* s_player;
};

class GameObjectManager {
public:
    virtual void unobservedSlot0();
    virtual void unobservedSlot1();
    virtual void setControlled(LevelObject* object);   // +8

    void Add(LevelObject* object, int list);

    static GameObjectManager* s_gom;
};

class WeaponManager {
public:
    void unlimitedAmmo(WeaponInfos& infos, bool enable);

    static WeaponManager* s_weaponManager;
};

class CControlManager {
public:
    void resetToPlayer();
    void exitVehicle(bool immediate);
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179e4];
    CControlManager* controlManager;    // +0x179e4
};

struct Minimap {
    unsigned char unknown0[100];
    Character* focus;                   // +100
};

class CHudManager {
public:
    unsigned char unknown0[156];
    Minimap* minimap;                   // +156

    static CHudManager* s_hudManager;
};

void Player::switchPlayer(Player* player)
{
    if (s_player == player) {
        s_player->character()->getAIController()->setBehavior(BehaviorManager::PLAYER);
        return;
    }
    if (s_player) {
        s_player->deactivate();
        GameObjectManager::s_gom->Add(s_player, 0);
        if (s_player->getVehicle()) {
            vector3df position = s_player->getVehicle()->GetPosition();
            s_player->leaveVehicle(true);
            s_player->character()->setPosition(position);
        }
        s_player->active = false;
        s_player->stateFlags &= ~64u;
        s_player->unknown1105 = false;
        s_player->unknown1446 = false;
        s_player->unknown1084 = -1;
        s_player->character()->getAIController()->setBehavior(BehaviorManager::NOPATH);
        WeaponManager::s_weaponManager->unlimitedAmmo(s_player->getWeaponInfos(), true);
    }

    s_player = player;
    Character* character = player->character();
    character->enable();
    character->getAIController()->setBehavior(BehaviorManager::PLAYER);
    player->context = -1;
    player->switchContext(CONTEXT_DEFAULT, false);
    if (player->vehicle) {
        player->enterVehicle(player->vehicle);
    } else {
        character->reparentToWorld();
        Application::GetInstance()->controlManager->exitVehicle(true);
        character->setAnimation2(83, 1.0f, false, 6, 125, 0);
        character->setAnimation2(91, 1.0f, false, 6, 125, 0);
    }
    player->active = true;
    GameObjectManager::s_gom->setControlled(character);
    Application::GetInstance()->controlManager->resetToPlayer();
    if (Minimap* minimap = CHudManager::s_hudManager->minimap)
        minimap->focus = character;
    AnimationManager::getInstance()->getCombatAnimList(*character, *player->getCurrentWeapon());
    WeaponManager::s_weaponManager->unlimitedAmmo(player->getWeaponInfos(), false);
}
