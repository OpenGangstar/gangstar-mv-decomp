// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: Player's primary base is at +0 and the Character
// base at +4; slot and field names are provisional.

struct b2Vec2 {
    float x, y;
};
class b2Body {
public:
    unsigned char unknown0[0x40];
    b2Vec2 linearVelocity; // +64
};

class Character;
class Weapon {
public:
    int getWeaponType() const;
    Character* getTargetPointedByWeapon(Character* owner);
};

struct VisibilityDispatch {
    void* unknown0[18];
    void (*setVisible)(void*, bool); // +72
};
struct VisibilityObject {
    const VisibilityDispatch* dispatch;
};

class Player;

// Both bases are really polymorphic so GCC emits the ARM this-adjusting
// thunks; each class declares a bodiless virtual first, so this TU emits no
// vtables.
class PlayerPrimary {
public:
    virtual void primaryKey();
    virtual void primarySlot1(); virtual void primarySlot2(); virtual void primarySlot3(); virtual void primarySlot4();
    virtual bool isAiming(); // +20
    virtual void primarySlot6(); virtual void primarySlot7(); virtual void primarySlot8(); virtual void primarySlot9(); virtual void primarySlot10(); virtual void primarySlot11(); virtual void primarySlot12(); virtual void primarySlot13(); virtual void primarySlot14(); virtual void primarySlot15(); virtual void primarySlot16(); virtual void primarySlot17();
    virtual Weapon* getWeapon(); // +72
};

class Character {
public:
    virtual void characterKey();
    virtual void hide();
    virtual void show(bool);
    virtual void leaveCover();
    virtual void characterSlot4(); virtual void characterSlot5(); virtual void characterSlot6(); virtual void characterSlot7(); virtual void characterSlot8(); virtual void characterSlot9(); virtual void characterSlot10(); virtual void characterSlot11(); virtual void characterSlot12(); virtual void characterSlot13(); virtual void characterSlot14(); virtual void characterSlot15(); virtual void characterSlot16(); virtual void characterSlot17(); virtual void characterSlot18(); virtual void characterSlot19(); virtual void characterSlot20(); virtual void characterSlot21(); virtual void characterSlot22(); virtual void characterSlot23(); virtual void characterSlot24(); virtual void characterSlot25(); virtual void characterSlot26(); virtual void characterSlot27(); virtual void characterSlot28(); virtual void characterSlot29(); virtual void characterSlot30();
    virtual b2Body* getBody(); // +124

    void removeSubAnimation(int blend);
    void drawWeapon();
    bool isCurrentPlayer() const;
};

struct TimerDispatch {
    void* unknown0[4];
    unsigned int (*getTime)(void*); // +16
};
struct MiamiTimer {
    const TimerDispatch* dispatch;
};
struct MiamiDevice {
    unsigned char unknown0[0x20];
    MiamiTimer* timer; // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    MiamiDevice* device; // +0x179bc
};

class Player : public PlayerPrimary, public Character {
public:
    virtual void primaryKey();
    virtual void hide();
    virtual void show(bool);
    virtual void leaveCover();

    void onTargetDie();
    Character* getTargetInSniperScope();

    void setCollisionMask(int mask);

private:
    static unsigned int currentTime()
    {
        MiamiTimer* timer = Application::GetInstance()->device->timer;
        return timer->dispatch->getTime(timer);
    }

    unsigned char unknown8[0x14 - 0x8];
    VisibilityObject* sceneNode;       // +20
    unsigned char unknown24[0x2f4 - 0x18];
    VisibilityObject* shadow;          // +756
    unsigned char unknown760[0x488 - 0x2f8];
    int coverObject;                   // +1160
    unsigned char unknown1164[0x588 - 0x48c];
    unsigned int movementFlags;        // +1416
    unsigned char unknown1420[0x688 - 0x58c];
    unsigned int targetDeathTime;      // +1672
    unsigned char unknown1676[0x744 - 0x68c];
    float speed;                       // +1860
    unsigned char unknown1864[0x79c - 0x748];
    int coverRange;                    // +1948
};

void Player::hide()
{
    movementFlags |= 0x800;
    shadow->dispatch->setVisible(shadow, false);
    sceneNode->dispatch->setVisible(sceneNode, false);
}

void Player::show(bool)
{
    movementFlags &= ~0x800u;
    shadow->dispatch->setVisible(shadow, true);
    sceneNode->dispatch->setVisible(sceneNode, true);
}

void Player::onTargetDie()
{
    removeSubAnimation(0);
    drawWeapon();
    targetDeathTime = currentTime();
}

Character* Player::getTargetInSniperScope()
{
    if (!isAiming())
        return 0;
    if (getWeapon()->getWeaponType() != 14)
        return 0;
    return getWeapon()->getTargetPointedByWeapon(this);
}

void Player::leaveCover()
{
    if (isCurrentPlayer())
        coverRange = 4;
    if (coverObject)
        setCollisionMask(0xffff);
    Character::leaveCover();
}
