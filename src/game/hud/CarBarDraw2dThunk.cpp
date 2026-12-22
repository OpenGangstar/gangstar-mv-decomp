// CarBar::draw2d non-virtual thunk (+4). Source copied from the vehicles
// worker's verified unit hud-visibility-helpers with the interface bases
// added; only the thunk is credited to this unit.
// Reconstructed from Miami retail assembly.
// HUD visibility helpers. Player has its LevelObject base at +4; CarBar's
// draw2d keeps retail's inverted null test, which GCC folds into a call
// on the constant-null player.

class Weapon {
public:
    int getWeaponType() const;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class LevelObject {
public:
    virtual void unknownLevelObjectSlot0();
    virtual void unknownLevelObjectSlot1();
    virtual void unknownLevelObjectSlot2();
    virtual void unknownLevelObjectSlot3();
    virtual void unknownLevelObjectSlot4();
    virtual void unknownLevelObjectSlot5();
    virtual void unknownLevelObjectSlot6();
    virtual void unknownLevelObjectSlot7();
    virtual void unknownLevelObjectSlot8();
    virtual void unknownLevelObjectSlot9();
    virtual void unknownLevelObjectSlot10();
    virtual void unknownLevelObjectSlot11();
    virtual void unknownLevelObjectSlot12();
    virtual void unknownLevelObjectSlot13();
    virtual void unknownLevelObjectSlot14();
    virtual void unknownLevelObjectSlot15();
    virtual void unknownLevelObjectSlot16();
    virtual void unknownLevelObjectSlot17();
    virtual void unknownLevelObjectSlot18();
    virtual void unknownLevelObjectSlot19();
    virtual void unknownLevelObjectSlot20();
    virtual void unknownLevelObjectSlot21();
    virtual void unknownLevelObjectSlot22();
    virtual void unknownLevelObjectSlot23();
    virtual void unknownLevelObjectSlot24();
    virtual void unknownLevelObjectSlot25();
    virtual void unknownLevelObjectSlot26();
    virtual void unknownLevelObjectSlot27();
    virtual void unknownLevelObjectSlot28();
    virtual void unknownLevelObjectSlot29();
    virtual void unknownLevelObjectSlot30();
    virtual void unknownLevelObjectSlot31();
    virtual void unknownLevelObjectSlot32();
    virtual void unknownLevelObjectSlot33();
    virtual void unknownLevelObjectSlot34();
    virtual void unknownLevelObjectSlot35();
    virtual void unknownLevelObjectSlot36();
    virtual void unknownLevelObjectSlot37();
    virtual void unknownLevelObjectSlot38();
    virtual void unknownLevelObjectSlot39();
    virtual void unknownLevelObjectSlot40();
    virtual void unknownLevelObjectSlot41();
    virtual void unknownLevelObjectSlot42();
    virtual void unknownLevelObjectSlot43();
    virtual void unknownLevelObjectSlot44();
    virtual void unknownLevelObjectSlot45();
    virtual void unknownLevelObjectSlot46();
    virtual void unknownLevelObjectSlot47();
    virtual void unknownLevelObjectSlot48();
    virtual void unknownLevelObjectSlot49();
    virtual void unknownLevelObjectSlot50();
    virtual void unknownLevelObjectSlot51();
    virtual void unknownLevelObjectSlot52();
    virtual void unknownLevelObjectSlot53();
    virtual void unknownLevelObjectSlot54();
    virtual void unknownLevelObjectSlot55();
    virtual void unknownLevelObjectSlot56();
    virtual void unknownLevelObjectSlot57();
    virtual void unknownLevelObjectSlot58();
    virtual void unknownLevelObjectSlot59();
    virtual void unknownLevelObjectSlot60();
    virtual void unknownLevelObjectSlot61();
    virtual void unknownLevelObjectSlot62();
    virtual void unknownLevelObjectSlot63();
    virtual void unknownLevelObjectSlot64();
    virtual void unknownLevelObjectSlot65();
    virtual void unknownLevelObjectSlot66();
    virtual bool isInVehicle();  // slot 67 (+268)
};

class PlayerPrimary {
public:
    virtual void unknownPlayerSlot0();
    virtual void unknownPlayerSlot1();
    virtual void unknownPlayerSlot2();
    virtual void unknownPlayerSlot3();
    virtual void unknownPlayerSlot4();
    virtual void unknownPlayerSlot5();
    virtual void unknownPlayerSlot6();
    virtual void unknownPlayerSlot7();
    virtual void unknownPlayerSlot8();
    virtual void unknownPlayerSlot9();
    virtual void unknownPlayerSlot10();
    virtual void unknownPlayerSlot11();
    virtual void unknownPlayerSlot12();
    virtual void unknownPlayerSlot13();
    virtual void unknownPlayerSlot14();
    virtual void unknownPlayerSlot15();
    virtual void unknownPlayerSlot16();
    virtual void unknownPlayerSlot17();
    virtual Weapon* getCurrentWeapon();  // slot 18 (+72)
};

class Player : public PlayerPrimary, public LevelObject {
public:
    static Player* s_player;
    bool showWeaponSelector();
    unsigned char unobserved8[0x588 - 8];
    unsigned int stateFlags;  // +0x588
};

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void sniping();

    unsigned char unobserved0[4];
    IHud* m_currentHud;  // +4
    unsigned char unobserved8[12];
    IHud* m_walkingHud;  // +20
    IHud* m_sniperHud;   // +24
};

// Interface bases of the Miami HUD elements: primary at +0, drawable at +4,
// touchable at +8.
class HudThunkPrimary {
public:
    virtual ~HudThunkPrimary();
};

class HudThunkDrawable {
public:
    virtual ~HudThunkDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class HudThunkTouchable {
public:
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public HudThunkPrimary, public HudThunkDrawable, public HudThunkTouchable {
public:
    virtual ~HudElement();
    unsigned int flags;  // +12
};

class Gauge : public HudElement {
public:
    virtual ~Gauge();
    virtual void draw2d() const;
};

class CarBar : public Gauge {
public:
    virtual ~CarBar();
    virtual void draw2d() const;
};

class WeaponSelector : public HudElement {
public:
    bool isVisible() const;
};

bool WeaponSelector::isVisible() const
{
    if (!(flags & 1))
        return false;
    if (!Player::s_player->showWeaponSelector())
        return false;
    return !ScriptManager::getInstance()->isInCinematic();
}

void CarBar::draw2d() const
{
    Player* player = Player::s_player;
    if (!(flags & 1))
        return;
    if (player == 0) {
        if (!(player->stateFlags & 0x400))
            return;
        if (!player->isInVehicle())
            return;
    }
    Gauge::draw2d();
}

void CHudManager::sniping()
{
    bool visible = m_currentHud->isVisible();
    m_currentHud->hide();
    if (Player::s_player->getCurrentWeapon()->getWeaponType() == 15)
        m_currentHud = m_sniperHud;
    else
        m_currentHud = m_walkingHud;
    if (visible)
        m_currentHud->show();
}
