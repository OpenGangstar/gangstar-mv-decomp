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

class Player;
struct PlayerDispatch {
    void* unknown0[34];
    bool (*isDead)(Player*); // +136
};

class PlayerPrimary {
protected:
    const PlayerDispatch* dispatch;
};

class Character {
public:
    void Stop();

protected:
    const void* characterDispatch;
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
    void Stop();
};

void Player::Stop()
{
    unknown1816 = false;
    unknown1111 = false;
    unknown1112 = false;
    unknown1113 = false;
    unknown1110 = false;
    unknown1109 = false;
    if (!dispatch->isDead(this))
        Character::Stop();
    if (vehicle)
        vehicle->dispatch->Stop(vehicle);
    body->SetLinearVelocity(b2Vec2(0.0f, 0.0f));
    body->SetAngularVelocity(0.0f);
}
