// Character::isPlayer, isInWater and isCurrentPlayer.
// Reconstructed from Miami retail assembly.

class PhysicAttributes;

struct PhysicMaterialInfo {
    unsigned short materialType;        // +0
};

struct PhysicAttributesView {
    unsigned char unobserved0[0x30];
    PhysicMaterialInfo* material;       // +0x30
};

class PhysicAttributes {
public:
    static int MATERIAL_TYPE_WATER;
};

class LevelObject {
public:
    static signed char s_type[];

protected:
    const void* levelObjectDispatch;
    unsigned char unobserved4[20];
    PhysicAttributesView* physics;      // +0x18
    unsigned char unobserved28[8];
    unsigned char typeIndex;            // +0x24
};

class Character : public LevelObject {
public:
    bool isPlayer() const;
    bool isInWater() const;
    bool isCurrentPlayer() const;
};

class PlayerPrimary {
protected:
    const void* dispatch;
};

// Player's primary base is at +0; its Character base is at +4.
class Player : public PlayerPrimary, public Character {
public:
    static Player* s_player;
};

enum { LEVEL_OBJECT_TYPE_PLAYER = 11 };

bool Character::isPlayer() const
{
    return s_type[typeIndex] == LEVEL_OBJECT_TYPE_PLAYER;
}

bool Character::isInWater() const
{
    return physics->material->materialType == PhysicAttributes::MATERIAL_TYPE_WATER;
}

bool Character::isCurrentPlayer() const
{
    return Player::s_player == this;
}
