// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: the Character base lives at Player+4; slot and
// field names are provisional.

struct b2Vec2 {
    b2Vec2(float x, float y) : x(x), y(y) {}

    float x, y;
};

class b2Body {
public:
    void SetLinearVelocity(const b2Vec2& velocity) { linearVelocity = velocity; }
    void SetAngularVelocity(float velocity) { angularVelocity = velocity; }

    unsigned char unknown0[0x40];
    b2Vec2 linearVelocity;  // +64
    float angularVelocity;  // +72
};

class LevelObject;
struct LevelObjectDispatch {
    void* unknown0[41];
    void (*Stop)(LevelObject*); // +164
};
class LevelObject {
public:
    const LevelObjectDispatch* dispatch;
};

// Both bases are really polymorphic so GCC emits the ARM this-adjusting
// thunk; each class declares a bodiless virtual first, so this TU emits no
// vtables.
class PlayerPrimary {
public:
    virtual void primaryKey();
    virtual void primarySlot1(); virtual void primarySlot2(); virtual void primarySlot3(); virtual void primarySlot4(); virtual void primarySlot5(); virtual void primarySlot6(); virtual void primarySlot7(); virtual void primarySlot8(); virtual void primarySlot9(); virtual void primarySlot10(); virtual void primarySlot11(); virtual void primarySlot12(); virtual void primarySlot13(); virtual void primarySlot14(); virtual void primarySlot15(); virtual void primarySlot16(); virtual void primarySlot17(); virtual void primarySlot18(); virtual void primarySlot19(); virtual void primarySlot20(); virtual void primarySlot21(); virtual void primarySlot22(); virtual void primarySlot23(); virtual void primarySlot24(); virtual void primarySlot25(); virtual void primarySlot26(); virtual void primarySlot27(); virtual void primarySlot28(); virtual void primarySlot29(); virtual void primarySlot30(); virtual void primarySlot31(); virtual void primarySlot32(); virtual void primarySlot33();
    virtual bool isDead(); // +136
};

class Character {
public:
    virtual void characterKey();
    virtual void Stop();

protected:
    unsigned char unknown4[0x455 - 0x4];
    bool unknown1109;          // Player+0x459
    bool unknown1110;          // Player+0x45a
    bool unknown1111;          // Player+0x45b
    bool unknown1112;          // Player+0x45c
    bool unknown1113;          // Player+0x45d
    unsigned char unknown1114[0x550 - 0x45a];
    b2Body* body;              // Player+0x554
    unsigned char unknown1364[4];
    LevelObject* vehicle;      // Player+0x55c
    unsigned char unknown1372[0x718 - 0x55c];
    bool unknown1816;          // Player+0x71c
};

class Player : public PlayerPrimary, public Character {
public:
    virtual void primaryKey();
    virtual void Stop();
};

void Player::Stop()
{
    unknown1816 = false;
    unknown1111 = false;
    unknown1112 = false;
    unknown1113 = false;
    unknown1110 = false;
    unknown1109 = false;
    if (!isDead())
        Character::Stop();
    if (vehicle)
        vehicle->dispatch->Stop(vehicle);
    body->SetLinearVelocity(b2Vec2(0.0f, 0.0f));
    body->SetAngularVelocity(0.0f);
}
